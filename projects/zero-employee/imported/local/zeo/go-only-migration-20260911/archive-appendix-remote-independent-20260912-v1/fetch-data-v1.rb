require "json";require "open3";require "digest";require "time"
root="/Users/rodbot/.local/share/zeo/go-only-migration-20260911/archive-appendix-remote-independent-20260912-v1"
Dir.mkdir(root,0700)
repo=root+"/repository.git"
env={"GH_CONFIG_DIR"=>"/Users/rodbot/.config/gh-principal","PATH"=>"/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin","HOME"=>"/Users/rodbot","GIT_TERMINAL_PROMPT"=>"0","GIT_CONFIG_NOSYSTEM"=>"1"}
def save(root,name,b);File.open(root+"/"+name,File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(b)};end
out,err,st=Open3.capture3(env,"/usr/bin/git","init","--bare","--template=",repo);save(root,"init.stdout",out);save(root,"init.stderr",err);raise "init" unless st.success?
plan=JSON.parse(File.binread("/tmp/zeo-archive-appendix-actual-export-review-20260912-v1.json"))
refs=plan.fetch("output_refs")
out,err,st=Open3.capture3(env,"/usr/bin/git","-c","credential.helper=","-c","credential.helper=!/opt/homebrew/bin/gh auth git-credential","-C",repo,"fetch","--no-tags","--no-write-fetch-head","https://github.com/profrod-principal/zero-employee-python-archive.git",*refs.map{|r|r["name"]+":"+r["name"]})
save(root,"fetch.stdout",out);save(root,"fetch.stderr",err)
save(root,"fetch-receipt.json",JSON.pretty_generate({created:Time.now.utc.iso8601,exit_code:st.exitstatus,repository:repo,url:"https://github.com/profrod-principal/zero-employee-python-archive.git",refs:refs,stdout_sha256:Digest::SHA256.hexdigest(out),stderr_sha256:Digest::SHA256.hexdigest(err),fresh_empty_template:true,no_local_object_reuse:true})+"\n")
raise "fetch failed inspect private stderr" unless st.success?
puts JSON.generate({directory:root,fetch_exit:0,refs:refs.length,fetch_receipt_sha256:Digest::SHA256.file(root+"/fetch-receipt.json").hexdigest})
