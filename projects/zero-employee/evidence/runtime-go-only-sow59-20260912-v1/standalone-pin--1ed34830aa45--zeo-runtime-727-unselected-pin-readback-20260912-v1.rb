# Data-only readback after the separately admitted product apply; no subprocesses.
require 'json'
require 'digest'
require 'time'
File.umask(0077)
base='/Users/rodbot/.local/share/zeo/go-only-migration-20260911'
root=base+'/runtime-727-pin-install-20260912-v1'
proposal='/tmp/zeo-runtime-727-unselected-pin-proposal-20260912-v3.json'
raise 'proposal drift' unless Digest::SHA256.file(proposal).hexdigest=='2dd4bf379e53e9123845cdbb7534714d88dc52817c24ea8ad51ed85fb1f09719'
p=JSON.parse(File.binread(proposal));r=JSON.parse(File.binread(root+'/result.json'))
raise 'incomplete actual result' unless r['state']=='PINNED_UNSELECTED_REVIEW_REQUIRED'&&r['source']==p['source']&&r['signed_sha256']==p['signed_sha256']&&r['installed']==true&&r['selected']==false&&r['runtime_executed']==false&&r.fetch('calls').length==1
c=r['calls'][0];raise 'actual process failed' unless c['exit_code']==0&&c['signal'].nil?&&c['error'].nil?&&c['logs_truncated']==false
%w[stdout stderr].each do |stream|
 bytes=File.binread(p.fetch(stream));raise 'native stream drift' unless bytes.bytesize==c.fetch(stream+'_bytes')&&Digest::SHA256.hexdigest(bytes)==c.fetch(stream+'_sha256')
 puts "NATIVE #{stream} #{bytes.bytesize} #{Digest::SHA256.hexdigest(bytes)}";puts bytes
end
receipt=r.fetch('receipt');pin=p['pin_root']+'/pins/'+p['signed_sha256']
{p['pin_root']=>['pins'],p['pin_root']+'/pins'=>[p['signed_sha256']],pin=>['bin','manifest.json'],pin+'/bin'=>['zeo','sow-lint']}.each do |path,expected|
 st=File.lstat(path);raise 'tree changed' unless st.directory?&&!st.symlink?&&st.uid==Process.uid&&(st.mode&07777)==0700&&Dir.children(path).sort==expected.sort
end
raise 'binary bytes or mode' unless Digest::SHA256.file(receipt['binary']).hexdigest==p['signed_sha256']&&(File.lstat(receipt['binary']).mode&07777)==0700
raise 'manifest bytes' unless JSON.parse(File.binread(receipt['manifest']))==receipt&&(File.lstat(receipt['manifest']).mode&07777)==0600
alias_path=receipt.fetch('sow_lint_alias');raise 'alias changed' unless File.symlink?(alias_path)&&File.readlink(alias_path)=='zeo'&&File.lstat(alias_path).uid==Process.uid
raise 'active or lock present' if ['current','.bootstrap.lock'].any?{|x|File.exist?(p['pin_root']+'/'+x)||File.symlink?(p['pin_root']+'/'+x)}
selectors=JSON.parse(File.binread(p['selectors']['path']))
selectors.each do |v|
 st=File.lstat(v['path']);n={'path'=>v['path'],'type'=>st.ftype,'uid'=>st.uid,'gid'=>st.gid,'mode'=>st.mode&07777,'dev'=>st.dev,'ino'=>st.ino,'size'=>st.size,'mtime_ns'=>(st.mtime.to_r*1000000000).to_i,'ctime_ns'=>(st.ctime.to_r*1000000000).to_i};n['target']=File.readlink(v['path']) if st.symlink?;n['sha256']=Digest::SHA256.file(v['path']).hexdigest if st.file?;raise 'selector changed' unless n==v
end
files=Dir[root+'/*'].select{|x|File.file?(x)}+Dir['/tmp/zeo-runtime-727-unselected-pin-execution-20260912-v1.*']+[receipt['binary'],receipt['manifest'],proposal,p['selectors']['path']]
items=files.sort.map do |path|
 st=File.lstat(path);raise 'unsafe evidence file' unless st.file?&&!st.symlink?&&st.uid==Process.uid
 {path:path,bytes:st.size,mode:('%04o'%(st.mode&07777)),sha256:Digest::SHA256.file(path).hexdigest}
end
index={schema:'zeo.unselected-product-pin-readback/v1',created_at:Time.now.utc.iso8601,source:p['source'],result_sha256:Digest::SHA256.file(root+'/result.json').hexdigest,files:items,alias:{path:alias_path,target:'zeo'},selectors_unchanged:true,current_absent:true,lock_absent:true,runtime_executed:false,selected:false,companions_installed:false,bootstrap_source:p['bootstrap']['source'],bootstrap_sha256:p['bootstrap']['sha256'],bootstrap_mode:('%04o'%(File.lstat(p['bootstrap']['path']).mode&07777))}
raise 'bootstrap changed' unless Digest::SHA256.file(p['bootstrap']['path']).hexdigest==p['bootstrap']['sha256']&&index[:bootstrap_mode]=='0500'
path='/tmp/zeo-runtime-727-unselected-pin-readback-index-20260912-v1.json'
File.open(path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600){|f|f.write(JSON.pretty_generate(index)+"\n");f.flush;f.fsync}
puts File.binread(root+'/result.json');puts "INDEX #{path} #{File.size(path)} #{Digest::SHA256.file(path).hexdigest}"
