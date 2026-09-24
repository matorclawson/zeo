require 'json'
require 'digest'
# Administrative evidence assembly only; no received program is executed.
source = '117e8972a1cd5270ac757191d34d3ba8a81e9b83'
run_id = 34706683883
root = File.realpath(File.dirname(__FILE__))
Dir.chdir(root)
read_json = ->(path) { JSON.parse(File.binread(path)) }
run = read_json.call('run-final.json')
jobs = read_json.call('jobs-final.json').fetch('jobs')
artifacts = read_json.call('artifacts-final.json').fetch('artifacts')
raise 'run identity/result' unless run.fetch('id') == run_id && run.fetch('head_sha') == source && run.fetch('run_attempt') == 1 && run.fetch('status') == 'completed' && run.fetch('conclusion') == 'success' && run.fetch('repository').fetch('full_name') == 'rodriveracom/zero-employee'
raise 'jobs' unless jobs.map { |j| j.fetch('name') }.sort == %w[build receive] && jobs.all? { |j| j.fetch('status') == 'completed' && j.fetch('conclusion') == 'success' && j.fetch('steps').all? { |s| s.fetch('conclusion') == 'success' } }
names = ["ci-policy-tools-#{run_id}-1", "ci-policy-tools-build-evidence-#{run_id}-1", "ci-policy-tools-receiving-#{run_id}-1"]
raise 'artifacts' unless artifacts.map { |a| a.fetch('name') }.sort == names.sort && artifacts.all? { |a| a.fetch('expired') == false && a.fetch('workflow_run').fetch('id') == run_id && a.fetch('workflow_run').fetch('head_sha') == source }
evidence = artifacts.find { |a| a.fetch('name').include?('build-evidence') }
gate = "artifact-#{evidence.fetch('id')}/full-gate.log"
enumeration = ['build-full.txt', 'receive-full.txt', gate].map do |path|
  raw = File.binread(path)
  {file:path, bytes:raw.bytesize, lines:raw.lines.count, sha256:Digest::SHA256.hexdigest(raw), explicit_exit_lines:raw.lines.select { |line| line.match?(/Process completed with exit code|process exited with|^FAIL(?:\s|$)|^--- FAIL:/) }, error_annotations:raw.lines.select { |line| line.include?('##[error]') }, warnings:raw.lines.select { |line| line.include?('##[warning]') || line.include?('DeprecationWarning') }, successful_package_lines:raw.lines.count { |line| line.match?(/^ok\s/) }, no_test_package_lines:raw.lines.count { |line| line.match?(/^\?\s.*\[no test files\]/) }, host_safety_lines:raw.lines.count { |line| line.include?('host-safety') }}
end
raise 'logged failure' unless enumeration.all? { |e| e[:explicit_exit_lines].empty? && e[:error_annotations].empty? }
File.write('log-enumeration-v1.json', JSON.pretty_generate(enumeration)+"\n", mode:'wb', perm:0600)
payload = read_json.call('payload-verification-v1.json')
raise 'payload result' unless payload.fetch('source_commit') == source && payload.fetch('status') == 'PASS_INERT_RECEIVING' && payload.fetch('host_payload_execution') == false
files = Dir.glob('**/*', File::FNM_DOTMATCH).reject { |p| ['.', '..'].include?(p) || p == 'receiving-receipt-v1.json' }.sort.map do |path|
  st = File.lstat(path)
  raise 'custody link or special file' unless st.directory? || st.file?
  if st.directory?
    raise 'directory mode' unless st.mode & 0777 == 0700
    next
  end
  raise 'inert private mode' unless st.mode & 0777 == 0600
  {path:path, bytes:st.size, sha256:Digest::SHA256.file(path).hexdigest, mode:'0600'}
end.compact
receipt = {schema:'zeo.private-hosted-policy-tools-receiving/v1', status:'PASS', run_id:run_id, run_attempt:1, source_commit:source, source_branch:run.fetch('head_branch'), run_url:run.fetch('html_url'), jobs:jobs.map { |j| j.select { |k,_| %w[id name conclusion started_at completed_at].include?(k) } }, artifacts:artifacts, payload_verification:payload, full_log_enumeration:enumeration, limits:['Exact Linux amd64 source and hosted version/help receiving only', 'No host payload execution, installation, mirror upload, policy activation or Darwin/Swift qualification'], files:files}
File.write('receiving-receipt-v1.json', JSON.pretty_generate(receipt)+"\n", mode:'wb', perm:0600)
files.each { |v| raise 'readback drift' unless File.size(v[:path]) == v[:bytes] && Digest::SHA256.file(v[:path]).hexdigest == v[:sha256] }
puts JSON.generate({status:'PASS', files:files.length, receipt_sha256:Digest::SHA256.file('receiving-receipt-v1.json').hexdigest, jobs:receipt[:jobs]})
