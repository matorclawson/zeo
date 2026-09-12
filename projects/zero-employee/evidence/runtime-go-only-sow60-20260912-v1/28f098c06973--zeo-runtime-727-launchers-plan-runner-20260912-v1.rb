# One read-only qualified727 product launcher plan; no apply/recovery or consumer pause.
require 'json'
require 'digest'
require 'time'
File.umask(0077)
raise 'no arguments' unless ARGV.empty?
ROOT='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-launchers-plan-20260912-v1'
PROPOSAL='/tmp/zeo-runtime-727-launchers-plan-proposal-20260912-v1.json'
PROPOSAL_SHA='b60a3c6cc5c858023f31cd9bd5c20e94d9425b2baa90d53cca41f18ce3a398b7'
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


def pinned_system_tool(path, sha)
  private_ancestry(File.dirname(path))
  f=File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK)
  st=f.stat
  raise "unsafe system tool" unless st.file? && st.uid==0 && (st.mode&07777)==0755 && st.size<=40000000
  raise "system tool digest mismatch" unless digest_io(f)==sha
  link=File.lstat(path)
  raise "system tool identity changed" unless stamp(st)==stamp(f.stat) && link.file? && !link.symlink? && [link.dev,link.ino]==[st.dev,st.ino]
  [f,st]
rescue Exception
  f.close if f && !f.closed?
  raise
end

def recheck_pin(path,f,st,sha)
  before=f.stat
  link=File.lstat(path)
  raise "pinned descriptor changed" unless stamp(st)==stamp(before)
  raise "pinned path changed" unless link.file? && !link.symlink? && [link.dev,link.ino]==[st.dev,st.ino]
  raise "pinned bytes changed" unless digest_io(f)==sha && stamp(st)==stamp(f.stat)
end

class UniqueJSON < Hash
 def []=(k,v);raise 'duplicate key' if key?(k);super;end
end
def parse(bytes);JSON.parse(bytes,object_class:UniqueJSON,max_nesting:64);end
def identity(path)
 st=File.lstat(path);{'device'=>st.dev,'inode'=>st.ino,'uid'=>st.uid,'mode'=>st.mode}
end
def selector_snapshot(path)
 st=File.lstat(path);v={'path'=>path,'type'=>st.ftype,'uid'=>st.uid,'gid'=>st.gid,'mode'=>st.mode&07777,'dev'=>st.dev,'ino'=>st.ino,'size'=>st.size,'mtime_ns'=>(st.mtime.to_r*1000000000).to_i,'ctime_ns'=>(st.ctime.to_r*1000000000).to_i}
 v['target']=File.readlink(path) if st.symlink?;v['sha256']=Digest::SHA256.file(path).hexdigest if st.file?;v
end
held=[];pins=[];created=false;calls=[]
result={state:'PREPARING',started_at:Time.now.utc.iso8601,bootstrap_attempted:false,runtime_executed:false,consumer_barrier_established:false,launchers_applied:false,mcp_modified:false,processes_stopped:false}
Signal.trap('INT'){raise Interrupt,'interrupted'};Signal.trap('TERM'){raise Interrupt,'terminated'}
begin
 f,st=pinned_file(PROPOSAL,PROPOSAL_SHA);held<<f;pins<<[PROPOSAL,f,st,PROPOSAL_SHA];p=parse(f.read)
 raise 'wrong immutable operation' unless p['root']==ROOT&&p['source']=='727ac7cb32e70bfea4220a7c90a38fa6f324ae2c'&&p['consumer_barrier']['state']=='NOT_ESTABLISHED'
 [ROOT,p['journal']].each{|x|raise 'existing evidence or journal' if File.exist?(x)||File.symlink?(x);private_ancestry(File.dirname(x))}
 boot=p.fetch('bootstrap');installed=p.fetch('installed');barrier=p.fetch('consumer_barrier');receiving=boot.fetch('qualification');gate=boot.fetch('full_gate')
 values={}
 [['bootstrap',boot['path'],boot['sha256'],0500],['sidecar',boot['sidecar'],boot['sidecar_sha256'],0600],['binary',installed['binary'],installed['sha256'],0700],['manifest',installed['manifest'],installed['manifest_sha256'],0600],['install-result',installed['result'],installed['result_sha256'],0600],['selectors',p['selectors']['path'],p['selectors']['sha256'],0600],['barrier',barrier['path'],barrier['sha256'],0600],['build-receipt',receiving['receipt'],receiving['receipt_sha256'],0600],['build-log',receiving['log'],receiving['log_sha256'],0600],['full-receipt',gate['receipt'],gate['receipt_sha256'],0600],['full-log',gate['log'],gate['log_sha256'],0600],['receiving-index',receiving['index'],receiving['index_sha256'],0600]].each do |name,path,sha,mode|
  private_ancestry(File.dirname(path)) unless ['selectors','barrier'].include?(name)
  io,stat=pinned_file(path,sha,mode);held<<io;pins<<[path,io,stat,sha]
  values[name]=parse(io.read) if ['manifest','install-result','selectors','build-receipt','full-receipt','receiving-index'].include?(name)
 end
 raise 'barrier path differs from intended preparation reference' unless p['argv'].last==barrier['path']
 bq=values['build-receipt'];fq=values['full-receipt'];index=values['receiving-index']
 [[bq,'53545340f7441a44be52c82d7d6ccce10915e669548b5d7a9a8c8a0bf8e66d98',receiving],[fq,'82e7d5d27e304fa184283af6b4f52ed9e469f9d4186a1b8256761fc2ab8b32a9',gate]].each do |q,request,paths|
  raise 'qualification mismatch' unless q['schema']=='zeo.ci-receipt/v1'&&q['state']=='PASSED'&&q['exit_code']==0&&q['request']['id']==request&&q['request']['head_sha']==p['source']&&q['plan_digest']==q['request']['plan_digest']&&q['log_digest']==paths['log_sha256']&&q['log_bytes']==File.size(paths['log'])
 end
 member=index.fetch('members').select{|m|m['path']=='zeo-bootstrap'}
 raise 'bootstrap receiving source mismatch' unless index['schema']=='zeo.darwin-runtime-receiving/v1'&&index['source']==p['source']&&index['request']==bq['request']['id']&&member.length==1&&member[0]['sha256']==boot['sha256']&&member[0]['size']==File.size(boot['path'])
 sidecar=pins.find{|v|v[0]==boot['sidecar']}[1];sidecar.rewind;lines=sidecar.read.lines.map(&:strip)
 required=["path\tgithub.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap","build\tGOOS=darwin","build\tGOARCH=arm64","build\tvcs.revision="+p['source'],"build\tvcs.modified=false"]
 raise 'bootstrap sidecar identity mismatch' unless required.all?{|line|lines.count(line)==1}
 manifest=values['manifest'];prior=values['install-result']
 raise 'actual installed result mismatch' unless prior['state']=='PINNED_UNSELECTED_REVIEW_REQUIRED'&&prior['source']==p['source']&&prior['signed_sha256']==p['pin_sha256']&&prior['runtime_executed']==false&&prior['selected']==false&&prior.fetch('calls').length==1&&prior['calls'][0]['exit_code']==0&&prior['calls'][0]['error'].nil?&&prior['receipt']==manifest
 raise 'installed pin schema mismatch' unless manifest['schema']=='zeo.binary-pin/v1'&&manifest['state']=='PINNED'&&manifest['source_revision']==p['source']&&manifest['sha256']==p['pin_sha256']&&manifest['version']==p['version']&&manifest['binary']==installed['binary']&&manifest['manifest']==installed['manifest']&&!manifest.key?('active_link')
 selectors=values.fetch('selectors');raise 'selector scope mismatch' unless selectors.map{|x|x['path']}==['/Users/rodbot/.local/bin/zeo','/Users/rodbot/.local/bin/sow-lint','/Users/rodbot/code/zeroemployeeorg/org/.codex/config.toml']
 selectors.each{|x|raise 'selector drift before plan' unless selector_snapshot(x['path'])==x}
 before=%w[zeo sow-lint].map{|name|path=p['bin_directory']+'/'+name;{'name'=>name,'target'=>File.readlink(path),'identity'=>identity(path)}}
 raise 'old targets mismatch' unless before.all?{|x|x['target']==p['expected_old_targets'][x['name']]}
 expected={'schema'=>'zeo.launcher-plan/v1','bin_directory'=>p['bin_directory'],'bin_identity'=>identity(p['bin_directory']),'directory'=>p['journal'],'pin_root'=>p['pin_root'],'pin_sha256'=>p['pin_sha256'],'manifest_sha256'=>installed['manifest_sha256'],'revision'=>p['source'],'version'=>p['version'],'quiescence_reference'=>barrier['path'],'before'=>before}
 argv=[boot['path'],'launchers','plan','--bin-dir',p['bin_directory'],'--directory',p['journal'],'--pin-root',p['pin_root'],'--pin-sha256',p['pin_sha256'],'--revision',p['source'],'--version',p['version'],'--expected-zeo-target',p['expected_old_targets']['zeo'],'--expected-sow-lint-target',p['expected_old_targets']['sow-lint'],'--quiescence-reference',barrier['path']]
 raise 'unexpected command/output' unless p['argv']==argv&&p['stdout']==ROOT+'/plan.json'&&p['stderr']==ROOT+'/plan.stderr'
 launcher_entries=Dir.children(p['bin_directory']).select{|name|name.start_with?('.zeo-launchers')}.sort
 Dir.mkdir(ROOT,0700);created=true;f.rewind;write_new(ROOT+'/proposal.json',f.read)
 json_new(ROOT+'/intent.json',{state:'READ_ONLY_PLAN_ONLY',proposal_sha256:PROPOSAL_SHA,consumer_barrier_established:false,argv:argv})
 pins.each{|pin|recheck_pin(*pin)}
 result[:bootstrap_attempted]=true
 c=run_exact(argv,p['environment'],p['cwd'],p['stdout'],p['stderr'],monotonic+60);calls<<c;json_new(ROOT+'/plan-call.json',c)
 raise 'plan operation failed' unless c[:exit_code]==0&&c[:error].nil?&&c[:signal].nil?&&!c[:logs_truncated]
 raw=File.binread(p['stdout']);raise 'noncanonical or mismatched product plan' unless raw.bytesize<=65536&&parse(raw)==expected&&raw==JSON.pretty_generate(expected)+"\n"
 pins.each{|pin|recheck_pin(*pin)}
 selectors.each{|x|raise 'selector changed during plan' unless selector_snapshot(x['path'])==x}
 raise 'bin directory identity changed' unless identity(p['bin_directory'])==expected['bin_identity']
 raise 'product journal unexpectedly created' if File.exist?(p['journal'])||File.symlink?(p['journal'])
 raise 'launcher transaction entries changed' unless Dir.children(p['bin_directory']).select{|name|name.start_with?('.zeo-launchers')}.sort==launcher_entries
 result.merge!({state:'LAUNCHER_PLAN_GENERATED_BARRIER_NOT_ESTABLISHED',source:p['source'],plan:p['stdout'],plan_sha256:Digest::SHA256.hexdigest(raw),plan_bytes:raw.bytesize,quiescence_reference:barrier['path'],journal_absent:true,selectors_unchanged:true})
rescue Exception=>e
 result.merge!({state:'HELD',error:e.class.name+': '+e.message,automatic_retry:false})
ensure
 result[:completed_at]=Time.now.utc.iso8601;result[:calls]=calls;json_new(ROOT+'/result.json',result) if created;held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(result)
exit(result[:state]=='LAUNCHER_PLAN_GENERATED_BARRIER_NOT_ESTABLISHED' ? 0 : 1)
