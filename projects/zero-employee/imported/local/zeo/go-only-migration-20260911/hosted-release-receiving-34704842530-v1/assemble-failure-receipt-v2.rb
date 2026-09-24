require 'json'
require 'digest'
# Administrative failure-evidence receipt; never runs source or payload code.
Dir.chdir(File.realpath(File.dirname(__FILE__)))
source = '9801dd4d5ba17e9632d1b5ad9eb33c41b3d417c1'
run = JSON.parse(File.binread('run-final.json'))
jobs = JSON.parse(File.binread('jobs-final.json')).fetch('jobs')
artifacts = JSON.parse(File.binread('artifacts-final.json')).fetch('artifacts')
raise 'run mismatch' unless run.fetch('id') == 34704842530 && run.fetch('head_sha') == source && run.fetch('run_attempt') == 1 && run.fetch('conclusion') == 'failure'
raise 'job mismatch' unless jobs.map { |j| [j.fetch('name'),j.fetch('conclusion')] }.sort == [['build','failure'],['receive','skipped']]
raise 'artifact mismatch' unless artifacts.length == 1 && artifacts[0].fetch('id') == 10301648402 && artifacts[0].fetch('workflow_run').fetch('head_sha') == source
zip = 'artifact-10301648402.zip'
raise 'artifact digest' unless Digest::SHA256.file(zip).hexdigest == artifacts[0].fetch('digest').delete_prefix('sha256:') && File.size(zip) == artifacts[0].fetch('size_in_bytes')
inspection = JSON.parse(File.binread('artifact-10301648402.inspection.json'))
raise 'unexpected artifact member' unless inspection.fetch('members').map { |m| m.fetch('name') } == ['full-gate.log']
gate = File.binread('artifact-10301648402/full-gate.log')
raise 'missing direct failure evidence' unless gate.include?('make verify-go GREEN') && gate.include?('public paths changed without a current-diff release fragment') && gate.include?('[Makefile:109: verify-release-fragment] Error 1')
enumeration = ['build-full.txt','artifact-10301648402/full-gate.log'].map do |path|
 raw = File.binread(path)
 {path:path,bytes:raw.bytesize,lines:raw.lines.count,sha256:Digest::SHA256.hexdigest(raw),successful_package_lines:raw.lines.count { |l| l.match?(/^ok\s/) },no_test_package_lines:raw.lines.count { |l| l.match?(/^\?\s.*\[no test files\]/) },package_failure_lines:raw.lines.select { |l| l.match?(/^FAIL(?:\s|$)|^--- FAIL:/) },explicit_failures:raw.lines.select { |l| l.match?(/Process completed with exit code|public paths changed without|make: \*\*\*/) },error_annotations:raw.lines.select { |l| l.include?('##[error]') },warnings:raw.lines.select { |l| l.include?('##[warning]') || l.include?('DeprecationWarning') }}
end
File.write('log-enumeration-failure-v2.json',JSON.pretty_generate(enumeration)+"\n",mode:'wb',perm:0600)
files = Dir.glob('**/*',File::FNM_DOTMATCH).reject { |p| ['.','..','receiving-failure-receipt-v1.json'].include?(p) }.sort.map do |path|
 st = File.lstat(path)
 raise 'unexpected custody type' unless st.file? || st.directory?
 if st.directory?
  raise 'directory mode' unless st.mode & 0777 == 0700
  next
 end
 raise 'private inert file mode' unless st.mode & 0777 == 0600
 {path:path,bytes:st.size,sha256:Digest::SHA256.file(path).hexdigest,mode:'0600'}
end.compact
receipt = {schema:'zeo.private-hosted-policy-tools-receiving/v1',status:'FAILED_PRODUCER_NO_PAYLOAD',run_id:34704842530,run_attempt:1,source_commit:source,release_base:'4858b648e794e9fb1d6c7f5aa298c9236cccd80a',run_url:run.fetch('html_url'),jobs:jobs,artifacts:artifacts,full_log_enumeration:enumeration,payload_present:false,receiver_executed:false,host_payload_execution:false,diagnosis:'All Go package results passed; current-diff release fragment missing after verify-go; payload assembly never reached',files:files}
File.write('receiving-failure-receipt-v1.json',JSON.pretty_generate(receipt)+"\n",mode:'wb',perm:0600)
files.each { |v| raise 'readback drift' unless File.size(v[:path]) == v[:bytes] && Digest::SHA256.file(v[:path]).hexdigest == v[:sha256] }
puts JSON.generate({status:receipt[:status],files:files.length,receipt_sha256:Digest::SHA256.file('receiving-failure-receipt-v1.json').hexdigest,enumeration:enumeration})
