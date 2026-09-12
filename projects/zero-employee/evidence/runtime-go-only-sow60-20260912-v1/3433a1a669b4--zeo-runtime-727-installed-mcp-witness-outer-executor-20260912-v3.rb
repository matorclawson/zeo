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
  # Allow the inner supervisor its complete five-second cleanup plus margin.
  sleep 7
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
      # Bounded drain after the seven-second TERM/KILL cleanup. No retry or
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

pins=[];held=[];outcome=nil
begin
  packet='/tmp/zeo-runtime-727-installed-mcp-witness-outer-20260912-v3.json'
  packet_sha='e2b3e5d4a782b232ce90416877e6f9ea11acbc55d162a0a0b8d1d01d46f23427'
  f,st=pinned_file(packet,packet_sha);held<<f;pins<<[packet,f,st,packet_sha]
  p=JSON.parse(f.read)
  [[p.fetch('runner'),p.fetch('runner_sha256')],[p.fetch('packet'),p.fetch('packet_sha256')],[p.fetch('request_data'),p.fetch('request_sha256')]].each do |path,sha|
    f,st=pinned_file(path,sha);held<<f;pins<<[path,f,st,sha]
  end
  ruby=File.open(p.fetch('interpreter'),File::RDONLY|File::NOFOLLOW|File::NONBLOCK);held<<ruby;st=ruby.stat
  raise 'interpreter identity mismatch' unless st.file? && st.uid==0 && (st.mode&07777)==0555 && st.size==134912 && digest_io(ruby)==p.fetch('interpreter_sha256')
  pins<<[p.fetch('interpreter'),ruby,st,p.fetch('interpreter_sha256')]
  p.fetch('startup_files').each do |row|
    f=File.open(row.fetch('path'),File::RDONLY|File::NOFOLLOW|File::NONBLOCK);held<<f;st=f.stat
    raise 'interpreter startup file mismatch' unless st.file? && st.uid==row.fetch('uid') && (st.mode&07777)==row.fetch('mode') && st.size==row.fetch('bytes') && digest_io(f)==row.fetch('sha256')
    pins<<[row.fetch('path'),f,st,row.fetch('sha256')]
  end
  check=lambda do
    pins.each do |path,f,st,sha|
      current=File.lstat(path)
      raise 'outer input namespace drift' unless current.file? && !current.symlink? && [current.dev,current.ino]==[st.dev,st.ino] && stamp(f.stat)==stamp(st)
      raise 'outer input byte drift' unless digest_io(f)==sha && stamp(f.stat)==stamp(st)
    end
  end
  check.call
  private_ancestry(p.fetch('cwd'))
  raise 'existing outer evidence' if [p.fetch('stdout'),p.fetch('stderr'),'/tmp/zeo-runtime-727-installed-mcp-witness-execution-20260912-v1-call.json'].any?{|path|File.exist?(path)||File.symlink?(path)}
  Signal.trap('INT'){raise Interrupt,'outer interrupted'}
  Signal.trap('TERM'){raise Interrupt,'outer terminated'}
  outcome=run_exact(p.fetch('argv'),p.fetch('environment'),p.fetch('cwd'),p.fetch('stdout'),p.fetch('stderr'),monotonic+90,65536)
  check.call
rescue Exception=>e
  outcome||={}
  outcome[:outer_error]=e.class.name+': '+e.message
ensure
  json_new('/tmp/zeo-runtime-727-installed-mcp-witness-execution-20260912-v1-call.json',outcome||{outer_error:'no outcome'})
  held.each{|f|f.close unless f.closed?}
end
STDOUT.write(JSON.generate(outcome)+"\n")
exit(outcome[:exit_code]==0 && outcome[:signal].nil? && outcome[:error].nil? && outcome[:outer_error].nil? && outcome[:logs_truncated]==false ? 0 : 1)
