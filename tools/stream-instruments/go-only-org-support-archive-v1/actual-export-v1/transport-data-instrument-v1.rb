require 'json'
require 'digest'
root='/Users/rodbot/.local/share/zeo/go-only-migration-20260911'
dest=root+'/org-support-export-execution-20260912-v1'
id='a7844fc84e433d9a7a9796bccb70141c0d5eabfe35cf03b2f10015690f35bcd8'
r=JSON.parse(File.read(dest+'/receipt-verified.json'));abort 'not passed' unless r['state']=='PASSED'&&r['exit_code']==0&&r.dig('request','id')==id
log=File.binread(root+'/local-ci/requests/'+id+'/output.log');abort 'log mismatch' unless Digest::SHA256.hexdigest(log)==r['log_digest']&&log.bytesize==r['log_bytes']
File.open(dest+'/worker-full-log-v1.txt',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(log)}
colima='/Users/rodbot/.local/share/zeo/operating-proof-20260909/bin/colima';abort 'colima pin' unless Digest::SHA256.file(colima).hexdigest=='55278419bd4288e4ab11eb30be13f5e655f3886c0979b68e435df910dbc9bbdf'
outer=%q(set -eu; job="$HOME/zeo-ci-jobs/$1"; test -d "$job"; test ! -L "$job"; test "$(cat "$job/outcome")" = 0; sudo -n /bin/bash -c "$2" -- "$job/work/build/org-support-data-export-v1/output")
inner=%q(set -euo pipefail; out="$1"; test -d "$out"; test ! -L "$out"; test "$(realpath "$out")" = "$out"; test "$(find "$out" -mindepth 1 -maxdepth 1 | wc -l)" -eq 3; test -d "$out/repository.git"; test -f "$out/manifest.json"; test -f "$out/COMPLETE"; test ! -e "$out/INCOMPLETE"; test -z "$(find "$out" -type l -print -quit)"; test -z "$(find "$out" ! -type f ! -type d -print -quit)"; test "$(sha256sum "$out/manifest.json" | cut -d ' ' -f1)" = bab2da104c0287839298513562a508700c90997c52d1af989040ed73bec638a9; test "$(cat "$out/COMPLETE")" = bab2da104c0287839298513562a508700c90997c52d1af989040ed73bec638a9; tar --format=ustar --sort=name --owner=0 --group=0 --numeric-owner -czf - -C "$out" repository.git manifest.json COMPLETE | head -c 67108865)
argv=['--profile','zeoci','ssh','--','sh','-c',outer,'--',id,inner]
File.open(dest+'/transport-invocation-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate({'binary'=>colima,'argv'=>argv})+"\n")}
env={'HOME'=>'/Users/rodbot','PATH'=>'/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin','LC_ALL'=>'C'}
out=File.open(dest+'/export-envelope.tar.gz',File::WRONLY|File::CREAT|File::EXCL,0600);err=File.open(dest+'/transport-v1.stderr',File::WRONLY|File::CREAT|File::EXCL,0600)
pid=Process.spawn(env,colima,*argv,out:out,err:err,unsetenv_others:true);Process.wait(pid);status=$?.exitstatus;out.close;err.close
abort 'transport failed' unless status==0
p=dest+'/export-envelope.tar.gz';abort 'transport bound' unless File.size(p)<67108865
m={'schema'=>'zeo.org-support-export-transport/v1','bytes'=>File.size(p),'sha256'=>Digest::SHA256.file(p).hexdigest,'exit_code'=>status,'allowlist'=>['repository.git/**','manifest.json','COMPLETE'],'status'=>'RECEIVED_PENDING_STRICT_EXTRACTION'}
File.open(dest+'/transport-metadata-v1.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(m)+"\n")}
puts JSON.pretty_generate(m)
