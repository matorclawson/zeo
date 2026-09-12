require 'json'
require 'digest'
require 'time'
File.umask(0077)
raise 'no arguments' unless ARGV.empty?
def stamp(st)
  [st.dev,st.ino,st.size,st.uid,st.mode,st.mtime,st.ctime]
end

def digest_io(f)
  f.rewind
  sum=Digest::SHA256.new
  total=0
  while (part=f.read(1<<20))
    total+=part.bytesize
    raise 'digest read exceeded256MiB bound' if total>268435456
    sum.update(part)
  end
  f.rewind
  sum.hexdigest
end
def pinned_file(path,sha,mode=0600)
  f=File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK)
  before=f.stat
  raise 'unsafe pinned file' unless before.file? && before.uid==Process.uid && (before.mode&0777)==mode && before.size<=268435456
  raise 'pinned digest mismatch' unless digest_io(f)==sha
  linked=File.lstat(path)
  raise 'pinned file changed while read' unless stamp(before)==stamp(f.stat) && linked.file? && !linked.symlink? && [linked.dev,linked.ino]==[before.dev,before.ino]
  [f,before]
rescue Exception
  f.close if f && !f.closed?
  raise
end
def private_ancestry(path)
  loop do
    st=File.lstat(path)
    raise 'unsafe private ancestry' unless st.directory? && !st.symlink? && [0,Process.uid].include?(st.uid) && (st.mode&0022)==0
    break if path=='/'
    path=File.dirname(path)
  end
end
def write_new(path,data)
  File.open(path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600){|f|f.write(data);f.flush;f.fsync}
end
def json_new(path,value)
  write_new(path,JSON.pretty_generate(value)+"\n")
end
def monotonic
  Process.clock_gettime(Process::CLOCK_MONOTONIC)
end
def stop_owned_group(pid)
  # The caller never reaps this leader before this function: its PID cannot
  # be reused. Only the new process group created by our spawn is eligible.
  raise 'owned leader changed process group' unless Process.getpgid(pid)==pid
  begin; Process.kill('TERM',-pid); rescue Errno::ESRCH; end
  sleep 2
  begin; Process.kill('KILL',-pid); rescue Errno::ESRCH; end
rescue Errno::ESRCH
  # A missing owned process/group needs no signal. Never substitute another PID.
end
def run_exact(argv,env,cwd,stdout_path,stderr_path,deadline,stdin_io,limit=(2<<20))
  raise 'operation deadline exhausted' if monotonic>=deadline
  stdout=File.open(stdout_path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600)
  stderr=File.open(stderr_path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600)
  out_read,out_write=IO.pipe
  err_read,err_write=IO.pipe
  pid=nil;status=nil;problem=nil;reaped=false
  counts={out_read=>0,err_read=>0};sinks={out_read=>stdout,err_read=>stderr}
  begin
    pid=Process.spawn(env,*argv,in:stdin_io,out:out_write,err:err_write,
      pgroup:true,close_others:true,unsetenv_others:true,chdir:cwd)
    out_write.close;err_write.close
    streams=[out_read,err_read]
    until streams.empty?
      raise 'operation timed out' if monotonic>=deadline
      ready=IO.select(streams,nil,nil,[0.2,[deadline-monotonic,0].max].min)
      next unless ready
      ready[0].each do |io|
        begin
          data=io.read_nonblock(65536)
          capacity=limit-counts[io]
          counts[io]+=data.bytesize
          sinks.fetch(io).write(data.byteslice(0,[capacity,0].max)) if capacity>0
          raise 'output exceeded admitted bound' if counts[io]>limit
        rescue IO::WaitReadable
        rescue EOFError
          streams.delete(io)
        end
      end
    end
    loop do
      raise 'operation timed out before wait' if monotonic>=deadline
      found=Process.waitpid2(pid,Process::WNOHANG)
      if found
        status=found[1];reaped=true
        raise 'operation completed after deadline' if monotonic>=deadline
        break
      end
      raise 'operation timed out after pipe close' if monotonic>=deadline
      sleep 0.05
    end
  rescue Exception => e
    problem=e.class.name+': '+e.message
  ensure
    if pid && !reaped
      begin
        stop_owned_group(pid)
      rescue Exception => e
        problem=[problem,e.class.name+': '+e.message].compact.join('; ')
      end
      # Bounded drain after the two-second TERM/KILL cleanup. No retry or
      # broad process search. An escaped pipe holder cannot block this runner.
      cleanup_deadline=monotonic+3
      remaining=[out_read,err_read].reject(&:closed?)
      while !remaining.empty? && monotonic<cleanup_deadline
        ready=IO.select(remaining,nil,nil,0.1)
        next unless ready
        ready[0].each do |io|
          begin
            data=io.read_nonblock(65536)
            space=limit-counts[io]
            sinks.fetch(io).write(data.byteslice(0,[space,0].max)) if space>0
            counts[io]+=data.bytesize
          rescue IO::WaitReadable
          rescue EOFError
            remaining.delete(io)
          end
        end
      end
      found=Process.waitpid2(pid,Process::WNOHANG)
      if found;status=found[1];reaped=true;end
      problem=[problem,'owned leader not reaped after bounded cleanup'].compact.join('; ') unless reaped
    end
    [out_read,out_write,err_read,err_write].each{|io|io.close unless io.closed?}
    [stdout,stderr].each{|f|f.flush;f.fsync;f.close}
  end
  {argv:argv,pid:pid,exit_code:status&.exitstatus,signal:status&.termsig,
   error:problem,logs_truncated:counts.values.any?{|n|n>limit},stdout_bytes:File.size(stdout_path),stderr_bytes:File.size(stderr_path),
   stdout_sha256:Digest::SHA256.file(stdout_path).hexdigest,
   stderr_sha256:Digest::SHA256.file(stderr_path).hexdigest,
   completed_at:Time.now.utc.iso8601}
end

# The remaining source is an exact one-process installed-artifact witness.
# No tools/call request or production consumer is part of this operation.
class UniqueJSON < Hash
  def []=(key,value);raise 'duplicate JSON key' if key?(key);super;end
end
def parse_json(bytes)
  JSON.parse(bytes,object_class:UniqueJSON,max_nesting:64)
end
def same_pin(path,f,st,sha)
  current=File.lstat(path)
  raise 'pinned namespace changed' unless current.file? && !current.symlink? && [current.dev,current.ino]==[st.dev,st.ino] && stamp(f.stat)==stamp(st)
  raise 'pinned bytes changed' unless digest_io(f)==sha && stamp(f.stat)==stamp(st)
end
def link_observation(path)
  private_ancestry(File.dirname(path))
  st=File.lstat(path)
  raise 'selector is not an owned symlink' unless st.symlink? && st.uid==Process.uid
  {path:path,device:st.dev,inode:st.ino,uid:st.uid,mode:st.mode,target:File.readlink(path),mtime:st.mtime.to_r.to_s,ctime:st.ctime.to_r.to_s}
end
def directory_observation(path)
  private_ancestry(path)
  st=File.lstat(path)
  raise 'private witness directory changed' unless st.uid==Process.uid && (st.mode&07777)==0700 && Dir.children(path).empty?
  [st.dev,st.ino,st.uid,st.mode,st.mtime.to_r.to_s,st.ctime.to_r.to_s]
end

ROOT='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-installed-mcp-witness-20260912-v1'
SOURCE='727ac7cb32e70bfea4220a7c90a38fa6f324ae2c'
SIGNED_SHA='23835ce2be03d726384aa0d56853725888ea7f19f7499cf0e6c466ed0a92afbd'
PIN_ROOT='/Users/rodbot/.local/lib/zeo-go-only-20260912-v1'
BINARY=PIN_ROOT+'/pins/'+SIGNED_SHA+'/bin/zeo'
MANIFEST=PIN_ROOT+'/pins/'+SIGNED_SHA+'/manifest.json'
MANIFEST_SHA='18e41ea17689f85a5b2bf81ec99d642b807c56297088d7824ef784a8b75f24f2'
PIN_RESULT='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-pin-install-20260912-v1/result.json'
PIN_RESULT_SHA='d1f95ce7830d177f2fb44b0da8bfe6db94d1b95449e16cb4d80a7afa60fa35ca'
CONFIG='/Users/rodbot/code/zeroemployeeorg/org/.codex/config.toml'
CONFIG_SHA='b699dd5feb83408b3ad2f32c83f700c2e7221f0512edc5b5168e9301feeb5ef4'
REQUESTS="{\"jsonrpc\":\"2.0\",\"id\":1,\"method\":\"initialize\",\"params\":{\"protocolVersion\":\"2024-11-05\",\"capabilities\":{},\"clientInfo\":{\"name\":\"zeo-installed-receiving-witness\",\"version\":\"1\"}}}\n"+
  "{\"jsonrpc\":\"2.0\",\"id\":2,\"method\":\"tools/list\",\"params\":{}}\n"+
  "{\"jsonrpc\":\"2.0\",\"id\":3,\"method\":\"ping\",\"params\":{}}\n"
EXPECTED_TOOLS=%w[zeo_doctor zeo_inbox zeo_orient zeo_relay_ack zeo_relay_receive zeo_relay_resolve zeo_relay_send zeo_relay_status zeo_triage zeo_verify]
held=[];pins=[];created=false
result={state:'PREPARING',source:SOURCE,binary_sha256:SIGNED_SHA,started_at:Time.now.utc.iso8601,automatic_retry:false,selected:false,configuration_mutation_requested:false,production_consumer_stop_requested:false,tool_calls_requested:false,runtime_attempted:false}
Signal.trap('INT'){raise Interrupt,'interrupted'}
Signal.trap('TERM'){raise Interrupt,'terminated'}
begin
  raise 'existing witness evidence' if File.exist?(ROOT)||File.symlink?(ROOT)
  private_ancestry(File.dirname(ROOT))
  [[BINARY,SIGNED_SHA,0700],[MANIFEST,MANIFEST_SHA,0600],[PIN_RESULT,PIN_RESULT_SHA,0600],[CONFIG,CONFIG_SHA,0644]].each do |path,sha,mode|
    private_ancestry(File.dirname(path))
    f,st=pinned_file(path,sha,mode)
    raise 'pinned hardlink or special mode refused' unless st.nlink==1 && (st.mode&07777)==mode
    held<<f;pins<<[path,f,st,sha]
  end
  binary=pins.find{|x|x[0]==BINARY}
  raise 'wrong signed binary size' unless binary[2].size==30646016
  manifest=parse_json(pins.find{|x|x[0]==MANIFEST}[1].read)
  raise 'manifest does not select exact unactivated pin' unless manifest['schema']=='zeo.binary-pin/v1' && manifest['state']=='PINNED' && manifest['source_revision']==SOURCE && manifest['version']=='0.13.0' && manifest['sha256']==SIGNED_SHA && manifest['binary']==BINARY && manifest['manifest']==MANIFEST && manifest['sow_lint_alias']==File.dirname(BINARY)+'/sow-lint' && manifest['team_id']=='4CY8NU24K8' && !manifest.key?('active_link')
  prior=parse_json(pins.find{|x|x[0]==PIN_RESULT}[1].read)
  raise 'prior installation did not bind exact unselected pin' unless prior['state']=='PINNED_UNSELECTED_REVIEW_REQUIRED' && prior['installed']==true && prior['selected']==false && prior['runtime_executed']==false && prior['source']==SOURCE && prior['signed_sha256']==SIGNED_SHA && prior['receipt']==manifest
  selectors=['/Users/rodbot/.local/bin/zeo','/Users/rodbot/.local/bin/sow-lint'].map{|p|link_observation(p)}
  raise 'user selectors already changed' unless selectors.map{|r|r[:target]}==['/Users/rodbot/.local/share/uv/tools/zero-employee/bin/zeo','/Users/rodbot/.local/share/uv/tools/zero-employee/bin/sow-lint']
  pin_alias=link_observation(File.dirname(BINARY)+'/sow-lint')
  raise 'pin alias changed' unless pin_alias[:target]=='zeo'
  pins.each{|pin|same_pin(*pin)}
  Dir.mkdir(ROOT,0700);created=true
  %w[work home tmp].each{|name|Dir.mkdir(ROOT+'/'+name,0700)}
  workspace=%w[work home tmp].to_h{|name|[name,directory_observation(ROOT+'/'+name)]}
  write_new(ROOT+'/requests.ndjson',REQUESTS)
  input_sha=Digest::SHA256.hexdigest(REQUESTS)
  input,st=pinned_file(ROOT+'/requests.ndjson',input_sha);held<<input;pins<<[ROOT+'/requests.ndjson',input,st,input_sha]
  raise 'request scope/size mismatch' unless REQUESTS.lines.length==3 && REQUESTS.bytesize<4096
  argv=[BINARY,'mcp-server']
  environment={'HOME'=>ROOT+'/home','TMPDIR'=>ROOT+'/tmp','PATH'=>'','LC_ALL'=>'C','TZ'=>'UTC'}
  json_new(ROOT+'/intent.json',{source:SOURCE,binary_sha256:SIGNED_SHA,manifest_sha256:MANIFEST_SHA,pin_result_sha256:PIN_RESULT_SHA,argv:argv,environment:environment,cwd:ROOT+'/work',stdin_sha256:input_sha,stdin_bytes:REQUESTS.bytesize,deadline_seconds:20,per_stream_limit:262144,cleanup:'owned unreaped process group only; TERM then 2 seconds then KILL; at most 3 seconds drain',selectors_before:selectors,pin_alias:pin_alias,config_sha256:CONFIG_SHA,workspace_before:workspace})
  pins.each{|pin|same_pin(*pin)}
  input.rewind
  result[:runtime_attempted]=true
  call=run_exact(argv,environment,ROOT+'/work',ROOT+'/stdout.ndjson',ROOT+'/stderr.txt',monotonic+20,input,262144)
  result[:call]=call
  json_new(ROOT+'/call.json',call)
  raise 'runtime witness failed or uncertain' unless call[:exit_code]==0 && call[:signal].nil? && call[:error].nil? && call[:logs_truncated]==false && call[:stderr_bytes]==0
  raise 'request input not fully consumed' unless input.pos==REQUESTS.bytesize
  pins.each{|pin|same_pin(*pin)}
  raise 'selectors changed during witness' unless selectors==selectors.map{|r|link_observation(r[:path])} && pin_alias==link_observation(pin_alias[:path])
  raise 'private inputs or working directory changed' unless workspace==workspace.to_h{|name,_|[name,directory_observation(ROOT+'/'+name)]}
  bytes=File.binread(ROOT+'/stdout.ndjson')
  lines=bytes.lines
  raise 'exact three newline responses required' unless lines.length==3 && lines.all?{|line|line.end_with?("\n") && line.bytesize<=262144}
  replies=lines.map{|line|parse_json(line)}
  raise 'response correlation/envelope mismatch' unless replies.each_with_index.all?{|r,i|r.is_a?(Hash) && r.keys.sort==%w[id jsonrpc result] && r['jsonrpc']=='2.0' && r['id']==i+1}
  raise 'initialize identity mismatch' unless replies[0]['result']=={'protocolVersion'=>'2024-11-05','capabilities'=>{'tools'=>{}},'serverInfo'=>{'name'=>'zeo','version'=>'0.13.0'}}
  listing=replies[1]['result']
  raise 'tools result malformed' unless listing.is_a?(Hash) && listing.keys==['tools'] && listing['tools'].is_a?(Array)
  tools=listing['tools']
  raise 'wrong exact tool inventory' unless tools.map{|t|t['name']}==EXPECTED_TOOLS && tools.all?{|t|t.keys.sort==%w[description inputSchema name] && t['description'].is_a?(String) && !t['description'].empty? && t['inputSchema'].is_a?(Hash) && t['inputSchema']['type']=='object' && t['inputSchema']['properties'].is_a?(Hash)}
  raise 'ping result mismatch' unless replies[2]['result']=={}
  result.merge!({state:'INSTALLED_MCP_PROTOCOL_WITNESS_REVIEW_REQUIRED',protocol_version:'2024-11-05',runtime_version:'0.13.0',response_count:3,tool_names:EXPECTED_TOOLS,stdin_sha256:input_sha,stdout_sha256:call[:stdout_sha256],workspace_unchanged:true,selectors_unchanged:true,config_unchanged:true,actual_client_reconnected:false,corpus_tool_call_verified:false})
rescue Exception=>e
  result.merge!({state:'HELD',error:e.class.name+': '+e.message})
ensure
  result[:completed_at]=Time.now.utc.iso8601
  json_new(ROOT+'/result.json',result) if created
  held.each{|f|f.close unless f.closed?}
end
summary={state:result[:state],evidence_created:created}
if created
  summary[:result_path]=ROOT+"/result.json"
  summary[:result_sha256]=Digest::SHA256.file(summary[:result_path]).hexdigest
end
STDOUT.write(JSON.generate(summary)+"\n")
exit(result[:state]=="INSTALLED_MCP_PROTOCOL_WITNESS_REVIEW_REQUIRED" ? 0 : 1)
