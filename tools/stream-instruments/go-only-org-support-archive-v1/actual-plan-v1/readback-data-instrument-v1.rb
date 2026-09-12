require 'json'
require 'digest'
ROOT='/Users/rodbot/.local/share/zeo/go-only-migration-20260911'
DEST=ROOT+'/org-support-plan-execution-20260912-v1'
ID='2ab761ef81c11de72f277d0bf39a9545f8a1e1cba2fdcce8a0d6ba490bf25d1e'
COLIMA='/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima'
abort 'Colima changed' unless Digest::SHA256.file(COLIMA).hexdigest=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
receipt=JSON.parse(File.read(DEST+'/receipt-verified-v2.json'))
abort 'not passed' unless receipt['state']=='PASSED'&&receipt['exit_code']==0&&receipt.dig('request','id')==ID
log=File.binread(ROOT+'/local-ci/requests/'+ID+'/output.log')
abort 'log mismatch' unless log.bytesize==receipt['log_bytes']&&Digest::SHA256.hexdigest(log)==receipt['log_digest']
File.open(DEST+'/worker-full-log-v1.txt',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(log)}
env={'HOME'=>'/Users/rodbot','PATH'=>'/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin','LC_ALL'=>'C'}
outer=%q(set -eu; job="$HOME/zeo-ci-jobs/$1"; test -d "$job"; test ! -L "$job"; test "$(cat "$job/outcome")" = 0; sudo -n /bin/sh -c "$2" -- "$job/work/build/org-support-data-plan-v1/$3")
rows=[['manifest.json','manifest.json',1496203,'bab2da104c0287839298513562a508700c90997c52d1af989040ed73bec638a9','600'],['org-support-archive','org-support-archive.inert',4589322,'f0aa5ce8ef357f1208a20c9f2b6b44abf1650b499629038a1c4c40d3e79e1756','700']]
index=rows.map do |guest,name,size,sha,mode|
 inner=%q(set -eu; f="$1"; test -f "$f"; test ! -L "$f"; test "$(realpath "$f")" = "$f"; exec 3< "$f"; test "$(stat -Lc %a:%u:%g:%s /proc/self/fd/3)" = )+mode+':65534:65534:'+size.to_s+%q(; test "$(sha256sum /proc/self/fd/3 | cut -d " " -f1)" = )+sha+'; head -c '+(size+1).to_s+' <&3'
 argv=['--profile','zeoci','ssh','--','sh','-c',outer,'--',ID,inner,guest]
 File.open(DEST+'/'+name+'-readback-invocation-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate({'binary'=>COLIMA,'binary_sha256'=>'55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf','argv'=>argv})+"\n")}
 stdout=File.open(DEST+'/'+name,File::WRONLY|File::CREAT|File::EXCL,0600);stderr=File.open(DEST+'/'+name+'-readback-v1.stderr',File::WRONLY|File::CREAT|File::EXCL,0600)
 pid=Process.spawn(env,COLIMA,*argv,out:stdout,err:stderr,unsetenv_others:true);Process.wait(pid);status=$?.exitstatus;stdout.close;stderr.close
 abort 'receiving failed '+name unless status==0
 b=File.binread(DEST+'/'+name);abort 'received artifact mismatch' unless b.bytesize==size&&Digest::SHA256.hexdigest(b)==sha
 st=File.lstat(DEST+'/'+name);abort 'not inert regular file' unless st.file?&&(st.mode&0777)==0600
 {'path'=>DEST+'/'+name,'bytes'=>size,'sha256'=>sha,'mode'=>'0600','guest_mode'=>mode,'exit_code'=>status}
end
manifest=JSON.parse(File.read(DEST+'/manifest.json'))
abort 'manifest tool/spec/source mismatch' unless manifest['instrument_sha256']==rows[1][3]&&manifest['specification_sha256']=='f603217c87d2c39d6862ff5de52ac759bfa65390a67907aa08306bb700a1cb3b'&&manifest['source_commit']=='b9c19fb738a0cafb9237b424dd151e52a084805d'&&manifest['files'].length==81
result={'schema'=>'zeo.org-support-actual-plan-receiving/v1','status'=>'PLAN_RECEIVED_PENDING_INDEPENDENT_MANIFEST_REVIEW','request_id'=>ID,'receipt_log_sha256'=>receipt['log_digest'],'log_bytes'=>receipt['log_bytes'],'manifest_sha256'=>rows[0][3],'manifest_bytes'=>rows[0][2],'output_objects'=>manifest['output_objects'].length,'preserved_refs'=>manifest['preserved_refs'].length,'added_ref'=>manifest['added_ref'],'artifacts'=>index,'candidate_host_execution'=>false,'export_executed'=>false,'remote_effects'=>false}
File.open(DEST+'/receiving-summary-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(result)+"\n")}
puts JSON.generate(result)
