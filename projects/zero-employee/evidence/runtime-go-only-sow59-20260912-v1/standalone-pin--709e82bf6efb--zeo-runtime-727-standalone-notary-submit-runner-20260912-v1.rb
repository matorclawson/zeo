# One exact notarization submission; PREPARED ONLY pending Principal admission.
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
def run_exact(argv,env,cwd,stdout_path,stderr_path,deadline,limit=(2<<20))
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

class UniqueJSON < Hash
 def []=(k,v);raise 'duplicate JSON key' if key?(k);super;end
end
def json_bytes(bytes)
 JSON.parse(bytes,object_class:UniqueJSON,max_nesting:64)
end
def recheck(pins)
 pins.each do |path,f,before,sha|
  now=File.lstat(path)
  raise 'input custody changed' unless now.file? && !now.symlink? && stamp(before)==stamp(f.stat) && [now.dev,now.ino]==[before.dev,before.ino]
  raise 'input digest changed' unless digest_io(f)==sha
 end
end
def call_json(root,name,argv,env,seconds,limit,calls)
 c=run_exact(argv,env,root,root+'/'+name+'.stdout',root+'/'+name+'.stderr',monotonic+seconds,limit)
 calls<<c;json_new(root+'/'+name+'-call.json',c)
 raise 'native call failed or uncertain; do not retry' unless c[:exit_code]==0 && c[:error].nil? && !c[:logs_truncated]
 json_bytes(File.binread(root+'/'+name+'.stdout'))
end
root='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-standalone-notary-submission-20260912-v1'
packet='/tmp/zeo-runtime-727-standalone-notarization-submission-20260912-v1.json'
packet_sha='5666c0c50521843c56f690520d8b4f7ecdd6ffc58468602efa9e0f1f85888237'
held=[];pins=[];calls=[];created=false
result={state:'PREPARING',started_at:Time.now.utc.iso8601,submission_attempted:false,submission_id:nil,automatic_resubmit:false,runtime_executed:false,installed:false,gatekeeper_assessed:false}
Signal.trap('INT'){raise Interrupt,'operator interruption'}
Signal.trap('TERM'){raise Interrupt,'termination requested'}
begin
 raise 'existing attempt custody: reconcile only, never resubmit' if File.exist?(root)||File.symlink?(root)
 private_ancestry(File.dirname(root))
 f,b=pinned_file(packet,packet_sha);held<<f;pins<<[packet,f,b,packet_sha];p=json_bytes(f.read)
 raise 'wrong scope' unless p['submission_root']==root && p['source']=='727ac7cb32e70bfea4220a7c90a38fa6f324ae2c'
 [[p['archive']['path'],p['archive']['sha256'],0600],
  [p['signed']['path'],p['signed']['sha256'],0700],
  [p['signing_record']['path'],p['signing_record']['sha256'],0600],
  [p['signing_result']['path'],p['signing_result']['sha256'],0600],
  [p['archive_result']['path'],p['archive_result']['sha256'],0600],
  [p['manifest']['path'],p['manifest']['sha256'],0600]].each do |path,sha,mode|
  private_ancestry(File.dirname(path));f,b=pinned_file(path,sha,mode);held<<f;pins<<[path,f,b,sha]
 end
 p['tools'].each{|t|raise 'trusted tool drift' unless Digest::SHA256.file(t['path']).hexdigest==t['sha256']}
 raise 'signed size' unless File.size(p['signed']['path'])==p['signed']['size']
 raise 'archive size' unless File.size(p['archive']['path'])==p['archive']['size']
 lookup=lambda{|path| entry=pins.find{|x|x[0]==path};raise 'missing held input' unless entry;entry[1].rewind;json_bytes(entry[1].read)}
 rec=lookup.call(p['signing_record']['path']);native=lookup.call(p['signing_result']['path']);man=lookup.call(p['manifest']['path']);ar=lookup.call(p['archive_result']['path'])
 raise 'manifest source/architecture/input mismatch' unless man['source_commit']==p['source'] && man['goos']=='darwin' && man['goarch']=='arm64' && man['binary_sha256']==rec['input_sha256']
 raise 'signing record source/identity mismatch' unless rec['binary_source_commit']==p['source'] && rec['output_path']==p['signed']['path'] && rec['output_sha256']==p['signed']['sha256'] && rec['identifier']==p['signed']['identifier'] && rec['team_identifier']==p['signed']['team']
 raise 'native readback failed or wrong source' unless native['state']=='SIGNED_NATIVE_READBACK_PASS' && native['source']==p['source'] && native['original_result_sha256']==p['signing_result']['original_held_preserved'] && native.fetch('calls').length==27 && native['calls'].all?{|c|c['exit_code']==0 && c['error'].nil? && c['signal'].nil? && c['logs_truncated']==false}
 obs=native.fetch('observations').select{|o|o['name']=='zeo'}
 raise 'runtime native observation mismatch' unless obs.length==1 && obs[0]['signed_path']==p['signed']['path'] && obs[0]['signed_sha256']==p['signed']['sha256'] && obs[0]['unsigned_sha256']==rec['input_sha256'] && obs[0]['cdhash']==p['signed']['cdhash'] && obs[0]['identifier']==p['signed']['identifier']
 raise 'archive result mismatch' unless ar['state']=='ARCHIVE_VERIFIED_NO_SUBMISSION' && ar['source']==p['source'] && ar['archive']==p['archive']['path'] && ar['archive_sha256']==p['archive']['sha256'] && ar['archive_size']==p['archive']['size'] && ar['member']=='zeo' && ar['member_size']==p['signed']['size'] && ar['member_sha256']==p['signed']['sha256'] && ar['signed_cdhash']==p['signed']['cdhash'] && ar.fetch('calls').length==3 && ar['calls'].all?{|c|c['exit_code']==0 && c['error'].nil? && c['signal'].nil? && c['logs_truncated']==false}
 Dir.mkdir(root,0700);created=true;Dir.mkdir(root+'/tmp',0700);json_new(root+'/bound-packet.json',p)
 recheck(pins)
 json_new(root+'/submission-intent-v1.json',{state:'ONE_SUBMISSION_ONLY',packet_sha256:packet_sha,source:p['source'],archive_sha256:p['archive']['sha256'],archive:p['archive']['path'],signed_sha256:p['signed']['sha256'],signed_cdhash:p['signed']['cdhash'],argv:p['submission']['argv'],created_at:Time.now.utc.iso8601})
 recheck(pins)
 result[:submission_attempted]=true
 # The immutable intent is the local attempt barrier. If this call fails, do not
 # replay it even if stdout lacks a UUID: the provider may have accepted upload.
 submitted=call_json(root,'submit',p['submission']['argv'],p['environment'],180,1048576,calls)
 id=submitted['id'];raise 'submission response lacks UUID; reconcile unknown outcome' unless id.is_a?(String) && /\A[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}\z/.match?(id)
 result[:submission_id]=id
 json_new(root+'/submission-id-v1.json',{id:id,archive_sha256:p['archive']['sha256'],response_sha256:calls.last[:stdout_sha256],recorded_at:Time.now.utc.iso8601})
 terminal=nil;poll_deadline=monotonic+720
 12.times do |i|
  raise 'poll budget exhausted: retain ID for read-only continuation' if monotonic>=poll_deadline
  sleep 30 if i>0
  args=p['poll']['argv'].map{|arg|arg=='<ACTUAL_RETURNED_UUID>' ? id : arg}
  info=call_json(root,"info-#{i+1}",args,p['environment'],[30,poll_deadline-monotonic].min,1048576,calls)
  raise 'info ID mismatch' unless info['id'].is_a?(String) && info['id'].downcase==id.downcase
  status=info['status'];result[:last_status]=status
  if ['Accepted','Invalid','Rejected'].include?(status);terminal=status;break;end
  raise 'unknown provider status' unless status=='In Progress'
 end
 raise 'still pending: retain ID for read-only continuation' unless terminal
 args=p['log']['argv'].map{|arg|arg=='<ACTUAL_RETURNED_UUID>' ? id : arg}
 log=call_json(root,'notary-log',args,p['environment'],60,2097152,calls)
 raise 'log ID mismatch' unless log['jobId'].is_a?(String) && log['jobId'].downcase==id.downcase
 raise 'log archive digest/name mismatch' unless log['sha256']==p['archive']['sha256'] && log['archiveFilename']==File.basename(p['archive']['path'])
 result[:provider_status]=log['status'];result[:issues]=log['issues']
 raise 'notarization not Accepted' unless terminal=='Accepted' && log['status']=='Accepted' && log['statusCode']==0
 tickets=log['ticketContents'];raise 'ticket inventory' unless tickets.is_a?(Array) && tickets.length==1
 t=tickets[0];raise 'ticket source/code binding mismatch' unless t.is_a?(Hash) && t['path']==File.basename(p['archive']['path'])+'/zeo' && t['arch']=='arm64' && t['digestAlgorithm']=='SHA-256' && t['cdhash']==p['signed']['cdhash']
 issues=log['issues'];raise 'invalid issues shape' unless issues.nil? || issues.is_a?(Array)
 raise 'Accepted log contains error issue' if issues.is_a?(Array) && issues.any?{|x|!x.is_a?(Hash)||x['severity']=='error'}
 recheck(pins)
 [['verify',['/usr/bin/codesign','--verify','--strict','--verbose=2',p['signed']['path']]],['display',['/usr/bin/codesign','-dvvv',p['signed']['path']]]].each do |name,argv|
  c=run_exact(argv,p['environment'],root,root+'/'+name+'.stdout',root+'/'+name+'.stderr',monotonic+30,1048576);calls<<c;json_new(root+'/'+name+'-call.json',c)
  raise 'post-notary signature readback failed' unless c[:exit_code]==0 && c[:error].nil?
 end
 display=File.binread(root+'/display.stderr');values={}
 display.lines.each{|line|k,v=line.strip.split('=',2);next unless ['CDHash','Identifier','TeamIdentifier'].include?(k);raise 'duplicate native identity' if values.key?(k);values[k]=v}
 raise 'native code identity changed' unless values=={'CDHash'=>p['signed']['cdhash'],'Identifier'=>p['signed']['identifier'],'TeamIdentifier'=>p['signed']['team']}
 recheck(pins)
 result.merge!({state:'ACCEPTED_BINDINGS_VERIFIED_REVIEW_REQUIRED',archive_sha256:p['archive']['sha256'],signed_sha256:p['signed']['sha256'],signed_cdhash:p['signed']['cdhash'],source:p['source'],notary_log_sha256:Digest::SHA256.file(root+'/notary-log.stdout').hexdigest,gatekeeper_assessed:false,stapled:false,installed:false})
rescue Exception=>e
 result.merge!({state:'HELD',error:e.class.name+': '+e.message})
ensure
 result[:completed_at]=Time.now.utc.iso8601;result[:calls]=calls
 json_new(root+'/result-v1.json',result) if created
 held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(result)
exit(result[:state]=='ACCEPTED_BINDINGS_VERIFIED_REVIEW_REQUIRED' ? 0 : 1)
