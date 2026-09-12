# Data-only archive instrument; reused signed runner v5 capture functions.
require 'json'
require 'digest'
require 'time'
File.umask(0077)
raise 'no args' unless ARGV.empty?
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
plan_path='/tmp/zeo-runtime-727-standalone-archive-proposal-20260912-v1.json'
raise 'plan digest' unless Digest::SHA256.file(plan_path).hexdigest=='83125e1927f11fa6f4f2ebfc90f4fecb0dbcb8c6cb0d9eec837adfcec6633be2'
p=JSON.parse(File.read(plan_path));root=p['custody']['path'];created=false;held=[];calls=[]
r={state:'PREPARING',started_at:Time.now.utc.iso8601,submit_attempted:false,runtime_executed:false}
Signal.trap('INT'){raise Interrupt,'interrupted'}
Signal.trap('TERM'){raise Interrupt,'terminated'}
begin
 raise 'existing custody' if File.exist?(root)||File.symlink?(root)
 private_ancestry(File.dirname(root));private_ancestry(File.dirname(p['signed']['path']))
 subject,original=pinned_file(p['signed']['path'],p['signed']['sha256'],0700);held<<subject
 record,_=pinned_file(p['signing_record']['path'],p['signing_record']['sha256']);held<<record
 result,_=pinned_file(p['signing_result']['path'],p['signing_result']['sha256']);held<<result
 manifest,manifest_st=pinned_file(p['manifest']['path'],p['manifest']['sha256']);held<<manifest
 rec=JSON.parse(record.read);observed=JSON.parse(result.read);man=JSON.parse(manifest.read)
 raise 'manifest source/input' unless man['source_commit']==p['source'] && man['binary_sha256']==rec['input_sha256'] && man['goos']=='darwin' && man['goarch']=='arm64'
 raise 'signed source/record mismatch' unless rec['binary_source_commit']==p['source'] && rec['output_path']==p['signed']['path'] && rec['output_sha256']==p['signed']['sha256'] && rec['identifier']==p['signed']['identifier'] && rec['team_identifier']==p['signed']['team']
 raise 'native readback not successful' unless observed['state']=='SIGNED_NATIVE_READBACK_PASS' && observed['source']==p['source'] && observed['original_result_sha256']==p['signing_result']['original_held_preserved'] && observed.fetch('calls').length==27 && observed['calls'].all?{|c|c['exit_code']==0 && c['error'].nil? && c['signal'].nil? && c['logs_truncated']==false}
 observation=observed.fetch('observations').select{|o|o['name']=='zeo'}
 raise 'runtime native observation mismatch' unless observation.length==1 && observation[0]['signed_path']==p['signed']['path'] && observation[0]['signed_sha256']==p['signed']['sha256'] && observation[0]['unsigned_sha256']==rec['input_sha256'] && observation[0]['cdhash']==p['signed']['cdhash'] && observation[0]['identifier']==p['signed']['identifier']
 p['tools'].each{|t|raise 'tool drift' unless Digest::SHA256.file(t['path']).hexdigest==t['sha256']}
 Dir.mkdir(root,0700);created=true;Dir.mkdir(root+'/tmp',0700)
 json_new(root+'/preparation.json',p)
 Dir.mkdir(root+'/input',0700)
 subject.rewind
 File.open(p['copy']['path'],File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0700) do |copy|
  total=0
  while (chunk=subject.read(1048576))
   total+=chunk.bytesize;raise 'copy input exceeded expected size' if total>p['signed']['size']
   copy.write(chunk)
  end
  raise 'copy input short' unless total==p['signed']['size']
  copy.flush;copy.fsync
 end
 copied,copied_st=pinned_file(p['copy']['path'],p['signed']['sha256'],0700);held<<copied
 ['argv','listing_argv','member_stream_argv'].each_with_index do |key,i|
  c=run_exact(p['archive'][key],p['environment'],root,root+"/archive-call-#{i+1}.stdout",root+"/archive-call-#{i+1}.stderr",monotonic+60,i==2 ? 40000000 : (2<<20))
  calls<<c;json_new(root+"/archive-call-#{i+1}.json",c)
  raise 'archive call failed' unless c[:exit_code]==0 && c[:error].nil?
 end
 raise 'copy changed' unless stamp(copied.stat)==stamp(copied_st) && digest_io(copied)==p['signed']['sha256']
 raise 'member list' unless File.binread(root+'/archive-call-2.stdout')=="zeo\n"
 raise 'member bytes' unless File.size(root+'/archive-call-3.stdout')==p['signed']['size'] && Digest::SHA256.file(root+'/archive-call-3.stdout').hexdigest==p['signed']['sha256']
 archive=p['archive']['path'];af=File.open(archive,File::RDONLY|File::NOFOLLOW|File::NONBLOCK);held<<af;st=af.stat
 raise 'archive file' unless st.file? && st.uid==Process.uid && (st.mode&0777)==0600 && st.size<40000000
 raw=af.read(40000001);raise 'archive changed' unless raw.bytesize==st.size && stamp(st)==stamp(af.stat)
 # Fixed one-member stored ZIP: reject directories, links, encryption, extra fields,
 # data descriptors, prepended/trailing bytes, duplicate central entries and comments.
 raise 'local signature' unless raw[0,4]==[0x04034b50].pack('V')
 l=raw[4,26].unpack('v5V3v2');flags=l[1];method=l[2];size=l[7];name_len=l[8];extra_len=l[9]
 raise 'local fields' unless flags==0 && method==0 && l[6]==size && size==p['signed']['size'] && name_len==3 && extra_len==0 && raw[30,3]=='zeo'
 central=33+size;raise 'central signature' unless raw[central,4]==[0x02014b50].pack('V')
 c=raw[central+4,42].unpack('v6V3v5V2')
 raise 'central fields' unless c[2]==0 && c[3]==0 && c[7]==size && c[8]==size && c[9]==3 && c[10]==0 && c[11]==0 && c[12]==0 && c[15]==0 && raw[central+46,3]=='zeo'
 raise 'central mode' unless (c[0]>>8)==3 && ((c[14]>>16)&0170000)==0100000
 eocd=central+49;raise 'end signature' unless raw[eocd,4]==[0x06054b50].pack('V')
 e=raw[eocd+4,18].unpack('v4V2v');raise 'end shape' unless e==[0,0,1,1,49,central,0] && raw.size==eocd+22
 raise 'stored body digest' unless Digest::SHA256.hexdigest(raw[33,size])==p['signed']['sha256']
 current=File.lstat(p['signed']['path']);raise 'subject changed' unless stamp(subject.stat)==stamp(original) && [current.dev,current.ino]==[original.dev,original.ino] && digest_io(subject)==p['signed']['sha256']
 r.merge!({state:'ARCHIVE_VERIFIED_NO_SUBMISSION',archive:archive,archive_size:st.size,archive_sha256:Digest::SHA256.hexdigest(raw),member:'zeo',member_size:size,member_sha256:p['signed']['sha256'],source:p['source'],signed_cdhash:p['signed']['cdhash'],structural_checks:'one regular stored member, exact names, no extras/comments/encryption/descriptors or trailing data'})
rescue Exception=>e
 r.merge!({state:'HELD',error:e.class.name+': '+e.message})
ensure
 r[:completed_at]=Time.now.utc.iso8601;r[:calls]=calls
 json_new(root+'/archive-result-v1.json',r) if created
 held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(r)
exit(r[:state]=='ARCHIVE_VERIFIED_NO_SUBMISSION' ? 0 : 1)
