# Inert independent review. Reads/hashes private evidence; executes no candidate or child command.
require 'json'
require 'digest'
File.umask(0077)
proposal='/tmp/zeo-runtime-727-unselected-pin-proposal-20260912-v2.json'
raise 'proposal pin' unless Digest::SHA256.file(proposal).hexdigest=='ab3a235035c98c0ef414e6b73b2c1fcfaa28bdc62bf85ebd3952bec4bd7045af'
p=JSON.parse(File.binread(proposal)); checked=[]
def pinned(path,sha,mode,checked)
  File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK) do |f|
    st=f.stat
    raise 'regular owned mode' unless st.file? && st.uid==Process.uid && (st.mode&07777)==mode
    b=f.read; actual=Digest::SHA256.hexdigest(b)
    raise 'digest changed' unless actual==sha && st.size==b.bytesize && f.stat.size==st.size
    checked << {path:path,sha256:actual,bytes:b.bytesize,mode:format('%04o',mode)}
    b
  end
end
r=p['bootstrap']['receiving']
index=JSON.parse(pinned(r['index'],r['index_sha256'],0600,checked))
raise 'inventory/schema' unless index['schema']=='zeo.darwin-runtime-receiving/v1' && index['members'].map{|m|m['path']}==r['expected_members']
index['members'].each do |m|
  mode=Integer(r['current_member_modes'].fetch(m['path']),8)
  b=pinned(r['root']+'/'+m['path'],m['sha256'],mode,checked)
  raise 'length' unless b.bytesize==m['size']
end
raise 'bootstrap not0600' unless r['current_member_modes']['zeo-bootstrap']=='0600'
raise 'source alias' unless File.symlink?(r['root']+'/sow-lint') && File.readlink(r['root']+'/sow-lint')=='zeo'
checks=[[p['signing_result'],p['signing_result_sha256']], [p['signing_record'],p['signing_record_sha256']],
 [p['notarization']['result'],p['notarization']['result_sha256']], [p['notarization']['log'],p['notarization']['log_sha256']],
 [p['preserved_installer_attempt']['path'],p['preserved_installer_attempt']['sha256']],
 [r['receipt'],r['receipt_sha256']], [r['log'],r['log_sha256']],
 [p['full_gate']['receipt'],p['full_gate']['receipt_sha256']], [p['full_gate']['log'],p['full_gate']['log_sha256']],
 [p['selectors']['path'],p['selectors']['sha256']]]
checks.each{|path,sha|pinned(path,sha,0600,checked)}
pinned(p['signed_artifact'],p['signed_sha256'],0700,checked)
p['native_tools'].each{|t|raise 'native tool' unless Digest::SHA256.file(t['path']).hexdigest==t['sha256']}
selectors=JSON.parse(File.binread(p['selectors']['path']))
selectors.each do |s|
  st=File.lstat(s['path'])
  current={'path'=>s['path'],'type'=>st.ftype,'uid'=>st.uid,'gid'=>st.gid,'mode'=>st.mode&07777,'dev'=>st.dev,'ino'=>st.ino,'size'=>st.size,'mtime_ns'=>(st.mtime.to_r*1000000000).to_i,'ctime_ns'=>(st.ctime.to_r*1000000000).to_i}
  current['target']=File.readlink(s['path']) if st.symlink?
  current['sha256']=Digest::SHA256.file(s['path']).hexdigest if st.file?
  raise 'selector drift' unless current==s
end
[p['pin_root'],p['evidence_root']].each do |path|
  raise 'target exists' if File.exist?(path)||File.symlink?(path)
  parent=File.dirname(path)
  loop do
    st=File.lstat(parent)
    raise 'unsafe ancestor' unless st.directory? && !st.symlink? && [0,Process.uid].include?(st.uid) && (st.mode&0022)==0
    break if parent=='/'
    parent=File.dirname(parent)
  end
end
raise 'pending observation unexpectedly changed' unless p['standalone_notarization_observation']['result_sha256'].nil?
result={state:'PASS_PRESENT_BINDINGS_ONLY_OBSERVATION_UNBOUND',proposal_sha256:Digest::SHA256.file(proposal).hexdigest,source:p['source'],checked:checked,selectors_equal:true,root_parents_exist:true,targets_absent:true,candidate_executed:false,installation_performed:false}
File.open('/tmp/zeo-runtime-727-unselected-pin-independent-bindings-result-20260912-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(result)+"\n")}
puts JSON.generate({state:result[:state],bodies:checked.length,selectors:selectors.length})
