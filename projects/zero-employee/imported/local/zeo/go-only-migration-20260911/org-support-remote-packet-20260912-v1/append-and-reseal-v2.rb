# PREPARED ONLY. Principal must admit these exact bytes before invocation.
# Reuses the accepted archive append's atomic absent-ref lease and credential route.
require 'json'
require 'digest'
require 'timeout'
require 'time'
ROOT='/Users/rodbot/.local/share/zeo/go-only-migration-20260911'
DEST=ROOT+'/org-support-remote-publication-20260912-v1'
SOURCE=ROOT+'/org-support-export-execution-20260912-v1/received-output-v1'
REPO='profrod-principal/zero-employee-python-archive'
URL='https://github.com/'+REPO+'.git'
GIT='/opt/homebrew/bin/git'
GH='/opt/homebrew/bin/gh'
MANIFEST_SHA='bab2da104c0287839298513562a508700c90997c52d1af989040ed73bec638a9'
NEW_REF='refs/heads/python-appendix-20260912-org-active-support-v1'
NEW_OID='be3903be7a3c9319e0210144140f9e82beb82a45'
ENVIRONMENT={'HOME'=>'/Users/rodbot','PATH'=>'/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin','LC_ALL'=>'C','GH_CONFIG_DIR'=>'/Users/rodbot/.config/gh-principal','GIT_TERMINAL_PROMPT'=>'0','GIT_CONFIG_NOSYSTEM'=>'1','GIT_CONFIG_GLOBAL'=>'/dev/null','GIT_NO_REPLACE_OBJECTS'=>'1','GIT_NO_LAZY_FETCH'=>'1','GH_PROMPT_DISABLED'=>'1'}
def pin(path,expected)
 raise 'pin mismatch '+path unless File.file?(path)&&Digest::SHA256.file(path).hexdigest==expected
end
def save(name,bytes)
 File.open(DEST+'/'+name,File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(bytes)}
end
def invoke(name,argv,required=true)
 save(name+'-argv.json',JSON.pretty_generate({'argv'=>argv,'environment_names'=>ENVIRONMENT.keys,'started_at'=>Time.now.utc.iso8601,'timeout_seconds'=>120})+"\n")
 out=File.open(DEST+'/'+name+'.stdout',File::WRONLY|File::CREAT|File::EXCL,0600)
 err=File.open(DEST+'/'+name+'.stderr',File::WRONLY|File::CREAT|File::EXCL,0600)
 pid=nil; status=nil; timed_out=false
 begin
  pid=Process.spawn(ENVIRONMENT,*argv,out:out,err:err,unsetenv_others:true,pgroup:true)
  begin
   Timeout.timeout(120){_,status=Process.wait2(pid)}
  rescue Timeout::Error
   timed_out=true
   begin;Process.kill('TERM',-pid);rescue Errno::ESRCH;end
   begin
    Timeout.timeout(5){_,status=Process.wait2(pid)}
   rescue Timeout::Error
    begin;Process.kill('KILL',-pid);rescue Errno::ESRCH;end
    _,status=Process.wait2(pid)
   end
  end
 ensure
  # A signal during a network child must not let it outlive subsequent resealing.
  if pid && status.nil?
   begin;Process.kill('TERM',-pid);rescue Errno::ESRCH;end
   begin
    Timeout.timeout(5){_,status=Process.wait2(pid)}
   rescue Timeout::Error
    begin;Process.kill('KILL',-pid);rescue Errno::ESRCH;end
    begin;_,status=Process.wait2(pid);rescue Errno::ECHILD;end
   rescue Errno::ECHILD
   end
  end
  out.close;err.close
 end
 result={'exit_code'=>status.exitstatus,'signal'=>status.termsig,'timed_out'=>timed_out,'completed_at'=>Time.now.utc.iso8601,'stdout_sha256'=>Digest::SHA256.file(DEST+'/'+name+'.stdout').hexdigest,'stderr_sha256'=>Digest::SHA256.file(DEST+'/'+name+'.stderr').hexdigest}
 save(name+'-status.json',JSON.pretty_generate(result)+"\n")
 raise name+' failed; inspect retained private stderr' if required&&(!status.success?||timed_out)
 [File.binread(DEST+'/'+name+'.stdout'),result]
end
def api(name,args,required=true)
 invoke(name,[GH,'api','--hostname','github.com',*args],required)
end
def repository(name,archived)
 body,_=api(name,['repos/'+REPO]);j=JSON.parse(body)
 raise name+' identity/settings mismatch' unless j['id']==1366839070&&j['full_name']==REPO&&j['private']==true&&j['archived']==archived&&j['default_branch']=='archive-info'&&j.dig('permissions','admin')==true
 j
end
def actions(name)
 body,_=api(name,['repos/'+REPO+'/actions/permissions']);j=JSON.parse(body)
 raise name+' enabled or unmeasurable' unless j['enabled']==false
 j
end
def git_base
 [GIT,'--no-replace-objects','-c','core.hooksPath=/dev/null','-c','core.fsmonitor=false','-c','protocol.allow=never','-c','protocol.https.allow=always','--git-dir='+SOURCE+'/repository.git','-c','credential.helper=','-c','credential.helper=!'+GH+' auth git-credential']
end
def remote_refs(name,expected)
 bytes,_=invoke(name,git_base+['ls-remote','--refs',URL])
 refs=bytes.lines.map do |line|
  oid,ref=line.chomp.split("\t",-1)
  raise 'malformed remote ref response' unless oid&&oid.match?(/\A[0-9a-f]{40}\z/)&&ref&&ref.start_with?('refs/')
  {'name'=>ref,'oid'=>oid}
 end
 raise name+' ref set differs' unless refs.sort_by{|r|r['name']}==expected.sort_by{|r|r['name']}
 refs
end
pin(GIT,'5f0351f649aa1321345229d5256fc8043517778b134a3b4571ecdc3818f124b2')
pin(GH,'35738aea857d9d50963b49920321d1e5b175d4658b4689c1eead2d1d13a29efb')
pin(SOURCE+'/manifest.json',MANIFEST_SHA)
pin('/tmp/zeo-org-support-actual-export-review-20260912-v1.md','da6d07fbe65053f72b7ae1363da721d647d523a011a697084175c4d2d58b88c2')
raise 'source completion mismatch' unless File.binread(SOURCE+'/COMPLETE')==MANIFEST_SHA+"\n"&&!File.exist?(SOURCE+'/INCOMPLETE')
manifest=JSON.parse(File.binread(SOURCE+'/manifest.json'))
old=manifest.fetch('preserved_refs'); added=manifest.fetch('added_ref')
raise 'scope mismatch' unless old.length==11&&added=={'name'=>NEW_REF,'oid'=>NEW_OID}&&manifest['output_objects'].length==7497
raise 'prior publication directory exists' if File.exist?(DEST)||File.symlink?(DEST)
Dir.mkdir(DEST,0700)
attempted_unarchive=false; push_success=false; primary_error=nil; seal_errors=[]; final_refs=nil
# Controlled interruption enters ensure. SIGKILL, host loss or provider outage cannot be guaranteed away.
Signal.trap('INT'){raise Interrupt,'interrupted'}
Signal.trap('TERM'){raise Interrupt,'terminated'}
begin
 repository('preflight-repository',true)
 actions('preflight-actions')
 remote_refs('preflight-refs',old)
 invoke('local-fsck',git_base+['fsck','--strict','--full','--no-reflogs'])
 attempted_unarchive=true
 api('unarchive',['--method','PATCH','repos/'+REPO,'-F','archived=false'])
 repository('unarchived-repository',false)
 actions('unarchived-actions')
 remote_refs('immediate-pre-push-refs',old)
 # The empty expected old value is create-only CAS, never overwrite permission.
 _,pushed=invoke('push',git_base+['push','--atomic','--no-follow-tags','--force-with-lease='+NEW_REF+':',URL,NEW_OID+':'+NEW_REF])
 push_success=pushed['exit_code']==0&&!pushed['timed_out']
 final_refs=remote_refs('post-push-refs',old+[added])
rescue Exception => e
 primary_error=e.class.to_s+': '+e.message
ensure
 if attempted_unarchive
  # Attempt archival sealing even if disabling Actions itself fails.
  begin
   api('reseal-actions',['--method','PUT','repos/'+REPO+'/actions/permissions','-F','enabled=false'])
  rescue Exception => e
   seal_errors << 'actions: '+e.class.to_s+': '+e.message
  ensure
   begin
    api('reseal-repository',['--method','PATCH','repos/'+REPO,'-F','private=true','-f','default_branch=archive-info','-F','archived=true'])
   rescue Exception => e
    seal_errors << 'archive: '+e.class.to_s+': '+e.message
   end
  end
  begin;repository('final-repository',true);rescue Exception => e;seal_errors << 'final repository: '+e.message;end
  begin;actions('final-actions');rescue Exception => e;seal_errors << 'final actions: '+e.message;end
  begin
   # On push failure retain raw observation without asserting absence or success.
   bytes,_=invoke('final-refs',git_base+['ls-remote','--refs',URL])
   observed=bytes.lines.map{|line|oid,ref=line.chomp.split("\t",-1);{'name'=>ref,'oid'=>oid}}
   raise 'final refs mismatch' if push_success&&observed.sort_by{|r|r['name']}!=(old+[added]).sort_by{|r|r['name']}
   final_refs=observed
  rescue Exception => e
   seal_errors << 'final refs: '+e.message
  end
 end
 success=push_success&&primary_error.nil?&&seal_errors.empty?
 save('result-v1.json',JSON.pretty_generate({'schema'=>'zeo.org-support-archive-append-reseal/v1','status'=>success ? 'APPENDED_AND_RESEALED_PENDING_INDEPENDENT_REMOTE_REVIEW' : 'REFUSED_OR_FAILED_NO_COMPLETION_CLAIM','repository'=>REPO,'repository_id'=>1366839070,'manifest_sha256'=>MANIFEST_SHA,'attempted_unarchive'=>attempted_unarchive,'push_success'=>push_success,'primary_error'=>primary_error,'reseal_errors'=>seal_errors,'final_refs'=>final_refs,'independent_remote_review'=>'required separately','completed_at'=>Time.now.utc.iso8601})+"\n")
end
raise 'append or reseal incomplete; inspect private result-v1.json' unless push_success&&primary_error.nil?&&seal_errors.empty?
puts JSON.generate({'status'=>'APPENDED_AND_RESEALED_PENDING_INDEPENDENT_REMOTE_REVIEW','evidence_root'=>DEST,'added_ref'=>added})
