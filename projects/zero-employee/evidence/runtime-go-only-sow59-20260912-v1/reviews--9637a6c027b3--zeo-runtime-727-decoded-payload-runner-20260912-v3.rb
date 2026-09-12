require 'json'
require 'digest'
require 'time'
require 'rexml/document'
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
 def []=(key,value);raise 'duplicate JSON key' if key?(key);super;end
end
def parse_json(s);JSON.parse(s,object_class:UniqueJSON,max_nesting:64);end
def same(path,f,st,sha)
 now=File.lstat(path)
 raise 'pinned namespace changed' unless now.file? && !now.symlink? && [now.dev,now.ino]==[st.dev,st.ino] && stamp(st)==stamp(f.stat)
 raise 'pinned bytes changed' unless digest_io(f)==sha && stamp(st)==stamp(f.stat)
end
def parse_octal(value)
 raise 'invalid octal' unless value.is_a?(String) && /\A[0-7]+\z/.match?(value)
 value.to_i(8)
end
root='/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-package-decoded-payload-20260912-v1'
packet='/tmp/zeo-runtime-727-decoded-payload-proposal-20260912-v1.json'
packet_sha='65fd4f1de8ff63eed0d6d1fa4d8065e1ae9d63032fae694689645e24a00cc98b'
held=[];pins=[];created=false;calls=[]
result={state:'PREPARING',candidate_executed:false,installed:false,notarization_submitted:false,decoded_payload_verified:false}
Signal.trap('INT'){raise Interrupt,'interrupted'}
Signal.trap('TERM'){raise Interrupt,'terminated'}
begin
 raise 'existing decode evidence' if File.exist?(root)||File.symlink?(root)
 private_ancestry(File.dirname(root))
 f,st=pinned_file(packet,packet_sha);held<<f;pins<<[packet,f,st,packet_sha];p=parse_json(f.read)
 raise 'wrong source/root' unless p['root']==root && p['source']=='727ac7cb32e70bfea4220a7c90a38fa6f324ae2c'
 package=p.fetch('package');rows=p.fetch('signed_commands');expect=p.fetch('expected')
 names=%w[zeo zeo-app-support zeo-archive-audit zeo-bootstrap zeo-cutover zeo-native-runner zeo-org-governance zeo-release-support zeo-repo-check]
 raise 'wrong exact9 scope' unless rows.map{|row|row['name']}.sort==names
 bindings=[package,p.fetch('presubmit_result'),p.fetch('manifest')]+rows+rows.map{|row|{'path'=>row['record'],'sha256'=>row['record_sha256']}}
 bindings.each{|row|raise 'unbound input' unless row['path'].is_a?(String) && row['path'].start_with?('/') && row['sha256'].is_a?(String) && /\A[0-9a-f]{64}\z/.match?(row['sha256'])}
 raise 'package size/mode unbound' unless package['bytes'].is_a?(Integer) && (1..268435456).cover?(package['bytes']) && [0600,0644].include?(package['mode'])
 rows.each do |row|
  raise 'signed size/mode unbound' unless row['bytes'].is_a?(Integer) && (1..40000000).cover?(row['bytes']) && row['mode']==0700
  raise 'signed CDHash unbound' unless row['cdhash'].is_a?(String) && /\A[0-9a-f]{40}\z/.match?(row['cdhash'])
 end
 bindings.each do |row|
  private_ancestry(File.dirname(row['path']))
  mode=row['mode']||0600
  f,st=pinned_file(row['path'],row['sha256'],mode);held<<f;pins<<[row['path'],f,st,row['sha256']]
  raise 'size mismatch' if row['bytes'] && row['bytes']!=st.size
 end
 manifest_pin=pins.find{|pin|pin[0]==p['manifest']['path']};manifest_pin[1].rewind;manifest=parse_json(manifest_pin[1].read)
 raise 'manifest source/arch/version mismatch' unless manifest['schema_version']==1 && manifest['source_commit']==p['source'] && manifest['goos']=='darwin' && manifest['goarch']=='arm64' && manifest['version']==expect['package_version']
 companions=manifest.fetch('companions')
 raise 'manifest command scope mismatch' unless companions.map{|c|c['name']}.sort==(names-['zeo']).sort && manifest['aliases']==[{'name'=>'sow-lint','target'=>'zeo'}]
 unsigned={'zeo'=>manifest['binary_sha256']}
 companions.each{|c|raise 'companion source/arch mismatch' unless c['source_commit']==p['source'] && c['goos']=='darwin' && c['goarch']=='arm64';unsigned[c['name']]=c['binary_sha256']}
 presubmit_pin=pins.find{|pin|pin[0]==p['presubmit_result']['path']};presubmit_pin[1].rewind;presubmit=parse_json(presubmit_pin[1].read)
 raise 'presubmit not complete or wrong package/source' unless presubmit['state']=='SIGNED_PRESUBMIT_PACKAGE' && presubmit['source']==p['source'] && presubmit['package']==package['path'] && presubmit['package_sha256']==package['sha256'] && presubmit['package_bytes']==package['bytes'] && presubmit['decoded_payload_verified']==false && presubmit['notarized']==false && presubmit['installed']==false
 raise 'presubmit native calls incomplete' unless presubmit.fetch('calls').length==28 && presubmit['calls'].all?{|c|c['exit_code']==0 && c['signal'].nil? && c['error'].nil? && c['logs_truncated']==false}
 observations=presubmit.fetch('signed')
 raise 'presubmit signed scope' unless observations.is_a?(Array) && observations.map{|o|o['name']}.sort==names
 rows.each do |row|
  observation=observations.find{|o|o['name']==row['name']}
  raise 'presubmit signed identity mismatch' unless observation['unsigned_sha256']==unsigned.fetch(row['name']) && observation['signed_sha256']==row['sha256'] && observation['signing_record_sha256']==row['record_sha256'] && observation['cdhash']==row['cdhash'] && observation['identifier']=='com.zeroemployeeorg.zero-employee.'+row['name'] && observation['signed_path']==row['path'] && observation['timestamp'].is_a?(String) && !['','none'].include?(observation['timestamp'])
  record_pin=pins.find{|pin|pin[0]==row['record']};record_pin[1].rewind;record=parse_json(record_pin[1].read)
  raise 'record source/output mismatch' unless record['binary_source_commit']==p['source'] && record['input_sha256']==unsigned.fetch(row['name']) && record['output_sha256']==row['sha256'] && record['team_identifier']=='4CY8NU24K8' && record['identifier']=='com.zeroemployeeorg.zero-employee.'+row['name']
 end
 p['tools'].each do |tool|
  path=tool['path'];private_ancestry(File.dirname(path))
  f=File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK);held<<f;st=f.stat
  raise 'unsafe native tool' unless st.file? && st.uid==0 && (st.mode&07777)==0755 && digest_io(f)==tool['sha256']
  pins<<[path,f,st,tool['sha256']]
 end
 commands=[['/usr/sbin/pkgutil','--expand-full',package['path'],root+'/expanded'],['/usr/bin/lsbom','-p','fmugs',root+'/expanded/Bom'],['/usr/bin/lsbom',root+'/expanded/Bom']]
 Dir.mkdir(root,0700);created=true
 json_new(root+'/bound-packet.json',p)
 json_new(root+'/intent.json',{source:p['source'],package_sha256:package['sha256'],commands:commands})
 deadline=monotonic+180
 commands.each_with_index do |argv,i|
  pins.each{|pin|same(*pin)}
  c=run_exact(argv,p['environment'],root,root+"/native-#{i+1}.stdout",root+"/native-#{i+1}.stderr",deadline,2097152)
  calls<<c;json_new(root+"/native-#{i+1}-call.json",c)
  raise 'native decode failed/uncertain' unless c[:exit_code]==0 && c[:signal].nil? && c[:error].nil? && !c[:logs_truncated]
  pins.each{|pin|same(*pin)}
  if i==0
   outer=File.lstat(root+'/expanded')
   raise 'expanded root unsafe' unless outer.directory? && !outer.symlink? && outer.uid==Process.uid
   raise 'unexpected outer inventory' unless Dir.children(root+'/expanded').sort==%w[Bom PackageInfo Payload]
   %w[Bom PackageInfo].each{|n|st=File.lstat(root+'/expanded/'+n);raise 'unsafe decoded metadata' unless st.file? && !st.symlink? && st.nlink==1 && st.uid==Process.uid && st.size<=2097152}
   st=File.lstat(root+'/expanded/Payload');raise 'payload not a directory' unless st.directory? && !st.symlink? && st.uid==Process.uid
  end
 end
 xml=File.binread(root+'/expanded/PackageInfo')
 raise 'XML declarations/entities forbidden' if xml.include?('<!DOCTYPE')||xml.include?('<!ENTITY')
 doc=REXML::Document.new(xml);node=doc.root
 raise 'package metadata identity mismatch' unless node && node.name=='pkg-info' && node.attributes['identifier']==expect['package_identifier'] && node.attributes['version']==expect['package_version'] && node.attributes['install-location']=='/'
 raise 'package scripts not admitted' unless REXML::XPath.match(doc,'//scripts').empty?
 payload=root+'/expanded/Payload';actual={};count=0;total=0
 walk=nil
 walk=lambda do |path,relative|
  count+=1;raise 'too many decoded paths' if count>14
  st=File.lstat(path)
  raise 'unexpected extraction owner' unless st.uid==Process.uid
  entry={path:relative,mode:st.mode&07777,type:st.ftype}
  if st.directory?
   raise 'unexpected directory/mode' unless expect['directories'].include?(relative) && (st.mode&07777)==0755
   Dir.children(path).sort.each{|child|walk.call(path+'/'+child,relative=='.' ? child : relative+'/'+child)}
  elsif st.file?
   name=File.basename(relative);row=rows.find{|r|r['name']==name}
   raise 'unexpected file/mode/hardlink' unless row && relative=='usr/local/bin/'+name && (st.mode&07777)==0755 && st.nlink==1 && st.size==row['bytes'] && st.size<=40000000
   total+=st.size;raise 'payload total too large' if total>268435456
   f=File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK);held<<f
   raise 'decoded file identity/digest' unless [f.stat.dev,f.stat.ino]==[st.dev,st.ino] && digest_io(f)==row['sha256']
   same(path,f,st,row['sha256']);pins<<[path,f,st,row['sha256']];entry[:sha256]=row['sha256'];entry[:bytes]=st.size
  elsif st.symlink?
   raise 'unexpected alias' unless relative=='usr/local/bin/sow-lint' && File.readlink(path)=='zeo'
   entry[:target]='zeo';entry[:bytes]=3
  else
   raise 'decoded special file forbidden'
  end
  actual[relative]=entry
 end
 walk.call(payload,'.')
 expected_paths=(expect['directories']+expect['files']+[expect['alias']['path']]).sort
 raise 'decoded path inventory' unless actual.keys.sort==expected_paths && count==14
 bom={}
 File.binread(root+'/native-2.stdout').lines.each do |line|
  parts=line.chomp.split("\t",-1);raise 'BOM field shape' unless parts.length==5
  path,mode,uid,gid,size=parts
  relative=path=='.' ? '.' : path.sub(/\A\.\//,'')
  raise 'BOM duplicate/extra/path' unless expected_paths.include?(relative) && !bom.key?(relative) && (path=='.'||path=='./'+relative)
  m=parse_octal(mode);raise 'BOM ownership' unless uid=='0' && gid=='0'
  entry=actual.fetch(relative)
  expected_type={'directory'=>0040000,'file'=>0100000,'link'=>0120000}.fetch(entry[:type])
  raise 'BOM type/mode' unless (m&0170000)==expected_type && (m&07777)==entry[:mode]
  if entry[:type]=='file'||entry[:type]=='link'
   raise 'BOM file/link size' unless /\A[0-9]+\z/.match?(size) && size.to_i==entry[:bytes]
  end
  bom[relative]={mode:mode,uid:0,gid:0,size:size}
 end
 raise 'BOM full inventory' unless bom.keys.sort==expected_paths
 links=File.binread(root+'/native-3.stdout').lines.select{|line|line.start_with?("./usr/local/bin/sow-lint\t")}
 raise 'BOM alias target missing/multiple' unless links.length==1 && links[0].chomp.split("\t",-1).last=='zeo'
 pins.each{|pin|same(*pin)}
 json_new(root+'/decoded-inventory.json',{source:p['source'],package_sha256:package['sha256'],entries:actual.values.sort_by{|e|e[:path]},bom:bom})
 result.merge!({state:'DECODED_PAYLOAD_AND_BOM_VERIFIED_REVIEW_REQUIRED',source:p['source'],package_sha256:package['sha256'],decoded_payload_verified:true,entries:count,payload_bytes:total,bom_sha256:Digest::SHA256.file(root+'/expanded/Bom').hexdigest,package_info_sha256:Digest::SHA256.hexdigest(xml)})
rescue Exception=>e
 result.merge!({state:'HELD',error:e.class.name+': '+e.message})
ensure
 result[:calls]=calls;result[:completed_at]=Time.now.utc.iso8601
 json_new(root+'/result.json',result) if created
 held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(result)
exit(result[:state]=='DECODED_PAYLOAD_AND_BOM_VERIFIED_REVIEW_REQUIRED' ? 0 : 1)
