# Exact727 presubmit preparation. No execution without Principal admission.
require 'json'
require 'digest'
require 'base64'
require 'time'
File.umask(0077)
raise 'no arguments' unless ARGV.empty?
ADMISSION_PATH='/tmp/zeo-runtime-727-package-presubmit-admission-20260912-v1.json'
ADMISSION_SHA='bfd386a95783cfd9813e008cb1279cab75ee552ae25b6a19375a16a76534501e'
raise 'unresolved final-source admission' unless /\A[a-f0-9]{64}\z/.match?(ADMISSION_SHA)
def stamp(st)
  [st.dev,st.ino,st.size,st.uid,st.mode,st.mtime,st.ctime]
end
def digest_io(f)
  f.rewind
  sum=Digest::SHA256.new
  total=0
  while (part=f.read(1<<20))
    total+=part.bytesize
    raise 'digest read exceeded40MB bound' if total>40000000
    sum.update(part)
  end
  f.rewind
  sum.hexdigest
end
def pinned_file(path,sha,mode=0600)
  f=File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK)
  before=f.stat
  raise 'unsafe pinned file' unless before.file? && before.uid==Process.uid && (before.mode&0777)==mode && before.size<=40000000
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
def run_exact(argv,env,cwd,stdout_path,stderr_path,deadline)
  raise 'operation deadline exhausted' if monotonic>=deadline
  stdout=File.open(stdout_path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600)
  stderr=File.open(stderr_path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600)
  out_read,out_write=IO.pipe
  err_read,err_write=IO.pipe
  pid=nil;status=nil;problem=nil;reaped=false
  counts={out_read=>0,err_read=>0};sinks={out_read=>stdout,err_read=>stderr}
  begin
    pid=Process.spawn(env,*argv,in:File::NULL,out:out_write,err:err_write,
      pgroup:true,close_others:true,unsetenv_others:true,chdir:cwd,rlimit_fsize:134217728)
    out_write.close;err_write.close
    streams=[out_read,err_read]
    until streams.empty?
      monitor_internal_logs
      raise 'operation timed out' if monotonic>=deadline
      ready=IO.select(streams,nil,nil,[0.2,[deadline-monotonic,0].max].min)
      next unless ready
      ready[0].each do |io|
        begin
          data=io.read_nonblock(65536)
          capacity=(2<<20)-counts[io]
          counts[io]+=data.bytesize
          sinks.fetch(io).write(data.byteslice(0,[capacity,0].max)) if capacity>0
          raise 'output exceeded 2MiB bound' if counts[io]>(2<<20)
        rescue IO::WaitReadable
        rescue EOFError
          streams.delete(io)
        end
      end
    end
    loop do
      monitor_internal_logs
      raise 'operation timed out before completion observation' if monotonic>=deadline
      found=Process.waitpid2(pid,Process::WNOHANG)
      if found
        status=found[1];reaped=true
        raise 'operation timed out at completion observation' if monotonic>=deadline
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
            space=(2<<20)-counts[io]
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
   error:problem,logs_truncated:counts.values.any?{|n|n>(2<<20)},stdout_bytes:File.size(stdout_path),stderr_bytes:File.size(stderr_path),
   stdout_sha256:Digest::SHA256.file(stdout_path).hexdigest,
   stderr_sha256:Digest::SHA256.file(stderr_path).hexdigest,
   completed_at:Time.now.utc.iso8601}
end

class UniqueJSON < Hash
 def []=(key,value);raise 'duplicate JSON key' if key?(key);super;end
end
def parse_json(bytes)
 JSON.parse(bytes,object_class:UniqueJSON,max_nesting:64)
end
def monitor_internal_logs
 paths=%w[pkgbuild.stdout pkgbuild.stderr installer-signature.txt installer-signature.stderr payload-files.txt].map{|n|ROOT+'/package/'+n}
 Dir.children(ROOT+'/tmp').each do |name|
  dir=ROOT+'/tmp/'+name
  begin
   st=File.lstat(dir)
  rescue Errno::ENOENT
   # The original signer removes its successful certificate directory.
   next
  end
  next unless st.directory? && !st.symlink?
  %w[extract.stdout extract.stderr chain.stdout chain.stderr fingerprint.txt fingerprint.stderr display.stdout display.txt requirement.txt requirement.stderr].each{|n|paths<<dir+'/'+n}
 end
 paths.each do |path|
  begin
   st=File.lstat(path)
  rescue Errno::ENOENT
   next
  end
  raise 'unsafe or excessive private native log' unless st.file? && !st.symlink? && st.uid==Process.uid && st.size<=2097152
 end
end
def check_pin(path,file,before,sha,mode)
 linked=File.lstat(path)
 raise 'held input path changed' unless linked.file? && !linked.symlink? && linked.uid==Process.uid && linked.mode&0777==mode && [linked.dev,linked.ino]==[before.dev,before.ino]
 raise 'held input bytes changed' unless digest_io(file)==sha
end
def new_output_file(path,limit,modes)
 f=File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK);before=f.stat
 raise 'output custody/size' unless before.file? && before.uid==Process.uid && modes.include?(before.mode&0777) && before.size>0 && before.size<=limit
 sum=Digest::SHA256.new;total=0
 while (chunk=f.read(1048576));total+=chunk.bytesize;raise 'output grew' if total>limit;sum.update(chunk);end
 linked=File.lstat(path)
 raise 'output changed during digest' unless total==before.size && stamp(before)==stamp(f.stat) && linked.file? && !linked.symlink? && [linked.dev,linked.ino]==[before.dev,before.ino]
 f.rewind;[f,before,sum.hexdigest]
rescue Exception
 f.close if f && !f.closed?
 raise
end
SOURCE='727ac7cb32e70bfea4220a7c90a38fa6f324ae2c'
ROOT='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-darwin-package-signing-20260912-v1'
RECEIVING='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-darwin-package-receiving-20260912-v1'
held=[];pins=[];calls=[];created=false
result={state:'PREPARING',started_at:Time.now.utc.iso8601,helper_mode_changed:false,stage_attempted:false,candidate_executed:false,notarized:false,installed:false}
Signal.trap('INT'){raise Interrupt,'interrupted'}
Signal.trap('TERM'){raise Interrupt,'terminated'}
begin
 pf,_=pinned_file(ADMISSION_PATH,ADMISSION_SHA);held<<pf;p=parse_json(pf.read)
 raise 'wrong immutable scope' unless p.fetch('source')==SOURCE && p.fetch('root')==ROOT && p.fetch('receiving')==RECEIVING && p.fetch('version')=='0.13.0'
 raise 'unresolved scripts' unless p.fetch('scripts').size==2 && p.fetch('commands').size==9 && p.fetch('post_native_checks').size==27
 raise 'existing attempt requires reconciliation' if File.exist?(ROOT)||File.symlink?(ROOT)
 private_ancestry(File.dirname(ROOT));private_ancestry(RECEIVING)
 p.fetch('native_tools').each do |tool|
  raise 'native tool changed' unless File.realpath(tool.fetch('path'))==tool.fetch('realpath') && Digest::SHA256.file(tool.fetch('path')).hexdigest==tool.fetch('sha256')
 end
 indexfile,st=pinned_file(RECEIVING+'/received-member-index-v1.json',p.fetch('receiving_index_sha256'));held<<indexfile;pins<<[RECEIVING+'/received-member-index-v1.json',indexfile,st,p.fetch('receiving_index_sha256'),0600];index=parse_json(indexfile.read)
 raise 'wrong receiving index' unless index.fetch('source')==SOURCE && index.fetch('members').size==23 && index.fetch('manifest_sha256')==p.fetch('manifest_sha256')
 rf,rs=pinned_file(RECEIVING+'/result-v1.json',p.fetch('receiving_result_sha256'));held<<rf;pins<<[RECEIVING+'/result-v1.json',rf,rs,p.fetch('receiving_result_sha256'),0600];rr=parse_json(rf.read)
 raise 'receiving did not pass' unless rr.fetch('state')=='RECEIVED_DATA_ONLY' && rr.fetch('source')==SOURCE && rr.fetch('index_sha256')==p.fetch('receiving_index_sha256')
 index.fetch('members').each do |m|
  path=RECEIVING+'/received-input-v1/'+m.fetch('path');private_ancestry(File.dirname(path));f,st=pinned_file(path,m.fetch('sha256'));held<<f;pins<<[path,f,st,m.fetch('sha256'),0600]
 end
 alias_path=RECEIVING+'/received-input-v1/sow-lint';raise 'receiving alias' unless File.symlink?(alias_path)&&File.readlink(alias_path)=='zeo'
 manifest_pin=pins.find{|row|row[0]==p.fetch('manifest')};raise 'manifest pin absent' unless manifest_pin && manifest_pin[3]==p.fetch('manifest_sha256')
 helper=pins.find{|row|row[0]==p.fetch('helper').fetch('path')};raise 'helper pin absent' unless helper && helper[3]==p.fetch('helper').fetch('sha256') && helper[4]==0600
 sources=[]
 p.fetch('scripts').each do |sc|
  raise 'script target scope' unless [ROOT+'/instrument/scripts/package-presubmit-stage-v1.sh',ROOT+'/instrument/scripts/sign-zeo-binary-v5.sh'].include?(sc.fetch('path'))
  f,st=pinned_file(sc.fetch('input'),sc.fetch('sha256'));held<<f;pins<<[sc.fetch('input'),f,st,sc.fetch('sha256'),0600];sources<<[sc,f.read]
 end
 sp=p.fetch('source_pins');f,st=pinned_file(sp.fetch('path'),sp.fetch('sha256'));held<<f;pins<<[sp.fetch('path'),f,st,sp.fetch('sha256'),0600]
 Dir.mkdir(ROOT,0700);created=true
 %w[instrument instrument/scripts tmp native].each{|n|Dir.mkdir(ROOT+'/'+n,0700)}
 json_new(ROOT+'/admission.json',p)
 write_new(ROOT+'/source-pins.json',f.read)
 sources.each do |sc,bytes|
  write_new(sc.fetch('path'),bytes)
  if sc.fetch('mode')=='0500'
   File.open(sc.fetch('path'),File::RDONLY|File::NOFOLLOW){|f|f.chmod(0500)}
  end
 end
 json_new(ROOT+'/attempt-intent-v1.json',{source:SOURCE,admission_sha256:ADMISSION_SHA,state:'ONE_ATTEMPT_ONLY',created_at:Time.now.utc.iso8601})
 pins.each{|row|check_pin(*row)}
 helper[1].chmod(0500);helper[4]=0500;result[:helper_mode_changed]=true
 pins.each{|row|check_pin(*row)}
 sources.each{|sc,_|raise 'copied script pin' unless Digest::SHA256.file(sc['path']).hexdigest==sc['sha256']}
 invocation=p.fetch('invocation');deadline=monotonic+600
 result[:stage_attempted]=true
 c=run_exact(invocation.fetch('argv'),invocation.fetch('environment'),ROOT,p['outputs']['stage_stdout'],p['outputs']['stage_stderr'],deadline);calls<<c;json_new(ROOT+'/stage-call-v1.json',c)
 raise 'stage failed, no retry' unless c[:exit_code]==0 && c[:error].nil? && !c[:logs_truncated]
 monitor_internal_logs
 p.fetch('post_native_checks').each_with_index do |v,i|
  c=run_exact(v.fetch('argv'),invocation.fetch('environment'),ROOT,v.fetch('stdout'),v.fetch('stderr'),deadline);calls<<c;json_new(ROOT+"/native-call-#{i+1}-v1.json",c)
  raise 'native readback failed' unless c[:exit_code]==0 && c[:error].nil? && !c[:logs_truncated]
 end
 names=p.fetch('commands');out=ROOT+'/package';payload=out+'/payload/usr/local/bin'
 raise 'inventory order' unless File.binread(out+'/executable-names.txt')==names.join("\n")+"\n"
 [[out,0700],[out+'/payload',0755],[out+'/payload/usr',0755],[out+'/payload/usr/local',0755],[payload,0755]].each do |path,mode|
  st=File.lstat(path);raise 'package directory custody/mode' unless st.directory? && !st.symlink? && st.uid==Process.uid && st.mode&0777==mode
 end
 raise 'staging inventory' unless Dir.children(payload).sort==(names+['sow-lint']).sort && File.symlink?(payload+'/sow-lint') && File.readlink(payload+'/sow-lint')=='zeo'
 observations=[]
 names.each do |name|
  input=RECEIVING+'/received-input-v1/'+name;unsigned=index['members'].find{|m|m['path']==name}.fetch('sha256');signed=out+'/'+name+'-signed';record_path=signed+'.signing-record.json'
  sf,ss,signed_sha=new_output_file(signed,40000000,[0700]);held<<sf
  pf,ps,payload_sha=new_output_file(payload+'/'+name,40000000,[0755]);held<<pf;raise 'payload signed bytes differ' unless payload_sha==signed_sha
  rf,rs,record_sha=new_output_file(record_path,100000,[0600]);held<<rf;record=parse_json(rf.read)
  want={'input_path'=>input,'input_sha256'=>unsigned,'output_path'=>signed,'output_sha256'=>signed_sha,'signer_script_commit'=>'unknown','binary_source_commit'=>SOURCE,'identifier'=>'com.zeroemployeeorg.zero-employee.'+name,'team_identifier'=>'4CY8NU24K8','certificate_fingerprint_sha1'=>'18518F308DBD22D522C9E89E627278C81D5BC754'}
  raise 'record schema' unless record.keys.sort==(want.keys+['designated_requirement']).sort
  want.each{|key,value|raise 'record scope mismatch' unless record[key]==value}
  encoded=record.fetch('designated_requirement');raise 'DR prefix' unless encoded.start_with?('base64:');dr=Base64.strict_decode64(encoded.delete_prefix('base64:'))
  raise 'DR native mismatch' unless dr==File.binread(ROOT+'/native/'+name+'-requirement.stdout') && dr.include?('designated =>') && !dr.downcase.include?('cdhash')
  display=File.binread(ROOT+'/native/'+name+'-display.stderr');fields={}
  display.lines.each{|line|k,v=line.strip.split('=',2);next unless %w[Identifier TeamIdentifier Timestamp CDHash].include?(k);raise 'duplicate display field' if fields.key?(k);fields[k]=v}
  raise 'native identity/timestamp/runtime' unless fields['Identifier']==want['identifier'] && fields['TeamIdentifier']=='4CY8NU24K8' && fields['Timestamp'] && !['','none'].include?(fields['Timestamp']) && /\A[a-fA-F0-9]{40}\z/.match?(fields['CDHash'].to_s) && display.include?('flags=0x10000(runtime)')
  [[signed,sf,ss,signed_sha,0700],[payload+'/'+name,pf,ps,payload_sha,0755],[record_path,rf,rs,record_sha,0600]].each{|row|check_pin(*row)}
  observations<<{name:name,unsigned_sha256:unsigned,signed_sha256:signed_sha,signing_record_sha256:record_sha,cdhash:fields['CDHash'].downcase,timestamp:fields['Timestamp'],identifier:fields['Identifier'],signed_path:signed,payload_path:payload+'/'+name}
 end
 package=p.fetch('outputs').fetch('package');pk,st,package_sha=new_output_file(package,134217728,[0600,0644]);held<<pk;raise 'package format' unless pk.read(4)=='xar!'
 pins.each{|row|check_pin(*row)}
 sources.each{|sc,_|raise 'script changed' unless Digest::SHA256.file(sc['path']).hexdigest==sc['sha256']}
 p.fetch('native_tools').each{|tool|raise 'native tool changed' unless File.realpath(tool['path'])==tool['realpath'] && Digest::SHA256.file(tool['path']).hexdigest==tool['sha256']}
 raise 'package path changed' unless stamp(st)==stamp(pk.stat) && [File.lstat(package).dev,File.lstat(package).ino]==[st.dev,st.ino]
 result.merge!({state:'SIGNED_PRESUBMIT_PACKAGE',source:SOURCE,package:package,package_sha256:package_sha,package_bytes:st.size,signed:observations,signer_script_commit:'unknown',decoded_payload_verified:false,notarized:false,installed:false})
rescue Exception=>e
 result.merge!({state:'HELD',error:e.class.name+': '+e.message,automatic_retry:false})
ensure
 result[:completed_at]=Time.now.utc.iso8601;result[:calls]=calls;json_new(ROOT+'/presubmit-result-v1.json',result) if created
 held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(result)
exit(result[:state]=='SIGNED_PRESUBMIT_PACKAGE' ? 0 : 1)
