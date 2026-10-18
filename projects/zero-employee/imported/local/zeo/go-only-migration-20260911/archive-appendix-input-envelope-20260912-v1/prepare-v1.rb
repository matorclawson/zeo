# PROVES: Inert Git input closure preserves pinned object identities without changing source refs.
# PAID-FAILURE: Path-scoped org evidence must not silently expand into full org history.
# proven-at: Data preparation only; candidate qualification is a separate isolated act.
require 'json'
require 'digest'
require 'open3'
require 'fileutils'

File.umask(0077)
ROOT = File.dirname(File.realpath(__FILE__))
RUNTIME = '/Users/rodbot/code/zeroemployeeorg/zero-employee'
ORG = '/Users/rodbot/code/zeroemployeeorg/org'
ACCEPTED = '/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-publish-staging-v1.git'
EXPORTED = '/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-filter-export-receiving-v1/export/repository.git'
BASE = 'a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8'
CODE = '906c8e1c52ce87f0d98a834c430bebf69ee2f8fb'
GIT_ENV = {'HOME'=>'/nonexistent-appendix-data-preparation','GIT_CONFIG_GLOBAL'=>'/dev/null','GIT_CONFIG_NOSYSTEM'=>'1','GIT_TERMINAL_PROMPT'=>'0','GIT_AUTHOR_NAME'=>'ZEO Inert Appendix Input','GIT_AUTHOR_EMAIL'=>'archive-input@example.invalid','GIT_COMMITTER_NAME'=>'ZEO Inert Appendix Input','GIT_COMMITTER_EMAIL'=>'archive-input@example.invalid','GIT_AUTHOR_DATE'=>'2026-09-12T00:00:00+0000','GIT_COMMITTER_DATE'=>'2026-09-12T00:00:00+0000'}
def git(repo, *args, input: ''.b, allow_fail: false)
  out, _err, status = Open3.capture3(GIT_ENV, '/usr/bin/git', '--no-replace-objects', '-C', repo, *args, stdin_data: input, binmode: true)
  raise "Git data operation failed: #{args.first}" unless status.success? || allow_fail
  allow_fail ? [out, status.success?] : out
end
def save(name, bytes)
  File.open(File.join(ROOT,name),File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(bytes);f.flush;f.fsync}
end
def document(name, object)
  save(name, JSON.pretty_generate(object)+"\n")
end
def new_repo(name)
  path=File.join(ROOT,name)
  Dir.mkdir(path,0700)
  git(path,'init','--bare','--quiet')
  path
end
def objects(repo)
  git(repo,'cat-file','--batch-all-objects','--batch-check=%(objectname) %(objecttype) %(objectsize)').lines.map{|line| oid,type,size=line.split; {'git_oid'=>oid,'type'=>type,'bytes'=>Integer(size)}}.sort_by{|o|o.fetch('git_oid')}
end
def inventory(repo, rows)
  result=[]
  Open3.popen3(GIT_ENV,'/usr/bin/git','--no-replace-objects','-C',repo,'cat-file','--batch') do |input,output,error,wait|
    input.binmode
    output.binmode
    error_thread=Thread.new{error.read}
    rows.each do |r|
      input.write(r.fetch('git_oid')+"\n");input.flush
      oid,type,size=output.gets.split
      size=Integer(size)
      raise 'batch identity mismatch' unless oid==r.fetch('git_oid')&&type==r.fetch('type')&&size==r.fetch('bytes')
      body=output.read(size)
      raise 'truncated object' unless body && body.bytesize==size && output.read(1)=="\n"
      raise 'raw Git object identity mismatch' unless Digest::SHA1.hexdigest("#{type} #{size}\0".b+body)==oid
      result << r.merge('sha256'=>Digest::SHA256.hexdigest(body))
    end
    input.close
    raise 'batch read failed' unless wait.value.success?
    error_thread.value
  end
  result
end
def import(repo, source, roots)
  packed=git(source,'pack-objects','--stdout','--revs',input:roots.join("\n")+"\n")
  git(repo,'index-pack','--stdin','--strict',input:packed)
end
def refs(repo)
  git(repo,'for-each-ref','--format=%(refname) %(objectname)').lines.map{|line|name,oid=line.split;{'name'=>name,'oid'=>oid}}
end
def ref_state(repo, names)
  names.to_h{|name|raw,ok=git(repo,'show-ref','--verify','--hash',name,allow_fail:true);[name,ok ? raw.strip : nil]}
end
def verify_closed(repo, expected)
  rows=objects(repo)
  raise 'object census mismatch' unless rows.length==expected
  reachable=git(repo,'rev-list','--objects','--all','--no-object-names').lines.map(&:strip).uniq.sort
  raise 'unreachable input objects' unless reachable==rows.map{|r|r.fetch('git_oid')}
  git(repo,'fsck','--full','--strict')
  inventory(repo,rows)
end
def private_modes(path)
  Dir.glob(File.join(path,'**','*'),File::FNM_DOTMATCH).each do |p|
    next if ['.','..'].include?(File.basename(p))
    st=File.lstat(p)
    raise 'unexpected indirect preparation entry' if st.symlink?
    File.chmod(st.directory? ? 0700 : 0600,p)
  end
end

selection_raw=File.binread('/tmp/zeo-archive-appendix-source-selection-20260912-v1.json')
selection=JSON.parse(selection_raw)
raise 'selection schema or count' unless selection['schema']=='zeo.archive-appendix-source-selection/v1' && selection.fetch('runtime_refs').length==7 && selection.fetch('org_source_rows').length==11 && selection.fetch('org_original_refs').length==3
selection_sha=Digest::SHA256.hexdigest(selection_raw)
save('source-selection-v1.json',selection_raw)
runtime_names=selection.fetch('runtime_refs').map{|r|r.fetch('source_ref')}
org_names=selection.fetch('org_original_refs').map{|r|r.fetch('branch')}
runtime_before=ref_state(RUNTIME,runtime_names)
org_before=ref_state(ORG,org_names)
selection.fetch('org_original_refs').each{|r|raise 'original org ref mismatch' unless org_before.fetch(r.fetch('branch'))==r.fetch('head')}
accepted_before=refs(ACCEPTED)
raise 'accepted ref inventory mismatch' unless accepted_before==[{'name'=>'refs/heads/archive-info','oid'=>'a1f04734e569d4eb7aee0ba7049e776003b74bc3'},{'name'=>'refs/heads/python-final-20260911','oid'=>'320291acafd9a8c73c89ebfaa84ee8a842d8f4bf'}]
raise 'accepted export source ref mismatch' unless refs(EXPORTED)==[accepted_before[1]]
raise 'original export census mismatch' unless objects(EXPORTED).length==6924

runtime=new_repo('runtime-input.git')
runtime_refs=[{'name'=>'refs/heads/python-final-20260911','oid'=>BASE}]+selection.fetch('runtime_refs').map{|r|{'name'=>r.fetch('source_ref'),'oid'=>r.fetch('original_tip')}}
runtime_refs.each{|r|raise 'selected runtime root not commit' unless git(RUNTIME,'cat-file','-t',r.fetch('oid')).strip=='commit'}
import(runtime,RUNTIME,runtime_refs.map{|r|r.fetch('oid')})
runtime_refs.each{|r|git(runtime,'update-ref',r.fetch('name'),r.fetch('oid'))}
runtime_inventory=verify_closed(runtime,7330)
document('runtime-objects-v1.json',runtime_inventory)

accepted=new_repo('accepted-input.git')
import(accepted,ACCEPTED,accepted_before.map{|r|r.fetch('oid')})
accepted_before.each{|r|git(accepted,'update-ref',r.fetch('name'),r.fetch('oid'))}
accepted_inventory=verify_closed(accepted,6969)
raise 'accepted source object inventory mismatch' unless accepted_inventory.map{|r|r.slice('git_oid','type','bytes')}==objects(ACCEPTED)
document('accepted-objects-v1.json',accepted_inventory)

org=new_repo('org-input.git')
hierarchy={}
proofs=[]
selection.fetch('org_source_rows').each do |row|
  path=row.fetch('path')
  raise 'path outside snapshot scope' if path.start_with?('/')||path.split('/').any?{|part|part.empty?||part=='.'||part=='..'}
  entry=git(ORG,'ls-tree','-z',row.fetch('source_commit'),'--',path).split("\0")
  raise 'original path absent or ambiguous' unless entry.length==1
  header,actual_path=entry[0].split("\t",2)
  mode,type,oid=header.split
  raise 'original path identity mismatch' unless actual_path==path&&mode==row.fetch('mode')&&type=='blob'&&oid==row.fetch('blob_oid')
  body=git(ORG,'cat-file','blob',oid)
  raise 'original path bytes mismatch' unless body.bytesize==row.fetch('bytes')&&Digest::SHA256.hexdigest(body)==row.fetch('sha256')
  ancestry=row.fetch('source_tips').map do |tip|
    raise 'unselected org provenance tip' unless org_before[tip.fetch('branch')]==tip.fetch('head')
    git(ORG,'merge-base','--is-ancestor',row.fetch('source_commit'),tip.fetch('head'))
    {'ref'=>tip.fetch('branch'),'tip'=>tip.fetch('head'),'source_commit'=>row.fetch('source_commit'),'is_ancestor'=>true}
  end
  raise 'imported org blob changed' unless git(org,'hash-object','-w','--stdin',input:body).strip==oid
  components=path.split('/');leaf=components.pop;node=components.inject(hierarchy){|n,c|n[c]||={}}
  raise 'duplicate org snapshot path' if node.key?(leaf)
  node[leaf]={'blob'=>oid,'mode'=>mode}
  proofs << {'path'=>path,'mode'=>mode,'blob_oid'=>oid,'sha256'=>row.fetch('sha256'),'bytes'=>body.bytesize,'source_commit'=>row.fetch('source_commit'),'ancestry'=>ancestry}
end
generated=[]
make_tree=lambda do |node|
  records=node.sort_by{|name,value|name+(value.key?('blob') ? '' : '/')}.map do |name,value|
    if value.key?('blob')
      "#{value.fetch('mode')} blob #{value.fetch('blob')}\t#{name}\0"
    else
      "040000 tree #{make_tree.call(value)}\t#{name}\0"
    end
  end.join
  oid=git(org,'mktree','-z',input:records).strip
  generated << {'role'=>'org_snapshot_tree','git_oid'=>oid}
  oid
end
org_tree=make_tree.call(hierarchy)
org_commit=git(org,'commit-tree',org_tree,input:"Inert eleven-path org appendix input snapshot\n\nSelection SHA256 #{selection_sha}\nOriginal ancestry is independently captured provenance, not this synthetic history.\n").strip
generated << {'role'=>'org_snapshot_commit','git_oid'=>org_commit}
org_ref='refs/heads/appendix-org-input-v1'
git(org,'update-ref',org_ref,org_commit)
org_inventory=verify_closed(org,objects(org).length)
raise 'org snapshot path count' unless git(org,'ls-tree','-r','-z',org_commit).split("\0").length==11
document('org-objects-v1.json',org_inventory)
document('org-provenance-v1.json',{'schema'=>'zeo.archive-appendix-org-provenance/v1','selection_sha256'=>selection_sha,'original_refs'=>selection.fetch('org_original_refs'),'original_ref_observation'=>org_before,'paths'=>proofs,'snapshot_ref'=>org_ref,'snapshot_commit'=>org_commit,'snapshot_tree'=>org_tree,'scope'=>'eleven original paths only; no original org parent graph exported'})

envelope=new_repo('envelope.git')
import(envelope,runtime,runtime_refs.map{|r|r.fetch('oid')})
import(envelope,accepted,accepted_before.map{|r|r.fetch('oid')})
import(envelope,org,[org_commit])
code_tree=git(RUNTIME,'rev-parse',CODE+'^{tree}').strip
import(envelope,RUNTIME,[code_tree])
parents=runtime_refs.map{|r|r.fetch('oid')}+accepted_before.map{|r|r.fetch('oid')}+[org_commit]
args=['commit-tree',code_tree]+parents.flat_map{|oid|['-p',oid]}
input_commit=git(envelope,*args,input:"PRIVATE INERT appendix qualification input only\n\nGo tree from #{CODE}\nSelection SHA256 #{selection_sha}\nParent closures are data inputs; this commit must never be published.\n").strip
generated << {'role'=>'synthetic_input_commit','git_oid'=>input_commit}
input_ref='refs/heads/inert/archive-appendix-input-v1'
git(envelope,'update-ref',input_ref,input_commit)
git(envelope,'symbolic-ref','HEAD',input_ref)
git(envelope,'remote','add','origin','https://github.com/rodriveracom/zero-employee.git')
git(envelope,'config','remote.origin.pushurl','disabled://archive-appendix-input-never-publish')
envelope_inventory=verify_closed(envelope,objects(envelope).length)
document('envelope-objects-v1.json',envelope_inventory)
generated=generated.map{|r|r.merge(envelope_inventory.find{|o|o.fetch('git_oid')==r.fetch('git_oid')})}
document('generated-metadata-objects-v1.json',generated)
raise 'original runtime refs changed' unless runtime_before==ref_state(RUNTIME,runtime_names)
raise 'original org refs changed' unless org_before==ref_state(ORG,org_names)
raise 'accepted refs changed' unless accepted_before==refs(ACCEPTED)

worktree=File.join(ROOT,'worktree')
git(envelope,'worktree','add',worktree,input_ref.delete_prefix('refs/heads/'))
# Retain the indexed executable bit while removing access for group/other.
Dir.glob(File.join(worktree,'**','*'),File::FNM_DOTMATCH).each do |path|
  next if ['.','..'].include?(File.basename(path))
  st=File.lstat(path);raise 'unexpected source symlink' if st.symlink?
  File.chmod(st.directory? ? 0700 : ((st.mode&0111)!=0 ? 0700 : 0600),path)
end
File.chmod(0700,worktree)
raise 'input worktree not clean' unless git(worktree,'status','--porcelain','--untracked-files=all').empty?
raise 'input worktree tree mismatch' unless git(worktree,'rev-parse','HEAD^{tree}').strip==code_tree
git(envelope,'bundle','create',File.join(ROOT,'input-envelope-v1.bundle'),input_ref)
git(envelope,'bundle','verify',File.join(ROOT,'input-envelope-v1.bundle'))
files=%w[source-selection-v1.json runtime-objects-v1.json accepted-objects-v1.json org-objects-v1.json org-provenance-v1.json envelope-objects-v1.json generated-metadata-objects-v1.json input-envelope-v1.bundle prepare-v1.rb].to_h{|name|body=File.binread(File.join(ROOT,name));[name,{'sha256'=>Digest::SHA256.hexdigest(body),'bytes'=>body.bytesize}]}
manifest={'schema'=>'zeo.archive-appendix-inert-envelope/v1','status'=>'PREPARED_DATA_ONLY_NOT_PUBLISHED_NOT_EXECUTED','code_source'=>CODE,'code_tree'=>code_tree,'input_commit'=>input_commit,'input_ref'=>input_ref,'input_parents'=>parents,'worktree'=>worktree,'runtime'=>{'repository'=>runtime,'refs'=>runtime_refs,'objects'=>runtime_inventory.length,'observed_original_refs'=>runtime_before,'ref_label'=>'reconstructed exact frozen selection; null observed refs were absent locally'},'accepted'=>{'repository'=>accepted,'refs'=>accepted_before,'objects'=>accepted_inventory.length},'org'=>{'repository'=>org,'ref'=>org_ref,'commit'=>org_commit,'tree'=>org_tree,'files'=>11,'objects'=>org_inventory.length},'envelope_objects'=>envelope_inventory.length,'source_refs_unchanged'=>true,'files'=>files}
document('manifest-v1.json',manifest)
[runtime,accepted,org,envelope].each{|repo|private_modes(repo)}
Dir.children(ROOT).each{|name|path=File.join(ROOT,name);File.chmod(0600,path) if File.file?(path)}
puts JSON.generate({'status'=>manifest['status'],'input_commit'=>input_commit,'input_tree'=>code_tree,'org_commit'=>org_commit,'runtime_objects'=>runtime_inventory.length,'accepted_objects'=>accepted_inventory.length,'org_objects'=>org_inventory.length,'envelope_objects'=>envelope_inventory.length,'manifest_sha256'=>Digest::SHA256.file(File.join(ROOT,'manifest-v1.json')).hexdigest,'bundle_sha256'=>files.fetch('input-envelope-v1.bundle').fetch('sha256')})
