require 'json'
require 'digest'
require 'open3'
payload, evidence, receiving, source, output = ARGV
raise 'arguments' unless ARGV.length==5 && source.match?(/\A[0-9a-f]{40}\z/)
names=%w[SHA256SUMS gh provenance.json zeo zeo-org-governance]
raise 'payload inventory' unless Dir.children(payload).sort==names
names.each { |n| st=File.lstat(File.join(payload,n)); raise 'payload file type' unless st.file? && st.size>0 }
sums=File.binread(File.join(payload,'SHA256SUMS')); rows=sums.lines
raise 'checksum inventory' unless rows.length==4
checks={}
rows.each do |r|
 match=/\A([0-9a-f]{64})  (zeo|gh|zeo-org-governance|provenance\.json)\n\z/.match(r)
 raise 'checksum row' unless match && !checks.key?(match[2])
 checks[match[2]]=match[1]
 raise 'checksum mismatch' unless Digest::SHA256.file(File.join(payload,match[2])).hexdigest==match[1]
end
raise 'build source' unless File.binread(File.join(evidence,'SOURCE_COMMIT'))==source+"\n"
raise 'build sums digest' unless File.binread(File.join(evidence,'payload-manifest.sha256')).split.first==Digest::SHA256.hexdigest(sums)
%w[provenance.json SHA256SUMS].each {|n| raise 'receiving bytes' unless File.binread(File.join(receiving,n))==File.binread(File.join(payload,n)) }
p=JSON.parse(File.binread(File.join(payload,'provenance.json')))
raise 'provenance identity' unless p['schema']=='zeo.ci-policy-tools/v1' && p['source_commit']==source && p['goos']=='linux' && p['goarch']=='amd64'
raise 'vendor pin' unless p['vendor_archive_sha256']=='e4d4bb4498e8d007abe545b6568926793ace1b6447da598294a610018cb164be' && p['vendor_tag_commit']=='45437bc7eeeb3359bbfddd1742f79de7652fd3e2' && p['vendor_url']=='https://github.com/cli/cli/releases/download/v2.100.0/gh_2.100.0_linux_amd64.tar.gz'
raise 'binary inventory' unless p['binaries'].map{|v|v['name']}.sort==%w[gh zeo zeo-org-governance]
parsed={}
p['binaries'].each do |v|
 name=v.fetch('name'); file=File.join(payload,name)
 raise 'binary digest' unless checks[name]==v.fetch('sha256')
 bytes=File.binread(file,64)
 raise 'ELF identity' unless bytes.byteslice(0,6)=="\x7fELF\x02\x01".b && [2,3].include?(bytes.byteslice(16,2).unpack1('v')) && bytes.byteslice(18,2).unpack1('v')==62
 next if name=='gh'
 raw,status=Open3.capture2e({'GOTOOLCHAIN'=>'local','GOENV'=>'off','GOWORK'=>'off'},'/opt/homebrew/bin/go','version','-m',file)
 raise 'installed metadata reader' unless status.success?
 settings={}; path=nil
 raw.lines.each do |line|
  fields=line.strip.split("\t")
  path=fields[1] if fields[0]=='path'
  if fields[0]=='build'
   key,val=fields[1].split('=',2); raise 'duplicate build setting' if settings.key?(key); settings[key]=val
  end
 end
 raise 'command identity' unless path=='github.com/zeroemployeeorg/zero-employee/cmd/'+name
 {'vcs'=>'git','vcs.revision'=>source,'vcs.modified'=>'false','GOOS'=>'linux','GOARCH'=>'amd64','CGO_ENABLED'=>'0'}.each {|k,val|raise "build identity #{k}" unless settings[k]==val }
 recorded=v.fetch('build_info')
 settings.each {|k,val| raise 'recorded metadata mismatch' unless recorded.include?("build\t#{k}=#{val}\n") }
 File.write(File.join(File.dirname(output),name+'-actual-buildinfo.txt'),raw,mode:'wb',perm:0600)
 parsed[name]={path:path,settings:settings}
end
raise 'empty smoke evidence' unless %w[zeo-version.txt governance-help.txt gh-version.txt].all? {|n| File.size(File.join(receiving,n))>0 }
report={source_commit:source,status:'PASS_INERT_RECEIVING',checksums:checks,sums_sha256:Digest::SHA256.hexdigest(sums),actual_build_metadata:parsed,host_payload_execution:false,scope:'ZIP and binary identity plus equality to independent hosted receiving evidence; no installation or policy activation'}
File.write(output,JSON.pretty_generate(report)+"\n",mode:'wb',perm:0600)
puts JSON.generate(report.reject{|k,_|k==:actual_build_metadata})
