# Exact data-onlyfdd receiving runner. PREPARED, not admitted or executed.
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
  counts={out_read=>0,err_read=>0};sinks={out_read=>stdout,err_read=>stderr};limits={out_read=>limit,err_read=>1048576}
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
          capacity=limits.fetch(io)-counts[io]
          counts[io]+=data.bytesize
          sinks.fetch(io).write(data.byteslice(0,[capacity,0].max)) if capacity>0
          raise 'output exceeded admitted bound' if counts[io]>limits.fetch(io)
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
            space=limits.fetch(io)-counts[io]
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
   error:problem,logs_truncated:counts.any?{|io,n|n>limits.fetch(io)},stdout_bytes:File.size(stdout_path),stderr_bytes:File.size(stderr_path),
   stdout_sha256:Digest::SHA256.file(stdout_path).hexdigest,
   stderr_sha256:Digest::SHA256.file(stderr_path).hexdigest,
   completed_at:Time.now.utc.iso8601}
end
pfile='/tmp/zeo-runtime-fdd-darwin-receiving-preparation-20260912-v1.json'
receiver='/tmp/zeo-runtime-fdd-darwin-receiver-20260912-v1.rb'
raise 'packet pin' unless Digest::SHA256.file(pfile).hexdigest=='58eb0e8939483dbb563d5b1f8cb913cfb93090fdbad7c5ace9968f5439ec1fa8'
raise 'receiver pin' unless Digest::SHA256.file(receiver).hexdigest=='ce70ce3341eb2b4fadb1d328b002ae66b8418740ec6c57ec088cb664ca4f8fc7'
raise 'Ruby pin' unless Digest::SHA256.file('/usr/bin/ruby').hexdigest=='4d57327e7abe67e1c3f84a0869f4239b3324a3d7ea20a70077450e688282fe4f'
p=JSON.parse(File.read(pfile));root=p['transfer']['destination_root'];created=false;calls=[];result={state:'PREPARING',candidate_executed:false,installed:false}
Signal.trap('INT'){raise Interrupt,'interrupted'}
Signal.trap('TERM'){raise Interrupt,'terminated'}
begin
 raise 'existing receiving custody' if File.exist?(root)||File.symlink?(root)
 private_ancestry(File.dirname(root))
 colima=p['transfer']['argv'][0];raise 'Colima pin' unless Digest::SHA256.file(colima).hexdigest==p['transfer']['colima_sha256']
 Dir.mkdir(root,0700);created=true
 env=p['transfer']['environment'];guest=p['guest_archive']['path']
 # Fixed no-effect preflight checks the exact retained path; this is not a
 # shell interpolation of remote content. Expected path comes from pinned packet.
 script='set -eu; file="$1"; walk="$file"; while :; do test ! -L "$walk"; test "$walk" != / || break; walk=$(dirname "$walk"); done; test -f "$file"; test "$(stat -c %u "$file")" = 65534; test "$(stat -c %s "$file")" = 56474903; sha256sum "$file"'
 argv=[colima,'--profile','zeoci','ssh','--','sudo','-n','sh','-c',script,'--',guest]
 c=run_exact(argv,env,root,root+'/preflight.stdout',root+'/preflight.stderr',monotonic+60,1048576);calls<<c;json_new(root+'/preflight-call.json',c)
 raise 'preflight failed' unless c[:exit_code]==0 && c[:error].nil? && File.read(root+'/preflight.stdout')==p['guest_archive']['sha256']+'  '+guest+"\n"
 c=run_exact(p['transfer']['argv'],env,root,root+'/'+p['transfer']['archive_filename'],root+'/transfer.stderr',monotonic+120,60000000);calls<<c;json_new(root+'/transfer-call.json',c)
 raise 'transfer failed' unless c[:exit_code]==0 && c[:error].nil? && c[:stdout_bytes]==p['guest_archive']['bytes'] && c[:stdout_sha256]==p['guest_archive']['sha256']
 raise 'receiver changed' unless Digest::SHA256.file(receiver).hexdigest=='ce70ce3341eb2b4fadb1d328b002ae66b8418740ec6c57ec088cb664ca4f8fc7'
 c=run_exact(['/usr/bin/ruby',receiver],{'HOME'=>'/Users/rodbot','PATH'=>'/usr/bin:/bin:/usr/sbin:/sbin','LC_ALL'=>'C','TZ'=>'UTC'},root,root+'/receiver.stdout',root+'/receiver.stderr',monotonic+120,1048576);calls<<c;json_new(root+'/receiver-call.json',c)
 raise 'receiver failed' unless c[:exit_code]==0 && c[:error].nil?
 result.merge!({state:'RECEIVED_DATA_ONLY',source:p['source'],request:p['request'],archive_sha256:p['guest_archive']['sha256'],index_sha256:Digest::SHA256.file(root+'/received-member-index-v1.json').hexdigest})
rescue Exception=>e
 result.merge!({state:'HELD',error:e.class.name+': '+e.message})
ensure
 result[:completed_at]=Time.now.utc.iso8601;result[:calls]=calls;json_new(root+'/result-v1.json',result) if created
end
puts JSON.pretty_generate(result)
exit(result[:state]=='RECEIVED_DATA_ONLY' ? 0 : 1)
