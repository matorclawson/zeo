require 'json'; require 'open3'; require 'digest'; require 'time'
r='/Users/rodbot/.local/share/zeo/woodpecker-retirement-20260914-v1';dir=r+'/provider-inventory-v1';Dir.mkdir(dir,0700)
env={'GH_CONFIG_DIR'=>'/Users/rodbot/.config/gh-principal'}; rows=[]
get=lambda do |name,endpoint|
 out,err,status=Open3.capture3(env,'/opt/homebrew/bin/gh','api',endpoint)
 p=dir+'/'+name+'.json'; File.write(p,out,mode:'wx',perm:0600)
 rows << {name:name,endpoint:endpoint,observed_at:Time.now.utc.iso8601,observer:'profrod-principal',exit_code:status.exitstatus,stderr:err.strip,bytes:out.bytesize,sha256:Digest::SHA256.hexdigest(out),evidence:p}
 status.success? ? JSON.parse(out) : nil
end
%w[zero-employee org-zeroemployeeorg].each do |repo|
 prefix='repos/rodriveracom/'+repo
 metadata=get.call(repo+'-repository',prefix);next unless metadata
 base=metadata.fetch('default_branch')
 get.call(repo+'-effective-rules',prefix+'/rules/branches/'+base)
 rules=get.call(repo+'-rulesets',prefix+'/rulesets')
 (rules||[]).each{|v|get.call(repo+'-ruleset-'+v.fetch('id').to_s,prefix+'/rulesets/'+v.fetch('id').to_s)}
 get.call(repo+'-actions-permissions',prefix+'/actions/permissions')
 get.call(repo+'-workflows',prefix+'/actions/workflows?per_page=100')
 get.call(repo+'-environments',prefix+'/environments?per_page=100')
 prs=get.call(repo+'-open-prs',prefix+'/pulls?state=open&per_page=100')
 (prs||[]).each do |pr|
  n=pr.fetch('number').to_s;sha=pr.fetch('head').fetch('sha')
  checks=get.call(repo+'-pr'+n+'-checks',prefix+'/commits/'+sha+'/check-runs?per_page=100')
  get.call(repo+'-pr'+n+'-statuses',prefix+'/commits/'+sha+'/status')
  get.call(repo+'-pr'+n+'-reviews',prefix+'/pulls/'+n+'/reviews?per_page=100')
  (checks && checks['check_runs'] || []).select{|c|c['conclusion']=='failure'}.each{|c|get.call(repo+'-check'+c['id'].to_s+'-annotations',prefix+'/check-runs/'+c['id'].to_s+'/annotations')}
 end
end
File.write(dir+'/manifest.json',JSON.pretty_generate(rows)+"\n",mode:'wx',perm:0600)
puts JSON.generate({records:rows.size,unavailable:rows.reject{|x|x[:exit_code]==0}.map{|x|{name:x[:name],error:x[:stderr]}},manifest:dir+'/manifest.json'})
