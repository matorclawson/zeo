require 'json'
require 'digest'
require 'shellwords'
root=File.realpath(File.dirname(__FILE__));Dir.chdir(root)
source='fdd4b87a8f882f2402f6b58795f4bb247101c43f';merge='f2f806518db73bfb2ad2101532c03c5bac4dbff1'
read=->(p){File.binread(p)};json=->(p){JSON.parse(read.call(p))}
unit=json.call('unit-run.json');kernel=json.call('kernel-run.json')
[[unit,34716042388],[kernel,34716042409]].each{|r,id|raise 'run identity' unless r['id']==id && r['head_sha']==source && r['run_attempt']==1 && r['conclusion']=='success' && r['repository']['id']==1328057021}
jobs=[json.call('unit-jobs.json')['jobs'].find{|j|j['id']==103613344628},json.call('kernel-jobs.json')['jobs'].find{|j|j['id']==103613344608}]
raise 'job identity' unless jobs.all?{|j|j && j['conclusion']=='success' && j['steps'].all?{|s|s['conclusion']=='success'}}
m=json.call('merge-commit.json');raise 'merge binding' unless m['sha']==merge && m['tree']['sha']=='f821769dd9735222ef8ced61ac1482b0a3326ef3' && m['parents'].map{|p|p['sha']}==['07238c919d865e40e75d1f55e5b308ebe81066f8',source]
a=json.call('artifact.metadata.json');raise 'artifact identity' unless a['id']==10304633778 && a['workflow_run']['id']==34716042409 && a['workflow_run']['head_sha']==source && a['name']=="native-kernel-courier-#{source}-34716042409-1" && !a['expired']
files=Dir.children('extracted').sort;raise 'artifact inventory' unless files.length==44 && files.all?{|n|File.lstat('extracted/'+n).file?}
seen=[]
read.call('extracted/evidence.sha256').lines.each do |line|
 x=/\A([0-9a-f]{64})  \.\/([a-z0-9.-]+)\n\z/.match(line);raise 'digest row' unless x && !seen.include?(x[2]);seen<<x[2]
 raise 'embedded digest mismatch' unless Digest::SHA256.file('extracted/'+x[2]).hexdigest==x[1]
end
raise 'digest coverage' unless seen.sort==files.reject{|n|n=='evidence.sha256'}
%w[qualification tests final-evidence].each{|n|raise 'phase exit' unless read.call('extracted/'+n+'.exit')=="0\n"}
%w[source-before.sha source-after.sha].each{|n|raise 'source SHA' unless read.call('extracted/'+n)==source+"\n"}
%w[source-before.status source-after.status source-after.diff final-evidence.log].each{|n|raise 'source changed' unless read.call('extracted/'+n).empty?}
raise 'go version' unless read.call('extracted/go-version.txt')=="go version go1.27.0 darwin/arm64\n"
{'source-inputs.sha256'=>{'.github/workflows/runtime-native.yml'=>'kernel-source.yml','go.mod'=>'source-go.mod','go.sum'=>'source-go.sum'},'lockfiles-after.sha256'=>{'go.mod'=>'source-go.mod','go.sum'=>'source-go.sum'}}.each do |p,mapping|
 rows=read.call('extracted/'+p).lines.map{|l|l.chomp.split('  ',2)};raise 'source set' unless rows.map(&:last).sort==mapping.keys.sort
 rows.each{|sha,n|raise 'source input digest' unless Digest::SHA256.file(mapping.fetch(n)).hexdigest==sha}
end
workflow=read.call('kernel-executed-workflow.yml');driver=read.call('extracted/test-driver.log')
cases=[]
workflow.scan(/^          run_selected ([a-z-]+) (\S+) \\\n((?:            Test[^\n]+\n)+)/).each do |label,pkg,tail|
 names=tail.scan(/\bTest\w+/);raise 'selected test list' unless read.call('extracted/'+label+'.tests').lines.map(&:chomp)==names
 args=Shellwords.split(read.call('extracted/'+label+'.command'))
 raise 'command vector' unless args==['go','test','-count=1','-v','-timeout=3m',pkg,'-run','^('+names.join('|')+')$']
 raise 'test or tee exit' unless read.call('extracted/'+label+'.exit')=="command_exit=0\nlog_exit=0\n"
 log=read.call('extracted/'+label+'.log')
 raise 'driver does not contain whole log' unless driver.include?(log)
 runs=log.scan(/^=== RUN   (\S+)$/).flatten;passes=log.scan(/^\s*--- PASS: (\S+) \(/).flatten
 raise 'run pass mismatch' unless runs.sort==passes.sort && runs.uniq==runs
 raise 'top level test set' unless passes.reject{|n|n.include?('/')}.sort==names.sort
 raise 'failure or skip' if log.match?(/--- (FAIL|SKIP):|^FAIL\b|^panic:|^fatal error:/)
 cases<<{label:label,package:pkg,selected:names,all_test_results:passes.map{|n|{name:n,result:'PASS'}},top_level_count:names.length,subtest_count:passes.length-names.length}
end
raise 'group set' unless cases.map{|v|v[:label]}==%w[processidentity service-peer courier-guard courier-send courier-classify]
raise 'top test count' unless cases.sum{|v|v[:top_level_count]}==44
%w[modules modules-verify].each{|n|raise 'module exit' unless read.call('extracted/'+n+'.exit')=="command_exit=0\nlog_exit=0\n"}
raise 'modules verified' unless read.call('extracted/modules-verify.log')=="all modules verified\n"
logs=%w[unit-full.log kernel-full.log]+Dir.glob('extracted/*.log')
enumeration=logs.map do |p|
 b=read.call(p);lines=b.lines.map{|l|l.sub(/\A(?:\xEF\xBB\xBF)?\d{4}-\d\d-\d\dT\S+Z /n,'')}
 bad=lines.select{|l|l.match?(/##\[error\]|Process completed with exit code|^\s*--- (?:FAIL|SKIP):|^FAIL\b|^panic:|^fatal error:/)}
 raise 'actual failure or skip' unless bad.empty?
 {path:p,bytes:b.bytesize,lines:lines.length,sha256:Digest::SHA256.hexdigest(b),failures_or_skips:bad,cleanup_lines:lines.select{|l|l.match?(/Post job cleanup|Cleaning up orphan|LAUNCHD_RESTART/)},warnings:lines.select{|l|l.match?(/##\[warning\]|DeprecationWarning/)}}
end
unitlog=read.call('unit-full.log');raise 'launchd pass or source' unless unitlog.include?('LAUNCHD_BINARY source='+merge+' sha256=04b483509a2624eb9af0f4530c7f27a15ebed2e0cb1089212e191cd44d38608c') && unitlog.include?('--- PASS: TestRealLaunchdSmoke (10.36s)')
report={schema:'zeo.private-native-hosted-receiving/v1',status:'PASS_BOUNDED_HOSTED',source_head:source,unit_actual_source:merge,merge_tree:'f821769dd9735222ef8ced61ac1482b0a3326ef3',merge_tree_equal_to_head:true,kernel_actual_source:source,kernel_workflow_source:merge,artifact:a,artifact_files:44,embedded_digests:43,jobs:jobs,test_groups:cases,top_level_kernel_pass:44,subtest_kernel_pass:cases.sum{|v|v[:subtest_count]},kernel_independent_cases:43,kernel_child_helper:'TestProcessPeerChild',unit_tests:[{name:'TestRealLaunchdSmoke',result:'PASS'}],log_enumeration:enumeration,limits:['Hosted mechanical evidence only; no protected custody G13','Unit launchd source is PR merge with identical tree, not exact head commit identity','No host candidate execution','Cleanup registration absence checked by smoke test; deferred filesystem cleanup errors ignored, no independent post-job census']}
File.open('verification-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(report)+"\n")}
puts JSON.generate(report.slice(:status,:artifact_files,:embedded_digests,:top_level_kernel_pass,:subtest_kernel_pass,:kernel_independent_cases))
