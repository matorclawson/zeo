# PROVES: Final private input adds only independently pinned data and qualified module files to the exact Go tree.
# PAID-FAILURE: Large manifests cannot be inlined into the bounded CI command envelope.
# proven-at: Git-object data preparation only; exporter execution is separately isolated.
require 'json'
require 'digest'
require 'open3'
File.umask(0077)
ROOT=File.dirname(File.realpath(__FILE__))
V1=ROOT.sub(/-v2\z/,'-v1')
ORG='/Users/rodbot/code/zeroemployeeorg/org'
RUNTIME='/Users/rodbot/code/zeroemployeeorg/zero-employee'
MOD='tools/stream-instruments/archive-appendix-20260912-v1'
MODULE_COMMIT='6a3af43799683de91c7cf46b47c6c65dc8ed16fb'
SPEC_COMMIT='7f238ebbdbc993efb27a22e5dad2e1cdb2f1f1c5'
SPEC_SHA='7205af4e5b6820f8767aa3f4e663e01f365ff68be8136b547bfafb337c7c1c48'
REVIEW_COMMIT='f4bebebc9eafe97dad3769fa1f9ff813d0af0b0f'
REVIEW_SHA='cec25b9699b1f122ef0462b81c438606b392f49ed5db7e1e4b840e63d58fe387'
PREFIX='.archive-appendix-input-v1'
GIT_ENV={'HOME'=>'/nonexistent-appendix-data-preparation','GIT_CONFIG_GLOBAL'=>'/dev/null','GIT_CONFIG_NOSYSTEM'=>'1','GIT_TERMINAL_PROMPT'=>'0','GIT_AUTHOR_NAME'=>'ZEO Inert Appendix Input','GIT_AUTHOR_EMAIL'=>'archive-input@example.invalid','GIT_COMMITTER_NAME'=>'ZEO Inert Appendix Input','GIT_COMMITTER_EMAIL'=>'archive-input@example.invalid','GIT_AUTHOR_DATE'=>'2026-09-12T00:00:00+0000','GIT_COMMITTER_DATE'=>'2026-09-12T00:00:00+0000'}
def git(repo,*args,input: ''.b)
  out,_err,status=Open3.capture3(GIT_ENV,'/usr/bin/git','--no-replace-objects','-C',repo,*args,stdin_data:input,binmode:true)
  raise "Git data operation failed: #{args.first}" unless status.success?
  out
end
def save(name,bytes)
  File.open(File.join(ROOT,name),File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(bytes);f.flush;f.fsync}
end
def document(name,value)
  save(name,JSON.pretty_generate(value)+"\n")
end
def inventory(repo)
  rows=git(repo,'cat-file','--batch-all-objects','--batch-check=%(objectname) %(objecttype) %(objectsize)').lines.map{|l|oid,type,size=l.split;{'git_oid'=>oid,'type'=>type,'bytes'=>Integer(size)}}.sort_by{|r|r.fetch('git_oid')}
  out=[]
  Open3.popen3(GIT_ENV,'/usr/bin/git','--no-replace-objects','-C',repo,'cat-file','--batch') do |input,output,error,wait|
    input.binmode;output.binmode;error_reader=Thread.new{error.read}
    rows.each do |r|
      input.write(r.fetch('git_oid')+"\n");input.flush
      oid,type,size=output.gets.split;size=Integer(size)
      raise 'batch metadata mismatch' unless oid==r['git_oid']&&type==r['type']&&size==r['bytes']
      b=output.read(size)
      raise 'truncated object' unless b&&b.bytesize==size&&output.read(1)=="\n"
      raise 'object content identity mismatch' unless Digest::SHA1.hexdigest("#{type} #{size}\0".b+b)==oid
      out << r.merge('sha256'=>Digest::SHA256.hexdigest(b))
    end
    input.close;raise 'batch failure' unless wait.value.success?;error_reader.value
  end
  out
end
def refs(repo)
  git(repo,'for-each-ref','--format=%(refname) %(objectname)')
end
def tree(repo,node,generated)
  entries=node.sort_by{|name,value|name+(value.key?('oid') ? '' : '/')}.map do |name,value|
    value.key?('oid') ? "#{value.fetch('mode')} blob #{value.fetch('oid')}\t#{name}\0" : "040000 tree #{tree(repo,value,generated)}\t#{name}\0"
  end.join
  oid=git(repo,'mktree','-z',input:entries).strip
  generated << {'role'=>'synthetic_data_tree','git_oid'=>oid}
  oid
end

v1_manifest_raw=File.binread(File.join(V1,'manifest-v1.json'))
raise 'v1 manifest changed' unless Digest::SHA256.hexdigest(v1_manifest_raw)=='0726e10ff5df44b9c35213638ac8d3c850a25a1abdd2a3c2628ff975308f8e2e'
v1=JSON.parse(v1_manifest_raw)
staging_raw=File.binread(File.join(ROOT,'staging-manifest-v1.json'))
raise 'staging manifest changed' unless Digest::SHA256.hexdigest(staging_raw)=='8fc752cb7c36e748392178960fcbc104e3aa18882d95f99f97098940bcbe122b'
staging=JSON.parse(staging_raw)
original_ref_snapshots={ORG=>refs(ORG),RUNTIME=>refs(RUNTIME),File.join(V1,'envelope.git')=>refs(File.join(V1,'envelope.git'))}
spec_path=MOD+'/source-specification-admitted-v1.json'
spec=git(ORG,'show',SPEC_COMMIT+':'+spec_path)
raise 'admitted specification mismatch' unless Digest::SHA256.hexdigest(spec)==SPEC_SHA&&spec.bytesize==102764
old=git(ORG,'show',MODULE_COMMIT+':'+MOD+'/source-specification-unadmitted-v1.json')
raise 'old specification mismatch' unless Digest::SHA256.hexdigest(old)=='8d13f8aaa5d366c55cd66df76b10006e5d43df17cc78843182a9a183082e4698'
needle='"disclosure_sha256": ""'
raise 'specification changed beyond admitted disclosure pin' unless old.scan(needle).length==1&&old.sub(needle,'"disclosure_sha256": "'+REVIEW_SHA+'"')==spec
review_path='docs/migration/go-only-archive-appendix-disclosure-review-20260912-v1.md'
review=git(RUNTIME,'show',REVIEW_COMMIT+':'+review_path)
raise 'disclosure review mismatch' unless Digest::SHA256.hexdigest(review)==REVIEW_SHA&&review.bytesize==10718
raise 'review copy differs' unless git(ORG,'show',SPEC_COMMIT+':'+MOD+'/archive-appendix-disclosure-review-20260912-v1.md')==review

repo=File.join(ROOT,'envelope.git');Dir.mkdir(repo,0700);git(repo,'init','--bare','--quiet')
bundle=File.join(V1,'input-envelope-v1.bundle')
raise 'original v1 bundle changed' unless Digest::SHA256.file(bundle).hexdigest=='15be6504faafb4828e7b7337943fbc53d0759095ca71916c340c05e00198370f'
git(repo,'bundle','unbundle',bundle)
git(repo,'update-ref',v1.fetch('input_ref'),v1.fetch('input_commit'))
files=[];hierarchy={}
add=lambda do |relative,bytes,origin|
  components=relative.split('/');raise 'invalid synthetic path' if components.any?{|p|p.empty?||p=='.'||p=='..'}
  leaf=components.pop;node=components.inject(hierarchy){|n,p|n[p]||={}}
  raise 'duplicate synthetic path' if node.key?(leaf)
  oid=git(repo,'hash-object','-w','--stdin',input:bytes).strip
  node[leaf]={'oid'=>oid,'mode'=>'100644'}
  files << {'path'=>PREFIX+'/'+relative,'mode'=>'100644','git_oid'=>oid,'sha256'=>Digest::SHA256.hexdigest(bytes),'bytes'=>bytes.bytesize,'origin'=>origin}
end
staging.fetch('files').each do |r|
  name=r.fetch('path').delete_prefix(PREFIX+'/');b=File.binread(File.join(ROOT,'data-staging',name))
  raise 'staged generic data mismatch' unless b.bytesize==r.fetch('bytes')&&Digest::SHA256.hexdigest(b)==r.fetch('sha256')
  add.call(name,b,{'kind'=>'pinned_generic_data','source_path'=>r.fetch('origin'),'staging_manifest_sha256'=>Digest::SHA256.hexdigest(staging_raw)})
end
add.call('specification.json',spec,{'kind'=>'admitted_specification','repository'=>'org','commit'=>SPEC_COMMIT,'path'=>spec_path})
add.call('disclosure-review.md',review,{'kind'=>'independent_disclosure_review','repository'=>'runtime','commit'=>REVIEW_COMMIT,'path'=>review_path})
module_files=git(ORG,'ls-tree','-r','-z',MODULE_COMMIT,'--',MOD).split("\0").map do |entry|
  header,path=entry.split("\t",2);mode,type,oid=header.split;name=path.delete_prefix(MOD+'/')
  next unless name.end_with?('.go')||name=='go.mod'
  raise 'module source scope mismatch' unless mode=='100644'&&type=='blob'&&!name.include?('/')
  [path,name,oid]
end.compact
raise 'qualified module source count' unless module_files.length==11&&module_files.count{|r|r[1].end_with?('.go')}==10
module_files.each do |path,name,oid|
  b=git(ORG,'cat-file','blob',oid)
  add.call('instrument/'+name,b,{'kind'=>'qualified_go_module','repository'=>'org','commit'=>MODULE_COMMIT,'path'=>path,'original_blob_oid'=>oid})
end
file_inventory={'schema'=>'zeo.archive-appendix-synthetic-files/v1','base_input_commit'=>v1.fetch('input_commit'),'base_code_source'=>v1.fetch('code_source'),'base_code_tree'=>v1.fetch('code_tree'),'scope'=>'Synthetic exporter input only, not a product source qualification','files'=>files.dup}
add.call('input-files.json',JSON.pretty_generate(file_inventory)+"\n",{'kind'=>'self_inventory','coverage'=>'all other synthetic files; outer envelope manifest also binds this file'})
generated=[]
data_tree=tree(repo,hierarchy,generated)
base_entries=git(repo,'ls-tree','-z',v1.fetch('code_tree')).split("\0")
raise 'synthetic input path shadows product entry' if base_entries.any?{|entry|entry.split("\t",2)[1]==PREFIX}
entries=(base_entries+["040000 tree #{data_tree}\t#{PREFIX}"]).sort_by{|entry|header,name=entry.split("\t",2);name+(header.split[1]=='tree' ? '/' : '')}
input_tree=git(repo,'mktree','-z',input:entries.join("\0")+"\0").strip
generated << {'role'=>'synthetic_input_root_tree','git_oid'=>input_tree}
raise 'base Go tree changed' unless git(repo,'mktree','-z',input:base_entries.join("\0")+"\0").strip==v1.fetch('code_tree')
input=git(repo,'commit-tree',input_tree,'-p',v1.fetch('input_commit'),input:"PRIVATE INERT appendix admitted data envelope v2\n\nBase Go tree #{v1.fetch('code_tree')} preserved outside #{PREFIX}\nAdmitted specification SHA256 #{SPEC_SHA}\nDisclosure SHA256 #{REVIEW_SHA}\nQualified module #{MODULE_COMMIT}\nNever publish this synthetic input.\n").strip
generated << {'role'=>'synthetic_input_commit','git_oid'=>input}
ref='refs/heads/inert/archive-appendix-input-v2'
git(repo,'update-ref',ref,input);git(repo,'symbolic-ref','HEAD',ref)
git(repo,'remote','add','origin','https://github.com/rodriveracom/zero-employee.git')
git(repo,'config','remote.origin.pushurl','disabled://archive-appendix-input-never-publish')
all=inventory(repo)
reachable=git(repo,'rev-list','--objects','--all','--no-object-names').lines.map(&:strip).uniq.sort
raise 'unreachable input metadata' unless reachable==all.map{|r|r.fetch('git_oid')}
git(repo,'fsck','--full','--strict')
prior=JSON.parse(File.binread(File.join(V1,'envelope-objects-v1.json')))
by_id=all.to_h{|o|[o.fetch('git_oid'),o]}
raise 'v1 object changed' unless prior.all?{|o|by_id[o.fetch('git_oid')]==o}
prior_ids=prior.to_h{|o|[o.fetch('git_oid'),true]}
added=all.reject{|o|prior_ids[o.fetch('git_oid')]}
document('envelope-objects-v2.json',all)
document('added-objects-v2.json',added)
document('generated-metadata-objects-v2.json',generated.map{|r|r.merge(by_id.fetch(r.fetch('git_oid')))})
document('synthetic-files-v2.json',files)
worktree=File.join(ROOT,'worktree');git(repo,'worktree','add',worktree,ref.delete_prefix('refs/heads/'))
Dir.glob(File.join(worktree,'**','*'),File::FNM_DOTMATCH).each do |path|
  next if ['.','..'].include?(File.basename(path));s=File.lstat(path);raise 'indirect input worktree path' if s.symlink?
  File.chmod(s.directory? ? 0700 : ((s.mode&0111)!=0 ? 0700 : 0600),path)
end
File.chmod(0700,worktree)
raise 'input worktree not clean' unless git(worktree,'status','--porcelain','--untracked-files=all').empty?
out_bundle=File.join(ROOT,'input-envelope-v2.bundle');git(repo,'bundle','create',out_bundle,ref);git(repo,'bundle','verify',out_bundle)
original_ref_snapshots.each{|source,before|raise 'source refs changed during preparation' unless refs(source)==before}
raise 'v1 bundle was changed' unless Digest::SHA256.file(bundle).hexdigest=='15be6504faafb4828e7b7337943fbc53d0759095ca71916c340c05e00198370f'
manifest={'schema'=>'zeo.archive-appendix-inert-envelope/v2','status'=>'PREPARED_ADMITTED_DATA_ONLY_EXPORTER_NOT_EXECUTED_NEVER_PUBLISH','base_input_commit'=>v1.fetch('input_commit'),'input_commit'=>input,'input_ref'=>ref,'input_tree'=>input_tree,'base_code_source'=>v1.fetch('code_source'),'base_code_tree'=>v1.fetch('code_tree'),'base_go_entries_unchanged'=>true,'synthetic_prefix'=>PREFIX,'synthetic_files'=>files,'qualified_module_commit'=>MODULE_COMMIT,'admitted_specification_sha256'=>SPEC_SHA,'disclosure_review_sha256'=>REVIEW_SHA,'org_provenance_sha256'=>'60436a9f87a7e0a72404edd09e45f209fdd6bca2345aa38c00177261eca33810','v1_object_count'=>prior.length,'input_object_count'=>all.length,'added_object_count'=>added.length,'source_refs_unchanged'=>true,'worktree'=>worktree,'bundle'=>{'path'=>out_bundle,'sha256'=>Digest::SHA256.file(out_bundle).hexdigest,'bytes'=>File.size(out_bundle)},'sidecar_files'=>%w[staging-manifest-v1.json envelope-objects-v2.json added-objects-v2.json generated-metadata-objects-v2.json synthetic-files-v2.json finalize-v2.rb].to_h{|name|b=File.binread(File.join(ROOT,name));[name,{'sha256'=>Digest::SHA256.hexdigest(b),'bytes'=>b.bytesize}]}}
document('manifest-v2.json',manifest)
Dir.glob(File.join(repo,'**','*'),File::FNM_DOTMATCH).each{|path|next if ['.','..'].include?(File.basename(path));s=File.lstat(path);raise 'indirect bare data entry' if s.symlink?;File.chmod(s.directory? ? 0700 : 0600,path)}
Dir.children(ROOT).each{|name|path=File.join(ROOT,name);File.chmod(0600,path) if File.file?(path)}
puts JSON.generate({'status'=>manifest['status'],'input_commit'=>input,'input_tree'=>input_tree,'synthetic_files'=>files.length,'objects'=>all.length,'added_objects'=>added.length,'bundle_sha256'=>manifest.fetch('bundle').fetch('sha256'),'manifest_sha256'=>Digest::SHA256.file(File.join(ROOT,'manifest-v2.json')).hexdigest})
