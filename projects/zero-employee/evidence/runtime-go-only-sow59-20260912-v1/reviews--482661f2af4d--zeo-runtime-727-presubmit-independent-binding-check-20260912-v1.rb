# Inert review: reads exact packet, source and artifact bytes; executes only trusted Git reads.
require 'json'
require 'digest'
require 'open3'
File.umask(0077)
def read_checked(path, hash=nil)
  File.open(path, File::RDONLY|File::NOFOLLOW|File::NONBLOCK) do |f|
    st=f.stat
    raise 'not private regular data' unless st.file? && st.uid==Process.uid && (st.mode&0777)==0600
    bytes=f.read
    raise 'hash mismatch' if hash && Digest::SHA256.hexdigest(bytes)!=hash
    raise 'size changed' unless bytes.bytesize==st.size && f.stat.size==st.size
    bytes
  end
end
packet_path='/tmp/zeo-runtime-727-package-presubmit-admission-20260912-v1.json'
p=JSON.parse(read_checked(packet_path,'bfd386a95783cfd9813e008cb1279cab75ee552ae25b6a19375a16a76534501e'))
root=p.fetch('root'); receiving=p.fetch('receiving')
raise 'attempt already exists' if File.exist?(root)||File.symlink?(root)
index=JSON.parse(read_checked(receiving+'/received-member-index-v1.json',p.fetch('receiving_index_sha256')))
result=JSON.parse(read_checked(receiving+'/result-v1.json',p.fetch('receiving_result_sha256')))
raise 'source/result mismatch' unless result['state']=='RECEIVED_DATA_ONLY' && result['source']==p['source'] && index['source']==p['source']
raise 'member inventory differs' unless p['receiving_members']==index['members'] && index['members'].size==23
members=index['members'].map do |m|
  raise 'member path' unless m['path'].split('/').all?{|s| !['','.','..'].include?(s)} && !m['path'].start_with?('/')
  bytes=read_checked(receiving+'/received-input-v1/'+m['path'],m['sha256'])
  raise 'member size' unless bytes.bytesize==m['size']
  m
end
alias_path=receiving+'/received-input-v1/sow-lint'
raise 'alias mismatch' unless File.symlink?(alias_path) && File.readlink(alias_path)=='zeo'
manifest=JSON.parse(read_checked(p['manifest'],p['manifest_sha256']))
raise 'manifest identity' unless manifest['source_commit']==p['source'] && manifest['version']==p['version'] && manifest['goos']=='darwin' && manifest['goarch']=='arm64'
names=%w[zeo zeo-bootstrap zeo-cutover zeo-repo-check zeo-app-support zeo-native-runner zeo-release-support zeo-archive-audit zeo-org-governance]
raise 'command set/order' unless p['commands']==names && manifest['companions'].map{|r|r['name']}.sort==(names-['zeo']).sort
rows=[manifest.merge('name'=>'zeo')]+manifest['companions']
rows.each do |r|
  raise 'source/platform mismatch' unless r['source_commit']==p['source'] && r['goos']=='darwin' && r['goarch']=='arm64'
  raise 'binary binding mismatch' unless members.find{|m|m['path']==r['name']}['sha256']==r['binary_sha256']
  meta=read_checked(receiving+'/received-input-v1/'+r['build_metadata'],r['build_metadata_sha256'])
  raise 'metadata identity' unless meta.include?('vcs.revision='+p['source']) && meta.include?('vcs.modified=false') && meta.include?('GOOS=darwin') && meta.include?('GOARCH=arm64')
end
checks=names.flat_map do |name|
  {'verify'=>%w[--verify --strict --verbose=2],'display'=>%w[-dvvv],'requirement'=>%w[-d -r -]}.map do |kind, flags|
    {'name'=>name,'kind'=>kind,'argv'=>['/usr/bin/codesign']+flags+[root+'/package/'+name+'-signed'],
     'stdout'=>root+'/native/'+name+'-'+kind+'.stdout','stderr'=>root+'/native/'+name+'-'+kind+'.stderr'}
  end
end
raise 'readback admission mismatch' unless p['post_native_checks']==checks
p['native_tools'].each{|t|raise 'native tool pin' unless File.realpath(t['path'])==t['realpath'] && File.size(t['path'])==t['bytes'] && Digest::SHA256.file(t['path']).hexdigest==t['sha256']}
source_pins=JSON.parse(read_checked(p['source_pins']['path'],p['source_pins']['sha256']))
repo='/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-stable-publication-20260912'
source_pins.each do |path, pin|
  bytes,status=Open3.capture2('/usr/bin/git','--no-replace-objects','-C',repo,'show',p['source']+':'+path)
  raise 'source read/hash' unless status.success? && bytes.bytesize==pin['bytes'] && Digest::SHA256.hexdigest(bytes)==pin['sha256']
  blob,status=Open3.capture2('/usr/bin/git','--no-replace-objects','-C',repo,'rev-parse',p['source']+':'+path)
  raise 'source blob' unless status.success? && blob.strip==pin['git_blob']
end
p['scripts'].each{|s|read_checked(s['input'],s['sha256'])}
outer=JSON.parse(read_checked('/tmp/zeo-runtime-727-package-presubmit-outer-20260912-v1.json','40ba0551964ab2ca5a8476b7382c58d5bf53d15533305358292fd5ea749860c4'))
runner=read_checked(outer['runner'],outer['runner_sha256'])
raise 'outer interpreter' unless outer['argv']==['/usr/bin/ruby',outer['runner']] && Digest::SHA256.file('/usr/bin/ruby').hexdigest==outer['interpreter_sha256']
raise 'outer packet' unless outer['packet']==packet_path && outer['packet_sha256']=='bfd386a95783cfd9813e008cb1279cab75ee552ae25b6a19375a16a76534501e'
raise 'runner pin' unless runner.include?("ADMISSION_PATH='#{packet_path}'") && runner.include?("ADMISSION_SHA='#{outer['packet_sha256']}'")
raise 'existing capture' if [outer['stdout'],outer['stderr']].any?{|path|File.exist?(path)||File.symlink?(path)}
out={state:'PASS_INERT_BINDINGS',source:p['source'],members:members,source_pins:source_pins,readbacks:checks.size,native_tool_pins:p['native_tools'].size,root_absent:true,runner_sha256:outer['runner_sha256'],packet_sha256:outer['packet_sha256'],candidate_executed:false}
File.open('/tmp/zeo-runtime-727-presubmit-independent-binding-result-20260912-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(out)+"\n")}
puts JSON.generate({state:out[:state],members:members.size,readbacks:checks.size,source:p['source']})
