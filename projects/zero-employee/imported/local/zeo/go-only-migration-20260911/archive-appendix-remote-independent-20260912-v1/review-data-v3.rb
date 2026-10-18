require "json";require "digest";require "open3";require "time"
class StrictObject < Hash
 def []=(k,v);raise "duplicate JSON key" if key?(k);super;end
end
def must(ok,label);raise label unless ok;end
def digest(b);Digest::SHA256.hexdigest(b);end
def oid(type,b);Digest::SHA1.hexdigest("#{type} #{b.bytesize}\0".b+b.b);end
def command(repo,*args)
 out,err,status=Open3.capture3("/usr/bin/git","--no-replace-objects","-C",repo,*args)
 must(status.success?,"local Git read");out.b
end
def objects(repo,oids)
 bytes,err,status=Open3.capture3("/usr/bin/git","--no-replace-objects","-C",repo,"cat-file","--batch",stdin_data:oids.join("\n")+"\n")
 must(status.success?,"batch read");bytes=bytes.b;cursor=0;rows={}
 oids.each do |expected|
  stop=bytes.index("\n",cursor);must(stop,"batch header");id,kind,size=bytes.byteslice(cursor,stop-cursor).split;must(id==expected,"batch oid")
  size=Integer(size);cursor=stop+1;body=bytes.byteslice(cursor,size);must(body && body.bytesize==size && bytes.byteslice(cursor+size,1)=="\n","batch body")
  must(oid(kind,body)==id,"raw hash");rows[id]=[kind,body];cursor+=size+1
 end
 must(cursor==bytes.bytesize,"batch suffix");rows
end
def jsonbytes(value)
 (JSON.pretty_generate(value,indent:"  ",space:" ",space_before:"",object_nl:"\n",array_nl:"\n")+"\n").gsub("<","\\u003c").gsub(">","\\u003e").gsub("&","\\u0026").gsub("\u2028","\\u2028").gsub("\u2029","\\u2029").b
end
def tree_entries(body)
 cursor=0;rows=[]
 while cursor<body.bytesize
  z=body.index("\0",cursor);must(z && z+21<=body.bytesize,"tree framing")
  prefix=body.byteslice(cursor,z-cursor+1);mode,name=prefix.byteslice(0,prefix.bytesize-1).split(" ",2);child=body.byteslice(z+1,20).unpack1("H*")
  must(%w[40000 100644 100755 120000].include?(mode),"tree mode")
  rows << [prefix,mode,name,child];cursor=z+21
 end
 rows
end
def commit_fields(body)
 bound=body.index("\n\n");must(bound,"commit framing");fields=[]
 body.byteslice(0,bound).split("\n").each{|line| if line.start_with?(" ");must(!fields.empty?,"continuation");fields[-1] << "\n" << line;else;fields << line.dup;end}
 [fields,body.byteslice(bound+2,body.bytesize-bound-2)]
end
product,org,accepted_repo,old_map_path,spec_path,plan_path,plan_pin,tool_pin,report_path=ARGV
spec_raw=File.binread(spec_path);must(digest(spec_raw)=="7205af4e5b6820f8767aa3f4e663e01f365ff68be8136b547bfafb337c7c1c48","admitted spec pin")
spec=JSON.parse(spec_raw,object_class:StrictObject)
old_raw=File.binread(old_map_path);must(digest(old_raw)=="a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252","old map pin")
old=JSON.parse(old_raw,object_class:StrictObject)
plan_raw=File.binread(plan_path);must(digest(plan_raw)==plan_pin,"actual plan pin");plan=JSON.parse(plan_raw,object_class:StrictObject)
tips=[spec["runtime_base"]["oid"]]+spec["runtime_refs"].map{|r|r["original"]}
all_ids=command(product,"rev-list","--objects","--no-object-names",*tips).split("\n").sort.uniq
must(all_ids.length==7330,"full original union census");originals=objects(product,all_ids)
must(originals.values.group_by(&:first).transform_values(&:length)==spec["runtime_objects"],"source type census")
accepted_refs=spec["accepted_refs"];gotrefs=command(accepted_repo,"for-each-ref","--format=%(refname) %(objectname)").split("\n").sort
must(gotrefs==accepted_refs.map{|r|r["name"]+" "+r["oid"]}.sort,"accepted refs unchanged")
accepted_ids=command(accepted_repo,"rev-list","--objects","--no-object-names",*accepted_refs.map{|r|r["oid"]}).split("\n").sort.uniq
must(accepted_ids.length==6969,"accepted census");payload=objects(accepted_repo,accepted_ids)
mapped={};old["objects"].each do |r|
 o=originals.fetch(r["original"]);f=payload.fetch(r["filtered"])
 must(o[0]==r["type"] && f[0]==r["type"] && o[1].bytesize==r["original_bytes"] && f[1].bytesize==r["filtered_bytes"] && digest(o[1])==r["original_sha256"] && digest(f[1])==r["filtered_sha256"],"old map original and accepted bytes")
 must(!mapped.key?(r["original"]),"old duplicate");mapped[r["original"]]=r
end
must(mapped.length==6924,"old mapping count")
newrows=spec["new_objects"].to_h{|r|[r["oid"],r]};must((all_ids-mapped.keys).sort==newrows.keys.sort && newrows.length==406,"new delta exact")
newrows.each{|id,r|k,b=originals.fetch(id);must(k==r["type"] && b.bytesize==r["bytes"] && digest(b)==r["sha256"],"new original inventory")}
newmappings=[];counts=Hash.new(0);changes=Hash.new(0);edgecounts=Hash.new(0);visiting={}
visit=nil
visit=lambda do |id|
 next mapped[id]["filtered"] if mapped[id]
 must(!visiting[id],"cycle");visiting[id]=true;k,b=originals.fetch(id);out=b;removed=[];provenance=false
 case k
 when "blob"
 when "tree"
  out="".b
  tree_entries(b).each{|prefix,mode,name,child|must(originals.fetch(child)[0]==(mode=="40000" ? "tree":"blob"),"child type");out << prefix << [visit.call(child)].pack("H*");edgecounts["tree_entries"]+=1}
 when "commit"
  fields,message=commit_fields(b);tree_count=0;changed=false
  mapped_fields=fields.map do |field|
   key,val=field.split(" ",2);must(key!="zeo-archive-original","source already transformed")
   if ["tree","parent"].include?(key)
    tree_count+=1 if key=="tree";must(originals.fetch(val)[0]==(key=="tree" ? "tree":"commit"),"commit child type")
    child=visit.call(val);changed=true if child!=val;edgecounts[key]+=1;key+" "+child
   else;field;end
  end
  must(tree_count==1,"single tree")
  if changed
   kept=mapped_fields.reject{|f|key=f.split(" ",2)[0];if %w[gpgsig gpgsig-sha256 mergetag].include?(key);removed<<{"name"=>key,"sha256"=>digest(f)};true;else;false;end}
   kept << "zeo-archive-original "+id;out=kept.join("\n").b+"\n\n"+message;provenance=true
  end
 else;raise "unsupported source kind"
 end
 output_id=oid(k,out);r={"original"=>id,"filtered"=>output_id,"type"=>k,"original_sha256"=>digest(b),"filtered_sha256"=>digest(out),"original_bytes"=>b.bytesize,"filtered_bytes"=>out.bytesize}
 r["removed_headers"]=removed unless removed.empty?;r["provenance_header_added"]=true if provenance
 must(!payload[output_id] || payload[output_id]==[k,out],"output collision")
 payload[output_id]=[k,out];mapped[id]=r;newmappings<<r;visiting.delete(id);counts[k]+=1;changes[k]+=1 if id!=output_id;output_id
end
runtime_refs=spec["runtime_refs"].map{|r|{"name"=>r["output_ref"],"original"=>r["original"],"filtered"=>visit.call(r["original"])}}
newmappings.sort_by!{|r|r["original"]};must(newmappings.length==406 && plan["new_mappings"]==newmappings,"actual 406 mappings independently reconstructed")
must(newmappings.select{|r|r["type"]=="commit"}.map{|r|r["filtered"]}.uniq.length==27,"new commits do not collapse")
# Generate new orphan trees directly from flat file names, without invoking candidate helpers.
snapshot=lambda do |files,message|
 dirs={""=>{}};files.each do |name,(mode,body)|
  parts=name.split("/");parent=""
  parts[0...-1].each{|component|path=parent.empty? ? component:parent+"/"+component;dirs[path]||={};dirs[parent][component]=["40000",path];parent=path}
  id=oid("blob",body);must(!payload[id]||payload[id]==["blob",body],"snapshot collision");payload[id]=["blob",body];dirs[parent][parts[-1]]=[mode,id]
 end
 trees={}
 dirs.keys.sort_by{|p|[-p.count("/"),-p.length]}.each do |dir|
  rows=dirs[dir].map{|name,(mode,target)|[name,mode,mode=="40000" ? trees.fetch(target):target]}
  rows.sort_by!{|name,mode,id|mode=="40000" ? name+"/":name};raw="".b
  rows.each{|name,mode,id|raw << mode+" "+name+"\0" << [id].pack("H*")}
  id=oid("tree",raw);payload[id]=["tree",raw];trees[dir]=id
 end
 raw="tree "+trees.fetch("")+"\nauthor ZEO Archive <archive@example.invalid> 1789171200 +0000\ncommitter ZEO Archive <archive@example.invalid> 1789171200 +0000\n\n"+message
 id=oid("commit",raw);payload[id]=["commit",raw.b];id
end
orgfiles=spec["org_files"].sort_by{|r|r["path"]};org_raws=objects(org,orgfiles.map{|r|r["oid"]}.uniq);files={}
orgfiles.each{|r|kind,b=org_raws.fetch(r["oid"]);must(kind=="blob" && b.bytesize==r["bytes"] && digest(b)==r["sha256"],"org original data");files[r["path"]]=[r["mode"],b]}
files["ORG-SOURCE-MANIFEST.json"]=["100644",jsonbytes(orgfiles)]
files["README.md"]=["100644","# Path-scoped original org evidence\n\nThese exact historical files are preserved as data with original source refs, commits, modes, blobs and container member identities. This orphan is not an export of full private org history. Original refs remain in separately restricted custody. Superseded Python wrappers and the rejected relay patch are not authorized implementations or runnable procedures.\n".b]
orgtip=snapshot.call(files,"Preserve path-scoped superseded org runtime evidence\n")
orgref={"name"=>spec["org_output_ref"],"oid"=>orgtip}
information={"schema"=>"zeo.archive-appendix-information/v1","spec_sha256"=>digest(spec_raw),"instrument_sha256"=>tool_pin,"accepted_mapping_sha256"=>digest(old_raw),"accepted_mapping_objects"=>6924,"accepted_refs"=>accepted_refs,"runtime_refs"=>runtime_refs,"new_mappings"=>newmappings,"org_original_files"=>orgfiles,"org_snapshot"=>orgref,"disclosure_sha256"=>spec["disclosure_sha256"],"org_input_ref"=>spec["org_input_ref"],"org_original_refs"=>spec["org_refs"],"org_provenance_sha256"=>spec["org_provenance_sha256"]}
infofiles={"APPENDIX.json"=>["100644",jsonbytes(information.sort.to_h)],"README.md"=>["100644","# Additive historical appendix\n\nOriginal accepted history and landing refs are unchanged. Runtime mappings extend their pinned original-to-filtered map. The org evidence branch is a path-scoped orphan snapshot, not a full org history export. Original org provenance was independently verified before specification admission; this instrument verifies only the exact synthetic input and its original blob identities. Original signatures and full org histories remain reconstructable only from separately restricted original custody. No archived program is authorized for execution.\n".b]}
infotip=snapshot.call(infofiles,"Add independently reviewed historical appendix information\n");inforef={"name"=>spec["information_ref"],"oid"=>infotip}
outputrows=payload.sort.map{|id,(kind,b)|{"oid"=>id,"type"=>kind,"sha256"=>digest(b),"bytes"=>b.bytesize}}
expected={"schema"=>"zeo.archive-appendix-manifest/v1","spec_sha256"=>digest(spec_raw),"instrument_sha256"=>tool_pin,"accepted_mapping_sha256"=>digest(old_raw),"accepted_mapping_objects"=>6924,"accepted_refs"=>accepted_refs,"runtime_refs"=>runtime_refs,"new_mappings"=>newmappings,"org_original_files"=>orgfiles,"org_input_ref"=>spec["org_input_ref"],"org_original_refs"=>spec["org_refs"],"org_provenance_sha256"=>spec["org_provenance_sha256"],"org_snapshot"=>orgref,"information"=>inforef,"output_objects"=>outputrows,"disclosure_sha256"=>spec["disclosure_sha256"]}
must(plan==expected,"complete actual manifest equality");must(plan_raw==jsonbytes(expected),"complete canonical manifest bytes")
# Independently close the final advertised graph and rule out extra/unreachable data.
refs=accepted_refs+runtime_refs.map{|r|{"name"=>r["name"],"oid"=>r["filtered"]}}+[orgref,inforef]
seen={};todo=refs.map{|r|r["oid"]}
until todo.empty?
 id=todo.pop;next if seen[id];seen[id]=true;kind,b=payload.fetch(id)
 case kind
 when "tree";todo.concat(tree_entries(b).map{|r|r[3]})
 when "commit";fields,message=commit_fields(b);todo.concat(fields.map{|f|k,v=f.split(" ",2);v if ["tree","parent"].include?(k)}.compact)
 end
end
must(seen.keys.sort==payload.keys.sort,"output closure no extra objects")
# Old held blobs must never re-enter output as hidden unused objects.
held_originals=old["objects"].select{|r|r["edits"]}.map{|r|r["original"]}
must((payload.keys&held_originals).empty?,"held original blob exclusion")
held_values={};old["objects"].each{|r|(r["edits"]||[]).each{|e|v=originals.fetch(r["original"])[1].byteslice(e["start"],e["end"]-e["start"]);held_values[e["group"]]=v}}
must(held_values.values.none?{|v|plan_raw.include?(v)},"held value in actual manifest")
report={"schema"=>"zeo.archive-appendix-actual-plan-independent-review/v1","created"=>Time.now.utc.iso8601,"status"=>"PASS_PLAN_ONLY","plan_sha256"=>plan_pin,"plan_bytes"=>plan_raw.bytesize,"spec_sha256"=>digest(spec_raw),"instrument_sha256"=>tool_pin,"accepted_mapping_sha256"=>digest(old_raw),"source_union_objects"=>originals.length,"source_union_counts"=>originals.values.group_by(&:first).transform_values(&:length),"accepted_objects_unchanged"=>accepted_ids.length,"new_mapping_objects"=>newmappings.length,"new_mapping_counts"=>counts,"new_mapping_changed"=>changes,"new_graph_edges"=>edgecounts,"output_refs"=>refs,"output_objects"=>payload.length,"output_counts"=>payload.values.group_by(&:first).transform_values(&:length),"all_manifest_bytes_independently_reconstructed"=>true,"all_output_graph_reachable"=>true,"old_held_blob_ids_absent"=>true,"manifest_held_sequence_matches"=>0,"org_original_files"=>orgfiles.length,"org_snapshot_added_disclosures"=>2,"candidate_execution"=>false,"export_execution"=>false}

remote_repo=ARGV.fetch(9)
remote_root=File.dirname(remote_repo)
remote_refs=command(remote_repo,"for-each-ref","--format=%(refname) %(objectname)").split("\n").sort
must(remote_refs==refs.map{|r|r["name"]+" "+r["oid"]}.sort,"remote ref set")
stored=command(remote_repo,"cat-file","--batch-all-objects","--batch-check=%(objectname)").split("\n").sort
must(stored==payload.keys.sort,"remote complete stored set")
remote_objects=objects(remote_repo,stored)
must(remote_objects==payload,"every remote raw type and body")
reachable=command(remote_repo,"rev-list","--objects","--no-object-names","--all").split("\n").sort.uniq
must(reachable==stored,"remote reachable equals stored")
must(accepted_ids.all?{|id|remote_objects.fetch(id)==payload.fetch(id)},"accepted remote body preservation")
fsout,fserr,fsstatus=Open3.capture3("/usr/bin/git","--no-replace-objects","-C",remote_repo,"fsck","--strict","--full","--no-reflogs")
must(fsstatus.success?,"remote strict fsck")
must(fsout.empty? && (fserr.empty? || fserr=="notice: HEAD points to an unborn branch (master)\n"),"unexpected fsck diagnostic")
metadata={}
require "find"
Find.find(remote_repo) do |path|
 st=File.lstat(path);must(st.directory? || st.file?,"nonregular remote custody")
 next if st.directory?
 rel=path.delete_prefix(remote_repo+"/")
 must(!["objects/info/alternates","objects/info/http-alternates","info/grafts","shallow"].include?(rel),"indirect object metadata")
 must(!rel.start_with?("hooks/"),"unexpected fresh template hook")
 next if rel.start_with?("objects/")
 b=File.binread(path);metadata[rel]={"bytes"=>b.bytesize,"sha256"=>digest(b)}
end
config=File.binread(remote_repo+"/config")
must(config=="[core]\n\trepositoryformatversion = 0\n\tfilemode = true\n\tbare = true\n\tignorecase = true\n\tprecomposeunicode = true\n","remote config exact native bare")
env={"GH_CONFIG_DIR"=>"/Users/rodbot/.config/gh-principal","PATH"=>"/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin","HOME"=>"/Users/rodbot","GIT_TERMINAL_PROMPT"=>"0","GIT_CONFIG_NOSYSTEM"=>"1"}
advertised,aderr,adst=Open3.capture3(env,"/usr/bin/git","-c","credential.helper=","-c","credential.helper=!/opt/homebrew/bin/gh auth git-credential","ls-remote","--refs","https://github.com/profrod-principal/zero-employee-python-archive.git")
must(adst.success?,"live remote ref advertisement")
must(advertised.lines.map{|line|id,name=line.split;name+" "+id}.sort==remote_refs,"all advertised refs exact no extras")
api={}
{"repository"=>["repos/profrod-principal/zero-employee-python-archive"],"actions"=>["repos/profrod-principal/zero-employee-python-archive/actions/permissions"]}.each do |key,args|
 out,err,status=Open3.capture3(env,"/opt/homebrew/bin/gh","api",*args)
 must(status.success?,"read only GitHub metadata")
 File.open(remote_root+"/"+key+".json",File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(out)}
 api[key]=JSON.parse(out)
end
must(api["repository"]["private"]==true && api["repository"]["default_branch"]=="archive-info","repository settings")
must(api["repository"]["archived"]==false,"expected temporary unarchived verification state")
must(api["actions"]["enabled"]==false,"actions disabled")
File.open(remote_root+"/advertised-refs.txt",File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(advertised)}
File.open(remote_root+"/fsck.stdout",File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(fsout)}
File.open(remote_root+"/fsck.stderr",File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(fserr)}
report.merge!({"schema"=>"zeo.archive-appendix-remote-independent-review/v1","status"=>"PASS_REMOTE_OBJECTS_PENDING_REARCHIVE","remote_repository"=>remote_repo,"remote_stored_objects"=>stored.length,"all_remote_raw_bodies_equal_independent_prediction"=>true,"remote_all_stored_reachable"=>true,"exact_live_advertised_refs"=>true,"fsck_exit"=>fsstatus.exitstatus,"fsck_stderr"=>fserr,"metadata"=>metadata,"private"=>true,"archived"=>false,"actions_enabled"=>false,"default_branch"=>"archive-info","fetch_receipt_sha256"=>Digest::SHA256.file(remote_root+"/fetch-receipt.json").hexdigest,"repository_metadata_sha256"=>Digest::SHA256.file(remote_root+"/repository.json").hexdigest,"actions_metadata_sha256"=>Digest::SHA256.file(remote_root+"/actions.json").hexdigest})

File.open(report_path,File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(report)+"\n")}
puts JSON.generate(report.merge("report_sha256"=>Digest::SHA256.file(report_path).hexdigest))
