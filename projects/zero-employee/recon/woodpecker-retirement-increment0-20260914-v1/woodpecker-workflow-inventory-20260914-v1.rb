require 'json';require 'open3';require 'digest';require 'time';require 'yaml'
r='/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1';d=r+'/workflow-inventory-v1';Dir.mkdir(d,0700);rows=[]
%w[zero-employee org-zeroemployeeorg].each do |repo|
 path= repo=='zero-employee' ? '/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-woodpecker-20260914' : '/Users/rodbot/code/zeroemployeeorg/org-worktrees/runtime-woodpecker-20260914'
 git=lambda{|*args|o,e,s=Open3.capture3('git','-C',path,*args);raise e unless s.success?;o}
 refs=[['main',git.call('rev-parse','origin/main').strip]]
 JSON.parse(File.read(r+'/provider-inventory-v1/'+repo+'-open-prs.json')).each{|pr|refs<<['pr'+pr['number'].to_s,pr['head']['sha']]}
 refs.each do |label,head|
  entries=git.call('ls-tree','-r',head,'--','.github/workflows').lines
  entries.each do |line|
   mode,type,blob,file=line.split(/\s+/,4);file=file.strip;next unless type=='blob'
   b=git.call('show',head+':'+file);p=d+'/'+repo+'-'+label+'-'+File.basename(file);File.write(p,b,mode:'wx',perm:0600)
   doc=YAML.safe_load(b,[],[],true);jobs=doc.fetch('jobs',{})
   rows<<{observed_at:Time.now.utc.iso8601,observer:'profrod-principal',repository:repo,ref:label,head:head,path:file,git_blob:blob,sha256:Digest::SHA256.hexdigest(b),bytes:b.bytesize,evidence:p,triggers:doc['on']||doc[true],concurrency:doc['concurrency'],jobs:jobs.map{|name,j|{name:name,display_name:j['name'],platform:j['runs-on'],condition:j['if'],needs:j['needs'],matrix:j['strategy'],environment:j['environment'],permissions:j['permissions'],reusable:j['uses'],steps:j['steps'],disposition:'BLOCKED',reason:'Replacement execution and parity not yet qualified'}}}
  end
 end
end
File.write(d+'/manifest.json',JSON.pretty_generate(rows)+"\n",mode:'wx',perm:0600)
puts JSON.generate({workflows:rows.size,jobs:rows.sum{|x|x[:jobs].size},manifest:d+'/manifest.json'})
