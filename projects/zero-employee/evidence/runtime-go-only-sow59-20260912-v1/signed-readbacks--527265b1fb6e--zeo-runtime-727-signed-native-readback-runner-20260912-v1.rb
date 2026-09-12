require 'json'
require 'digest'
require 'base64'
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
ROOT='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-signed-native-readback-20260912-v1'
PACKET='/tmp/zeo-runtime-727-signed-native-readback-admission-20260912-v1.json'
PACKET_SHA='2f2385c7ecf57ebf40d84027a4c7ca307df4e4e0b2aa91e35a6d4c5ddb04b6d0'
held=[];pins=[];calls=[];created=false
result={state:'PREPARING',signed_bytes_modified:false,package_attempted:false,notarized:false,installed:false}
Signal.trap('INT'){raise Interrupt,'interrupted'}
Signal.trap('TERM'){raise Interrupt,'terminated'}
begin
 f,st=pinned_file(PACKET,PACKET_SHA);held<<f;p=parse_json(f.read);pins<<[PACKET,f,st,PACKET_SHA,0600]
 raise 'wrong scope' unless p['root']==ROOT && p['source']=='727ac7cb32e70bfea4220a7c90a38fa6f324ae2c' && p['inputs'].size==27 && p['checks'].size==27
 raise 'existing observation requires reconciliation' if File.exist?(ROOT)||File.symlink?(ROOT)
 private_ancestry(File.dirname(ROOT))
 [['original_admission','original_admission_sha256'],['failure_index','failure_index_sha256'],['original_result','original_result_sha256']].each do |path,sha|
  f,st=pinned_file(p.fetch(path),p.fetch(sha));held<<f;pins<<[p[path],f,st,p[sha],0600]
 end
 p['inputs'].each do |i|
  path=i.fetch('path');private_ancestry(File.dirname(path));mode=i.fetch('mode').to_i(8)
  f,st=pinned_file(path,i.fetch('sha256'),mode);held<<f;pins<<[path,f,st,i['sha256'],mode]
  raise 'input size' unless st.size==i.fetch('bytes')
 end
 p['native_tools'].each{|t|raise 'native pin' unless File.realpath(t['path'])==t['realpath'] && Digest::SHA256.file(t['path']).hexdigest==t['sha256']}
 Dir.mkdir(ROOT,0700);created=true;Dir.mkdir(ROOT+'/tmp',0700)
 json_new(ROOT+'/admission.json',p)
 deadline=monotonic+600
 p['checks'].each_with_index do |v,i|
  c=run_exact(v['argv'],p['environment'],ROOT,v['stdout'],v['stderr'],deadline);calls<<c;json_new(ROOT+"/call-#{i+1}.json",c)
  raise 'native check failed' unless c[:exit_code]==0 && c[:error].nil? && !c[:logs_truncated]
 end
 observations=p['commands'].map do |name|
  record=p['records'].find{|r|r['identifier']=='com.zeroemployeeorg.zero-employee.'+name};raise 'record missing' unless record
  raise 'record identity' unless record['binary_source_commit']==p['source'] && record['team_identifier']=='4CY8NU24K8' && record['certificate_fingerprint_sha1']=='18518F308DBD22D522C9E89E627278C81D5BC754' && record['signer_script_commit']=='unknown'
  dr=Base64.strict_decode64(record.fetch('designated_requirement').delete_prefix('base64:'))
  raise 'DR mismatch' unless dr==File.binread(ROOT+'/'+name+'-requirement.stdout') && dr.include?('designated =>') && !dr.downcase.include?('cdhash')
  display=File.binread(ROOT+'/'+name+'-display.stderr');fields={}
  display.lines.each{|line|k,v=line.strip.split('=',2);next unless %w[Identifier TeamIdentifier Timestamp CDHash].include?(k);raise 'duplicate native field' if fields.key?(k);fields[k]=v}
  raise 'native identity' unless fields['Identifier']==record['identifier'] && fields['TeamIdentifier']=='4CY8NU24K8' && fields['Timestamp'] && !['','none'].include?(fields['Timestamp']) && /\A[a-fA-F0-9]{40}\z/.match?(fields['CDHash'].to_s) && display.include?('flags=0x10000(runtime)')
  {name:name,signed_path:record['output_path'],signed_sha256:record['output_sha256'],unsigned_sha256:record['input_sha256'],cdhash:fields['CDHash'].downcase,timestamp:fields['Timestamp'],identifier:fields['Identifier']}
 end
 pins.each{|row|check_pin(*row)}
 p['native_tools'].each{|t|raise 'native changed' unless Digest::SHA256.file(t['path']).hexdigest==t['sha256']}
 result.merge!({state:'SIGNED_NATIVE_READBACK_PASS',source:p['source'],observations:observations,original_result_sha256:p['original_result_sha256'],package_qualified:false})
rescue Exception=>e
 result.merge!({state:'HELD',error:e.class.name+': '+e.message,automatic_retry:false})
ensure
 result[:completed_at]=Time.now.utc.iso8601;result[:calls]=calls;json_new(ROOT+'/result.json',result) if created
 held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(result)
exit(result[:state]=='SIGNED_NATIVE_READBACK_PASS' ? 0 : 1)
