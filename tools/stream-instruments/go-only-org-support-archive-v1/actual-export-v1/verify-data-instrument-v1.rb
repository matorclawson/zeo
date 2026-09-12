require 'json'
require 'digest'
require 'zlib'
require 'open3'
root='/Users/rodbot/.local/share/zeo/go-only-migration-20260911'
out=root+'/org-support-export-execution-20260912-v1'
received=out+'/received-output-v1'; repo=received+'/repository.git'
manifest=File.binread(received+'/manifest.json'); sha=Digest::SHA256.hexdigest(manifest)
abort 'manifest pin' unless sha=='bab2da104c0287839298513562a508700c90997c52d1af989040ed73bec638a9'
abort 'manifest differs from PLAN' unless manifest==File.binread(root+'/org-support-plan-execution-20260912-v1/manifest.json')
abort 'markers' unless File.binread(received+'/COMPLETE')==sha+"\n" && !File.exist?(received+'/INCOMPLETE')
m=JSON.parse(manifest); rows=m.fetch('output_objects'); abort 'count' unless rows.size==7497
expected=rows.to_h{|r|[r.fetch('oid'),r]}; actual={}
Dir.glob(repo+'/objects/**/*',File::FNM_DOTMATCH).each do |p|
 next if File.directory?(p)
 rel=p.delete_prefix(repo+'/objects/'); abort 'nonloose object or extra object metadata '+rel unless rel.match?(/\A[0-9a-f]{2}\/[0-9a-f]{38}\z/)
 oid=rel.delete('/'); raw=Zlib::Inflate.inflate(File.binread(p)); zero=raw.index("\0"); abort 'missing object header' unless zero
 header=raw.byteslice(0,zero); body=raw.byteslice(zero+1..-1); kind,size=header.split(' ');abort 'invalid object header' unless %w[blob tree commit tag].include?(kind)&&size==body.bytesize.to_s
 abort 'object oid mismatch' unless Digest::SHA1.hexdigest(raw)==oid
 row={'oid'=>oid,'type'=>kind,'sha256'=>Digest::SHA256.hexdigest(body),'bytes'=>body.bytesize}; abort 'object body differs '+oid unless expected[oid]==row
 actual[oid]=row
end
abort 'object census differs' unless actual.keys.sort==expected.keys.sort
refs=Dir.glob(repo+'/refs/**/*').reject{|p|File.directory?(p)}.map{|p|{'name'=>p.delete_prefix(repo+'/'),'oid'=>File.binread(p).strip}}
wanted=m['preserved_refs']+[m['added_ref']];abort 'refs differ' unless refs.sort_by{|r|r['name']}==wanted.sort_by{|r|r['name']}
abort 'default ref changed' unless File.binread(repo+'/HEAD')=="ref: refs/heads/archive-info\n"
%w[shallow grafts packed-refs info/grafts objects/info/alternates objects/info/http-alternates].each{|p|abort 'extra graph metadata' if File.exist?(repo+'/'+p)}
git='/opt/homebrew/bin/git';abort 'trusted git changed' unless Digest::SHA256.file(git).hexdigest=='5f0351f649aa1321345229d5256fc8043517778b134a3b4571ecdc3818f124b2'
env={'PATH'=>'/usr/bin:/bin','HOME'=>'/nonexistent-zeo-archive-home','LC_ALL'=>'C','GIT_CONFIG_NOSYSTEM'=>'1','GIT_CONFIG_GLOBAL'=>'/dev/null','GIT_NO_REPLACE_OBJECTS'=>'1','GIT_NO_LAZY_FETCH'=>'1','GIT_TERMINAL_PROMPT'=>'0'}
base=[git,'--no-replace-objects','-c','core.hooksPath=/dev/null','-c','core.fsmonitor=false','-c','protocol.allow=never','--git-dir='+repo]
checks={}
{'fsck'=>['fsck','--strict','--full','--no-reflogs'],'reachable'=>['rev-list','--objects','--all']}.each do |name,args|
 stdout,stderr,status=Open3.capture3(env,*base,*args,unsetenv_others:true)
 File.open(out+'/'+name+'-v1.stdout',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(stdout)}
 File.open(out+'/'+name+'-v1.stderr',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(stderr)}
 abort name+' failed' unless status.success?
 abort 'unexpected fsck output' if name=='fsck'&&(!stdout.empty?||!stderr.empty?)
 abort 'reachable set mismatch' if name=='reachable'&&stdout.lines.map{|l|l.split(' ').first}.sort!=expected.keys.sort
 checks[name]={'exit_code'=>status.exitstatus,'stdout_sha256'=>Digest::SHA256.hexdigest(stdout),'stderr_sha256'=>Digest::SHA256.hexdigest(stderr)}
end
r={'schema'=>'zeo.org-support-received-export-review/v1','status'=>'PASS_ALL_RAW_OBJECTS_AND_REFS','manifest_sha256'=>sha,'objects'=>actual.size,'refs'=>refs.size,'preserved_objects'=>7404,'new_objects'=>93,'added_ref'=>m['added_ref'],'head'=>'refs/heads/archive-info','markers'=>'COMPLETE exact manifest digest; INCOMPLETE absent','checks'=>checks,'candidate_host_execution'=>false,'remote_effects'=>false,'independent_review'=>'separate reviewer pending'}
File.open(out+'/raw-object-review-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(r)+"\n")}
puts JSON.pretty_generate(r)
