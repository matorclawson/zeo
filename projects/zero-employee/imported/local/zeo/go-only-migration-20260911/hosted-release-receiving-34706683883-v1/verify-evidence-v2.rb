require 'json'
require 'digest'
require 'open3'
Dir.chdir(File.realpath(File.dirname(__FILE__)))
def capture(*args)
 s,status=Open3.capture2e(*args)
 raise 'inert data command failed' unless status.success?
 s.b
end
zip='run-logs.zip'
crc=capture('/usr/bin/unzip','-t',zip)
names=capture('/usr/bin/unzip','-Z1',zip).lines.map(&:chomp)
raise 'log member set' unless names.length==19 && names.uniq==names && names.all?{|n| !n.start_with?('/') && !n.split('/').include?('..')}
{'1_build.txt'=>'build-full.txt','0_receive.txt'=>'receive-full.txt'}.each do |member,path|
 raise 'full log mismatch' unless capture('/usr/bin/unzip','-p',zip,member)==File.binread(path)
end
members=names.map { |n| b=capture('/usr/bin/unzip','-p',zip,n); {name:n,bytes:b.bytesize,sha256:Digest::SHA256.hexdigest(b)} }
payload='artifact-10302411223'; evidence='artifact-10301797370'; receiving='artifact-10301807313'
raise 'repack provenance drift' unless JSON.parse(File.binread(evidence+'/repack.json'))==JSON.parse(File.binread(payload+'/provenance.json'))
raise 'exact build evidence' unless Dir.children(evidence).sort==%w[SOURCE_COMMIT full-gate.log payload-manifest.sha256 producer-smoke.log repack.json]
raise 'exact receiver evidence' unless Dir.children(receiving).sort==%w[SHA256SUMS gh-version.txt governance-help.txt provenance.json zeo-version.txt]
expected="zeo 0.13.0 (Go; 117e8972a1cd5270ac757191d34d3ba8a81e9b83)\n"
raise 'received version' unless File.binread(receiving+'/zeo-version.txt')==expected
%w[zeo-version.txt governance-help.txt gh-version.txt].each { |n| raise 'producer receiver smoke inequality' unless File.binread(evidence+'/producer-smoke.log').include?(File.binread(receiving+'/'+n)) }
%w[zeo zeo-org-governance].each { |n| raise 'exact compiler' unless File.binread(n+'-actual-buildinfo.txt').lines.first.end_with?(": go1.27.0\n") }
gate=File.binread(evidence+'/full-gate.log')
body=File.binread('build-full.txt').lines.map{|l|l.sub(/\A\d{4}-\d\d-\d\dT\S+Z /,'')}.join
raise 'full gate log differs from job output' unless body.include?(gate)
report={run_id:34706683883,source:'117e8972a1cd5270ac757191d34d3ba8a81e9b83',zip_sha256:Digest::SHA256.file(zip).hexdigest,zip_bytes:File.size(zip),crc_test:crc,log_members:members,full_job_logs_equal:true,gate_equal:true,repack_equal:true,producer_receiver_smoke_equal:true,successful_packages:gate.lines.count{|l|l.match?(/^ok\s/)},no_test_packages:gate.lines.count{|l|l.match?(/^\?\s/)},advisories:gate.lines.count{|l|l.start_with?('ADVISORY ')},host_candidate_execution:false}
File.open('evidence-verification-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(report)+"\n")}
puts JSON.generate(report.reject{|k,_|[:log_members,:crc_test].include?(k)})
