require 'json'
require 'digest'
root='/Users/rodbot/.local/share/zeo/go-only-migration-20260911'
out=root+'/org-support-plan-execution-20260912-v1'
read=lambda{|p,sha| b=File.binread(p); abort 'digest mismatch '+p unless Digest::SHA256.hexdigest(b)==sha; JSON.parse(b)}
m=read.call(out+'/manifest.json','bab2da104c0287839298513562a508700c90997c52d1af989040ed73bec638a9')
s=read.call(root+'/org-support-plan-envelope-20260912-v1/data/specification.json','f603217c87d2c39d6862ff5de52ac759bfa65390a67907aa08306bb700a1cb3b')
a=read.call(root+'/archive-appendix-export-execution-20260912-v1/received-output-v1/manifest.json','838d7fc6ee2d409a71ef0e9e0bbe25d6d2815ef72ef845efcd191240e7698152')
(s.keys-%w[schema output_ref]).each{|k| abort 'spec field mismatch '+k unless m[k]==s[k]}
abort 'wrong specification pin' unless m['specification_sha256']=='f603217c87d2c39d6862ff5de52ac759bfa65390a67907aa08306bb700a1cb3b'
refs=a['accepted_refs']+a['runtime_refs'].map{|r| {'name'=>r['name'],'oid'=>r['filtered']}}+[a['org_snapshot'],a['information']]
abort 'preserved refs mismatch' unless m['preserved_refs'].sort_by{|x|x['name']}==refs.sort_by{|x|x['name']}
objs=m['output_objects']; old=a['output_objects']; ids=objs.map{|x|x['oid']}
abort 'object count/order/duplicates' unless objs.size==7497 && ids==ids.sort && ids.uniq==ids && old.size==7404
idx=objs.to_h{|x|[x['oid'],x]}; old.each{|x|abort 'old row changed '+x['oid'] unless idx[x['oid']]==x}
abort 'added ref' unless m['added_ref']=={'name'=>s['output_ref'],'oid'=>'be3903be7a3c9319e0210144140f9e82beb82a45'} && idx[m['added_ref']['oid']]['type']=='commit' && refs.none?{|r|r['name']==s['output_ref']}
bin=File.binread(out+'/org-support-archive.inert'); sha=Digest::SHA256.hexdigest(bin)
abort 'tool SHA or ELF architecture' unless sha=='f0aa5ce8ef357f1208a20c9f2b6b44abf1650b499629038a1c4c40d3e79e1756' && m['instrument_sha256']==sha && bin.byteslice(0,6)=="\x7fELF\x02\x01".b && bin.byteslice(18,2).unpack1('v')==183 && File.stat(out+'/org-support-archive.inert').mode&0777==0600
r={'schema'=>'zeo.org-support-plan-preservation-review/v1','status'=>'PASS_CONSISTENCY_AND_RECEIVING_ONLY','manifest_sha256'=>Digest::SHA256.file(out+'/manifest.json').hexdigest,'preserved_objects'=>old.size,'preserved_refs'=>refs.size,'admitted_files'=>m['files'].size,'output_objects'=>objs.size,'new_objects'=>objs.size-old.size,'added_ref'=>m['added_ref'],'binary_sha256'=>sha,'binary_format'=>'ELF64 little-endian AArch64','host_mode'=>'0600','candidate_host_execution'=>false,'independent_reconstruction'=>'pending separate reviewer','actual_export'=>'not executed','remote_effects'=>false}
p=out+'/preservation-review-v1.json'; File.open(p,File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(r)+"\n")}; puts JSON.pretty_generate(r)
