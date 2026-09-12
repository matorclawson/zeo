# PREPARED ONLY: native standalone notarization verification, no supplied executable invoked.
# Reuses proven407 observation with F1 corrected deadline acceptance and actual727 separate native readback binding.
require "json"
require "digest"
require "time"
raise "no arguments accepted" unless ARGV.empty?
File.umask(0077)
ROOT="/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-codesign-notarization-20260912-v1"
PROPOSAL="/tmp/zeo-runtime-727-codesign-notarization-proposal-20260912-v1.json"
PROPOSAL_SHA="a1e4e6b018af5a0beb01dc80504c95c79a9a4f9b60a6387120145a4c6949163b"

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

held=[];pins=[];created=false;calls=[]
result={state:"PREPARING",started_at:Time.now.utc.iso8601,runtime_executed:false,installed:false,policy_modified:false,notarization_submitted:false}
Signal.trap("INT"){raise Interrupt,"operator interruption"}
Signal.trap("TERM"){raise Interrupt,"runner termination requested"}
begin
  proposal,proposal_st=pinned_file(PROPOSAL,PROPOSAL_SHA);held<<proposal
  packet=JSON.parse(proposal.read)
  pins<<[PROPOSAL,proposal,proposal_st,PROPOSAL_SHA]
  raise "existing assessment requires reconciliation, no retry" if File.exist?(ROOT)||File.symlink?(ROOT)
  private_ancestry(File.dirname(ROOT))
  inputs=[[packet.fetch("signed_artifact"),packet.fetch("signed_sha256"),0700],
    [packet.fetch("signing_record"),packet.fetch("signing_record_sha256"),0600],
    [packet.fetch("signing_result"),packet.fetch("signing_result_sha256"),0600]]
  inputs.each do |path,sha,mode|
    private_ancestry(File.dirname(path))
    f,st=pinned_file(path,sha,mode);held<<f;pins<<[path,f,st,sha]
  end
  record=JSON.parse(pins[2][1].read)
  prior=JSON.parse(pins[3][1].read)
  raise "signed provenance mismatch" unless record["binary_source_commit"]==packet["source"] && record["output_path"]==packet["signed_artifact"] && record["output_sha256"]==packet["signed_sha256"] && record["team_identifier"]=="4CY8NU24K8" && record["identifier"]=="com.zeroemployeeorg.zero-employee.zeo" && record["certificate_fingerprint_sha1"]=="18518F308DBD22D522C9E89E627278C81D5BC754"
  raise "prior signing incomplete" unless prior["state"]=="SIGNED_NATIVE_READBACK_PASS" && prior["source"]==packet["source"] && prior['original_result_sha256']==packet['original_held_sha256'] && prior.fetch("calls").length==27 && prior["calls"].all?{|c|c["exit_code"]==0 && c["error"].nil? && c["signal"].nil? && c["logs_truncated"]==false}
  observed=prior.fetch('observations').select{|o|o['name']=='zeo'}
  raise 'native runtime observation mismatch' unless observed.length==1 && observed[0]['signed_path']==packet['signed_artifact'] && observed[0]['signed_sha256']==packet['signed_sha256'] && observed[0]['unsigned_sha256']==record['input_sha256'] && observed[0]['cdhash']==packet['notarization']['cdhash'] && observed[0]['identifier']==record['identifier']
note=packet.fetch("notarization")
values=[]
[[note.fetch("result"),note.fetch("result_sha256")],[note.fetch("log"),note.fetch("log_sha256")]].each do |path,sha|
  private_ancestry(File.dirname(path))
  nf,ns=pinned_file(path,sha,0600);held<<nf;pins<<[path,nf,ns,sha]
  values<<JSON.parse(nf.read)
end
acceptance,notary_log=values
raise "notarization result binding mismatch" unless acceptance["state"]=="ACCEPTED_BINDINGS_VERIFIED_REVIEW_REQUIRED" && acceptance["source"]==packet["source"] && acceptance["signed_sha256"]==packet["signed_sha256"] && acceptance["submission_id"]==note["submission_id"] && acceptance["archive_sha256"]==note["archive_sha256"] && acceptance["signed_cdhash"]==note["cdhash"] && acceptance["notary_log_sha256"]==note["log_sha256"]
raise "notarization native calls incomplete" unless acceptance.fetch("calls").length==6 && acceptance["calls"].all?{|c|c["exit_code"]==0 && c["error"].nil? && c["signal"].nil? && c["logs_truncated"]==false}
expected_ticket={"path"=>note["archive_name"]+"/zeo","digestAlgorithm"=>"SHA-256","cdhash"=>note["cdhash"],"arch"=>"arm64"}
raise "notary log binding mismatch" unless notary_log["jobId"]==note["submission_id"] && notary_log["status"]=="Accepted" && notary_log["statusCode"]==0 && notary_log["sha256"]==note["archive_sha256"] && notary_log["archiveFilename"]==note["archive_name"] && notary_log["ticketContents"]==[expected_ticket] && notary_log["issues"].nil?
result[:notarization_submission_id]=note["submission_id"]
result[:notarization_result_sha256]=note["result_sha256"]
result[:notarization_log_sha256]=note["log_sha256"]
  expected_argv=["/usr/bin/codesign","--verify","--strict","--verbose=4","-R=notarized","--check-notarization",packet.fetch("signed_artifact")]
  raise "unexpected native observation" unless packet.fetch("commands").length==1 && packet["commands"][0]["argv"]==expected_argv
  tool=packet.fetch("tool")
  system,system_st=pinned_system_tool(tool.fetch("path"),tool.fetch("sha256"));held<<system;pins<<[tool["path"],system,system_st,tool["sha256"]]
  Dir.mkdir(ROOT,0700);created=true
  proposal.rewind
  write_new(ROOT+"/proposal.json",proposal.read)
  json_new(ROOT+"/intent.json",{state:"ONE_NATIVE_ASSESSMENT_ATTEMPT",proposal_sha256:PROPOSAL_SHA,signed_sha256:packet["signed_sha256"],source:packet["source"]})
  deadline=monotonic+180
  packet.fetch("commands").each_with_index do |command,i|
    pins.each{|pin|recheck_pin(*pin)}
    call=run_exact(command.fetch("argv"),packet.fetch("environment"),packet.fetch("cwd"),command.fetch("stdout"),command.fetch("stderr"),deadline)
    calls<<call;json_new(ROOT+"/call-"+(i+1).to_s+".json",call)
    pins.each{|pin|recheck_pin(*pin)}
    raise "native assessment process incomplete" unless call[:error].nil? && call[:signal].nil? && !call[:logs_truncated]
    raise "native command nonzero; inspect retained diagnostic" unless call[:exit_code]==0
  end
  raise "assessment command count mismatch" unless calls.length==1
  result.merge!({state:"NOTARIZATION_REQUIREMENT_EXIT_ZERO_REVIEW_REQUIRED",signed_sha256:packet["signed_sha256"],source:packet["source"],notarization_requirement_observed:true,verification_exit_code:0,online_ticket_check_requested:true})
rescue Exception => error
  result.merge!({state:"HELD",error:error.class.name+": "+error.message,automatic_retry:false})
ensure
  result[:completed_at]=Time.now.utc.iso8601;result[:calls]=calls
  json_new(ROOT+"/result.json",result) if created
  held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(result)
exit(result[:state]=="NOTARIZATION_REQUIREMENT_EXIT_ZERO_REVIEW_REQUIRED" ? 0 : 1)
