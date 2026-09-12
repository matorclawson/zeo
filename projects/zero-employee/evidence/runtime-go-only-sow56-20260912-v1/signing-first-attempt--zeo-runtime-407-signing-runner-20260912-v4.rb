# Finite Principal-reviewed invocation instrument; no arguments or general runner API.
# PREPARED ONLY. Execution requires separate admission of these exact bytes.
# Uses the prior publisher runner's cleared-env/direct-argv/exclusive-log pattern,
# adding bounded streams and an owned, unreaped process-group deadline.
require 'json'
require 'digest'
require 'base64'
require 'time'

raise 'no arguments accepted' unless ARGV.empty?
Process.umask(0077)
ROOT='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-signing-20260912-v1'
RECEIVING='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-407-darwin-receiving-20260912-v1'
PROPOSAL='/tmp/zeo-runtime-407-signing-admission-20260912-v2.json'
PROPOSAL_SHA='b75ce40b17d2ffd8a38ae2dcd939b656e07a95d3b0f0c1b9e9f18cd62f50af3e'
ASSESSMENT='/tmp/zeo-runtime-407-signing-source-assessment-20260912-v1.md'
ASSESSMENT_SHA='cfec7051d02c275786e32ae212f62aa039cf9730b2a84d6825edd0089bb6afd9'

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
      found=Process.waitpid2(pid,Process::WNOHANG)
      if found; status=found[1];reaped=true;break;end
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

held=[];root_created=false;calls=[];result={state:'PREPARING',started_at:Time.now.utc.iso8601,runtime_executed:false,helper_mode_changed:false,signer_attempted:false}
Signal.trap('INT'){raise Interrupt,'operator interruption'}
Signal.trap('TERM'){raise Interrupt,'runner termination requested'}
begin
  proposal_file,_=pinned_file(PROPOSAL,PROPOSAL_SHA);held<<proposal_file
  packet=JSON.parse(proposal_file.read)
  raise 'wrong custody root' unless packet.fetch('custody_root')==ROOT
  raise 'existing signing attempt requires reconciliation, never retry' if File.exist?(ROOT)||File.symlink?(ROOT)
  private_ancestry(File.dirname(ROOT));private_ancestry(RECEIVING)
  assessment_file,_=pinned_file(ASSESSMENT,ASSESSMENT_SHA);held<<assessment_file
  script_file,_=pinned_file(packet.fetch('script').fetch('review_copy'),packet.fetch('script').fetch('sha256'));held<<script_file
  index_file,_=pinned_file(RECEIVING+'/received-member-index-v1.json','b565fb1ad62fe2fefc708b6c3bf932f1bef985f79a88effaf34f99c6d56678cf');held<<index_file
  index=JSON.parse(index_file.read)
  pins=[]
  index.fetch('members').each do |member|
    path=RECEIVING+'/received-input-v1/'+member.fetch('path')
    private_ancestry(File.dirname(path))
    f,st=pinned_file(path,member.fetch('sha256'));held<<f;pins<<[path,f,st,member.fetch('sha256'),0600]
  end
  [[packet['subject']['receiving_receipt'],packet['subject']['receiving_receipt_sha256']],
   [packet['helper']['receiving_record'],packet['helper']['receiving_record_sha256']],
   [RECEIVING+'/helper-8b/build-manifest.json','bcce39d3811e4c772ac829192acb08eeae56131fa3a08ce896308050e914d692'],
   [RECEIVING+'/helper-8b/build-metadata/zeo-release-support.txt','0b6798b7def5c36ed706a6cb11ecf7880f426350a89cb985f021371f9234176a']].each do |path,sha|
    private_ancestry(File.dirname(path));f,st=pinned_file(path,sha);held<<f;pins<<[path,f,st,sha,0600]
  end
  helper_path=packet.fetch('helper').fetch('path')
  private_ancestry(File.dirname(helper_path))
  helper,helper_before=pinned_file(helper_path,packet.fetch('helper').fetch('sha256'));held<<helper
  Dir.mkdir(ROOT,0700);root_created=true
  %w[instrument instrument/scripts signed tmp].each{|name|Dir.mkdir(ROOT+'/'+name,0700)}
  json_new(ROOT+'/admission.json',packet)
  write_new(ROOT+'/source-assessment.md',assessment_file.read)
  write_new(packet['script']['path'],script_file.read)
  private_ancestry(packet['invocation']['cwd'])
  raise 'unexpected instrument inventory' unless Dir.children(ROOT+'/instrument').sort==['scripts'] && Dir.children(ROOT+'/instrument/scripts')==['sign-zeo-binary-v5.sh']
  json_new(ROOT+'/attempt-intent-v1.json',{proposal_sha256:PROPOSAL_SHA,script_sha256:packet['script']['sha256'],helper_sha256:packet['helper']['sha256'],source:packet['source'],argv:packet['invocation']['argv'],environment:packet['invocation']['environment'],state:'ONE_ATTEMPT_ONLY',created_at:Time.now.utc.iso8601})
  raise 'helper changed before admission' unless digest_io(helper)==packet['helper']['sha256'] && [File.lstat(helper_path).dev,File.lstat(helper_path).ino]==[helper_before.dev,helper_before.ino]
  helper.chmod(0500)
  result[:helper_mode_changed]=true
  pins<<[helper_path,helper,helper_before,packet['helper']['sha256'],0500]
  pins.each do |path,f,original,sha,mode|
    current=File.lstat(path)
    raise 'pre-invocation input identity changed' unless current.file? && !current.symlink? && current.uid==Process.uid && (current.mode&0777)==mode && [current.dev,current.ino]==[original.dev,original.ino]
    raise 'pre-invocation input digest changed' unless digest_io(f)==sha
  end
  raise 'copied script changed' unless Digest::SHA256.file(packet['script']['path']).hexdigest==packet['script']['sha256']
  deadline=monotonic+180
  invocation=packet.fetch('invocation')
  result[:signer_attempted]=true
  signer=run_exact(invocation['argv'],invocation['environment'],invocation['cwd'],packet['outputs']['stdout'],packet['outputs']['stderr'],deadline)
  calls<<signer;json_new(ROOT+'/signer-call-result-v1.json',signer)
  raise 'signer did not complete successfully' unless signer[:exit_code]==0 && signer[:error].nil?
  packet.fetch('post_signature_readonly_invocations').each_with_index do |v,i|
    call=run_exact(v['argv'],invocation['environment'],invocation['cwd'],v['stdout'],v['stderr'],deadline)
    calls<<call;json_new(ROOT+"/native-call-#{i+1}-result-v1.json",call)
    raise 'native readback did not complete successfully' unless call[:exit_code]==0 && call[:error].nil?
  end
  pins.each do |path,f,original,sha,mode|
    current=File.lstat(path)
    raise 'admitted input path or mode changed' unless current.file? && !current.symlink? && current.uid==Process.uid && (current.mode&0777)==mode && [current.dev,current.ino]==[original.dev,original.ino]
    raise 'admitted input bytes changed' unless digest_io(f)==sha
  end
  raise 'admitted script bytes changed' unless Digest::SHA256.file(packet['script']['path']).hexdigest==packet['script']['sha256']
  output=packet['outputs']['binary'];record_path=packet['outputs']['record']
  signed=File.open(output,File::RDONLY|File::NOFOLLOW|File::NONBLOCK);held<<signed
  raise 'signed output custody mismatch' unless signed.stat.file? && signed.stat.uid==Process.uid && (signed.stat.mode&0777)==0700 && signed.stat.size<=40000000
  signed_before=signed.stat
  signed_sha=digest_io(signed)
  signed_link=File.lstat(output)
  raise 'signed output identity changed' unless stamp(signed_before)==stamp(signed.stat) && signed_link.file? && !signed_link.symlink? && [signed_link.dev,signed_link.ino]==[signed_before.dev,signed_before.ino]
  record_file=File.open(record_path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK);held<<record_file
  raise 'record custody mismatch' unless record_file.stat.file? && record_file.stat.uid==Process.uid && (record_file.stat.mode&0777)==0600 && record_file.stat.size<=100000
  record_before=record_file.stat
  record_bytes=record_file.read(100001)
  record_link=File.lstat(record_path)
  raise 'record changed during reading' unless record_bytes.bytesize==record_before.size && stamp(record_before)==stamp(record_file.stat) && record_link.file? && !record_link.symlink? && [record_link.dev,record_link.ino]==[record_before.dev,record_before.ino]
  record=JSON.parse(record_bytes)
  want={'input_path'=>packet['subject']['input'],'input_sha256'=>packet['subject']['input_sha256'],'output_path'=>output,'output_sha256'=>signed_sha,'signer_script_commit'=>'unknown','binary_source_commit'=>packet['source'],'identifier'=>'com.zeroemployeeorg.zero-employee.zeo','team_identifier'=>'4CY8NU24K8','certificate_fingerprint_sha1'=>'18518F308DBD22D522C9E89E627278C81D5BC754'}
  raise 'signing record field set mismatch' unless record.keys.sort==(want.keys+['designated_requirement']).sort
  want.each{|key,value|raise 'signing record identity mismatch' unless record[key]==value}
  encoded=record.fetch('designated_requirement');raise 'DR encoding missing' unless encoded.start_with?('base64:')
  dr=Base64.strict_decode64(encoded.delete_prefix('base64:'))
  raise 'DR differs from native readback' unless dr==File.binread(ROOT+'/native-requirement.stdout') && dr.include?('designated =>') && !dr.downcase.include?('cdhash')
  display=File.binread(ROOT+'/native-display.stderr');fields={}
  display.lines.each do |line|
    key,value=line.strip.split('=',2);next unless %w[TeamIdentifier Identifier Timestamp].include?(key)
    raise 'ambiguous native identity' if fields.key?(key);fields[key]=value
  end
  raise 'native identity mismatch' unless fields['TeamIdentifier']=='4CY8NU24K8' && fields['Identifier']=='com.zeroemployeeorg.zero-employee.zeo' && fields['Timestamp'] && !['','none'].include?(fields['Timestamp']) && display.include?('flags=0x10000(runtime)')
  signed_link=File.lstat(output)
  record_link=File.lstat(record_path)
  raise 'signed output changed during readback' unless digest_io(signed)==signed_sha && stamp(signed_before)==stamp(signed.stat) && signed_link.file? && !signed_link.symlink? && [signed_link.dev,signed_link.ino]==[signed_before.dev,signed_before.ino]
  raise 'record changed after native comparison' unless digest_io(record_file)==Digest::SHA256.hexdigest(record_bytes) && stamp(record_before)==stamp(record_file.stat) && record_link.file? && !record_link.symlink? && [record_link.dev,record_link.ino]==[record_before.dev,record_before.ino]
  result.merge!({state:'SIGNED_AND_NATIVE_VERIFIED',signed_sha256:signed_sha,signing_record_sha256:Digest::SHA256.hexdigest(record_bytes),timestamp:fields['Timestamp'],signer_script_commit:'unknown',script_source:packet['script']['original_source'],script_sha256:packet['script']['sha256'],helper_source:packet['helper']['source'],source:packet['source'],notarized:false,gatekeeper_assessed:false,installed:false,candidate_executed:false})
rescue Exception => e
  result.merge!({state:'HELD',error:e.class.name+': '+e.message,automatic_retry:false})
ensure
  result[:completed_at]=Time.now.utc.iso8601;result[:calls]=calls
  json_new(ROOT+'/signer-result-v1.json',result) if root_created
  held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(result)
exit(result[:state]=='SIGNED_AND_NATIVE_VERIFIED' ? 0 : 1)
