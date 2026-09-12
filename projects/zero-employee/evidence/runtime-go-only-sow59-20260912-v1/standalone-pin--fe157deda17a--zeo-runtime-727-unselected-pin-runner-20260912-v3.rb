# PREPARED ONLY; exact unselected pin apply requires separate Principal admission.
require "json"
require "digest"
require "time"
raise "no arguments" unless ARGV.empty?
File.umask(0077)
ROOT="/Users/rodbot/.local/share/zeo/go-only-migration-20260911/runtime-727-pin-install-20260912-v1"
PIN_ROOT="/Users/rodbot/.local/lib/zeo-go-only-20260912-v1"
PROPOSAL="/tmp/zeo-runtime-727-unselected-pin-proposal-20260912-v3.json"
PROPOSAL_SHA="2dd4bf379e53e9123845cdbb7534714d88dc52817c24ea8ad51ed85fb1f09719"

def stamp(st)
  [st.dev,st.ino,st.size,st.uid,st.mode,st.mtime,st.ctime]
end
def digest_io(f)
  f.rewind
  sum=Digest::SHA256.new
  total=0
  while (part=f.read(1<<20))
    total+=part.bytesize
    raise 'digest read exceeded40MB bound' if total>40000000
    sum.update(part)
  end
  f.rewind
  sum.hexdigest
end
def pinned_file(path,sha,mode=0600)
  f=File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK)
  before=f.stat
  raise 'unsafe pinned file' unless before.file? && before.uid==Process.uid && (before.mode&0777)==mode && before.size<=40000000
  raise 'pinned digest mismatch' unless digest_io(f)==sha
  linked=File.lstat(path)
  raise 'pinned file changed while read' unless stamp(before)==stamp(f.stat) && linked.file? && !linked.symlink? && [linked.dev,linked.ino]==[before.dev,before.ino]
  [f,before]
rescue Exception
  f.close if f && !f.closed?
  raise
end
def private_ancestry(path)
  loop do
    st=File.lstat(path)
    raise 'unsafe private ancestry' unless st.directory? && !st.symlink? && [0,Process.uid].include?(st.uid) && (st.mode&0022)==0
    break if path=='/'
    path=File.dirname(path)
  end
end
def write_new(path,data)
  File.open(path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600){|f|f.write(data);f.flush;f.fsync}
end
def json_new(path,value)
  write_new(path,JSON.pretty_generate(value)+"\n")
end
def monotonic
  Process.clock_gettime(Process::CLOCK_MONOTONIC)
end
def stop_owned_group(pid)
  # The caller never reaps this leader before this function: its PID cannot
  # be reused. Only the new process group created by our spawn is eligible.
  raise 'owned leader changed process group' unless Process.getpgid(pid)==pid
  begin; Process.kill('TERM',-pid); rescue Errno::ESRCH; end
  sleep 2
  begin; Process.kill('KILL',-pid); rescue Errno::ESRCH; end
rescue Errno::ESRCH
  # A missing owned process/group needs no signal. Never substitute another PID.
end
def run_exact(argv,env,cwd,stdout_path,stderr_path,deadline)
  raise 'operation deadline exhausted' if monotonic>=deadline
  stdout=File.open(stdout_path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600)
  stderr=File.open(stderr_path,File::WRONLY|File::CREAT|File::EXCL|File::NOFOLLOW,0600)
  out_read,out_write=IO.pipe
  err_read,err_write=IO.pipe
  pid=nil;status=nil;problem=nil;reaped=false
  counts={out_read=>0,err_read=>0};sinks={out_read=>stdout,err_read=>stderr}
  begin
    pid=Process.spawn(env,*argv,in:File::NULL,out:out_write,err:err_write,
      pgroup:true,close_others:true,unsetenv_others:true,chdir:cwd)
    out_write.close;err_write.close
    streams=[out_read,err_read]
    until streams.empty?
      raise 'operation timed out' if monotonic>=deadline
      ready=IO.select(streams,nil,nil,[0.2,[deadline-monotonic,0].max].min)
      next unless ready
      ready[0].each do |io|
        begin
          data=io.read_nonblock(65536)
          capacity=(2<<20)-counts[io]
          counts[io]+=data.bytesize
          sinks.fetch(io).write(data.byteslice(0,[capacity,0].max)) if capacity>0
          raise 'output exceeded 2MiB bound' if counts[io]>(2<<20)
        rescue IO::WaitReadable
        rescue EOFError
          streams.delete(io)
        end
      end
    end
    loop do
      raise 'operation timed out before wait' if monotonic>=deadline
      found=Process.waitpid2(pid,Process::WNOHANG)
      if found
        status=found[1];reaped=true
        raise 'operation completed after deadline' if monotonic>=deadline
        break
      end
      raise 'operation timed out after pipe close' if monotonic>=deadline
      sleep 0.05
    end
  rescue Exception => e
    problem=e.class.name+': '+e.message
  ensure
    if pid && !reaped
      begin
        stop_owned_group(pid)
      rescue Exception => e
        problem=[problem,e.class.name+': '+e.message].compact.join('; ')
      end
      # Bounded drain after the two-second TERM/KILL cleanup. No retry or
      # broad process search. An escaped pipe holder cannot block this runner.
      cleanup_deadline=monotonic+3
      remaining=[out_read,err_read].reject(&:closed?)
      while !remaining.empty? && monotonic<cleanup_deadline
        ready=IO.select(remaining,nil,nil,0.1)
        next unless ready
        ready[0].each do |io|
          begin
            data=io.read_nonblock(65536)
            space=(2<<20)-counts[io]
            sinks.fetch(io).write(data.byteslice(0,[space,0].max)) if space>0
            counts[io]+=data.bytesize
          rescue IO::WaitReadable
          rescue EOFError
            remaining.delete(io)
          end
        end
      end
      found=Process.waitpid2(pid,Process::WNOHANG)
      if found;status=found[1];reaped=true;end
      problem=[problem,'owned leader not reaped after bounded cleanup'].compact.join('; ') unless reaped
    end
    [out_read,out_write,err_read,err_write].each{|io|io.close unless io.closed?}
    [stdout,stderr].each{|f|f.flush;f.fsync;f.close}
  end
  {argv:argv,pid:pid,exit_code:status&.exitstatus,signal:status&.termsig,
   error:problem,logs_truncated:counts.values.any?{|n|n>(2<<20)},stdout_bytes:File.size(stdout_path),stderr_bytes:File.size(stderr_path),
   stdout_sha256:Digest::SHA256.file(stdout_path).hexdigest,
   stderr_sha256:Digest::SHA256.file(stderr_path).hexdigest,
   completed_at:Time.now.utc.iso8601}
end


def pinned_system_tool(path, sha)
  private_ancestry(File.dirname(path))
  f=File.open(path,File::RDONLY|File::NOFOLLOW|File::NONBLOCK)
  st=f.stat
  raise "unsafe system tool" unless st.file? && st.uid==0 && (st.mode&07777)==0755 && st.size<=40000000
  raise "system tool digest mismatch" unless digest_io(f)==sha
  link=File.lstat(path)
  raise "system tool identity changed" unless stamp(st)==stamp(f.stat) && link.file? && !link.symlink? && [link.dev,link.ino]==[st.dev,st.ino]
  [f,st]
rescue Exception
  f.close if f && !f.closed?
  raise
end

def recheck_pin(path,f,st,sha)
  before=f.stat
  link=File.lstat(path)
  raise "pinned descriptor changed" unless stamp(st)==stamp(before)
  raise "pinned path changed" unless link.file? && !link.symlink? && [link.dev,link.ino]==[st.dev,st.ino]
  raise "pinned bytes changed" unless digest_io(f)==sha && stamp(st)==stamp(f.stat)
end


class UniqueJSON < Hash
  def []=(key,value)
    raise 'duplicate JSON key' if key?(key)
    super
  end
end
def parsed(bytes)
  JSON.parse(bytes,object_class:UniqueJSON,max_nesting:64)
end
def selector_snapshot(path)
  st=File.lstat(path)
  value={'path'=>path,'type'=>st.ftype,'uid'=>st.uid,'gid'=>st.gid,'mode'=>st.mode&07777,
    'dev'=>st.dev,'ino'=>st.ino,'size'=>st.size,'mtime_ns'=>(st.mtime.to_r*1000000000).to_i,
    'ctime_ns'=>(st.ctime.to_r*1000000000).to_i}
  value['target']=File.readlink(path) if st.symlink?
  value['sha256']=Digest::SHA256.file(path).hexdigest if st.file?
  raise 'unexpected selector type' unless st.file? || st.symlink?
  value
end
def exact_directory(path,names)
  private_ancestry(path)
  st=File.lstat(path)
  raise 'installed directory custody' unless st.directory? && st.uid==Process.uid && (st.mode&07777)==0700
  raise 'installed directory inventory' unless Dir.children(path).sort==names.sort
end

held=[];pins=[];created=false;calls=[]
result={state:'PREPARING',started_at:Time.now.utc.iso8601,bootstrap_mode_changed:false,
  bootstrap_attempted:false,runtime_executed:false,selected:false,automatic_retry:false}
Signal.trap('INT'){raise Interrupt,'operator interruption'}
Signal.trap('TERM'){raise Interrupt,'runner termination requested'}
begin
  proposal,proposal_st=pinned_file(PROPOSAL,PROPOSAL_SHA);held<<proposal
  p=parsed(proposal.read);pins<<[PROPOSAL,proposal,proposal_st,PROPOSAL_SHA]
  raise 'wrong source/root' unless p['source']=='727ac7cb32e70bfea4220a7c90a38fa6f324ae2c' && p['evidence_root']==ROOT && p['pin_root']==PIN_ROOT
  [ROOT,PIN_ROOT].each{|path|raise 'existing operation or pin requires reconciliation' if File.exist?(path)||File.symlink?(path)}
  private_ancestry(File.dirname(ROOT));private_ancestry(File.dirname(PIN_ROOT))
  %w[signing_result signed_artifact signing_record].each{|key|v=p[key];raise 'unbound final runtime path' unless v.is_a?(String) && v.start_with?('/')}
  %w[signed_sha256 signing_record_sha256 signing_result_sha256].each{|key|v=p[key];raise 'unbound final runtime digest' unless v.is_a?(String) && /\A[0-9a-f]{64}\z/.match?(v)}
  raise 'unbound literal apply argv' unless p['argv'].is_a?(Array) && p['argv'].all?{|x|x.is_a?(String)}
  raise 'unbound target version' unless p['received_manifest']['version'].is_a?(String) && !p['received_manifest']['version'].empty?
  boot=p.fetch('bootstrap');received=boot.fetch('receiving')
  names=received['expected_members']
  raise 'unbound finite receiving scope' unless names.is_a?(Array) && (1..100).cover?(names.length) && names.uniq==names && names.all?{|n|n.is_a?(String) && !n.empty? && n.split('/').none?{|c|c.empty? || c=='.' || c=='..'} && !n.start_with?('/') && !n.include?("\0")}
  raise 'wrong corrected bootstrap source' unless boot['source']=='727ac7cb32e70bfea4220a7c90a38fa6f324ae2c' && boot['qualification_request']=='53545340f7441a44be52c82d7d6ccce10915e669548b5d7a9a8c8a0bf8e66d98'
  %w[path sidecar].each{|key|v=boot[key];raise 'unbound bootstrap path' unless v.is_a?(String) && v.start_with?('/')}
  %w[sha256 sidecar_sha256].each{|key|v=boot[key];raise 'unbound bootstrap digest' unless v.is_a?(String) && /\A[0-9a-f]{64}\z/.match?(v)}
  %w[root index manifest receipt log].each{|key|v=received[key];raise 'unbound receiving path' unless v.is_a?(String) && v.start_with?('/')}
  %w[index_sha256 manifest_sha256 receipt_sha256 log_sha256].each{|key|v=received[key];raise 'unbound receiving digest' unless v.is_a?(String) && /\A[0-9a-f]{64}\z/.match?(v)}
  raise 'bootstrap path not exact received member' unless boot['path']==received['root']+'/zeo-bootstrap' && boot['sidecar']==received['root']+'/build-metadata/zeo-bootstrap.txt' && received['manifest']==received['root']+'/build-manifest.json'
  gate=p.fetch('standalone_notarization_observation')
  raise 'actual notarization observation digest still unbound' unless gate['result_sha256'].is_a?(String) && /\A[0-9a-f]{64}\z/.match?(gate['result_sha256'])
  loaded={}
  [['signing-record',p['signing_record'],p['signing_record_sha256']],
   ['signing-result',p['signing_result'],p['signing_result_sha256']],
   ['notary-result',p['notarization']['result'],p['notarization']['result_sha256']],
   ['notary-log',p['notarization']['log'],p['notarization']['log_sha256']],
   ['gatekeeper',gate['result'],gate['result_sha256']],
   ['selectors',p['selectors']['path'],p['selectors']['sha256']],
   ['installer-held',p['preserved_installer_attempt']['path'],p['preserved_installer_attempt']['sha256']],
   ['members',p['received_member_index']['path'],p['received_member_index']['sha256']]].each do |label,path,sha|
    private_ancestry(File.dirname(path)) unless label=='selectors'
    f,st=pinned_file(path,sha,0600);held<<f;pins<<[path,f,st,sha];loaded[label]=parsed(f.read)
  end
  record=loaded.fetch('signing-record');signing=loaded.fetch('signing-result')
  prior_installer=loaded.fetch('installer-held')
  raise 'original Installer failure/mode evidence changed' unless p['preserved_installer_attempt']['sha256']==p['original_held_sha256'] && prior_installer['state']=='HELD' && prior_installer['helper_mode_changed']==true && prior_installer['stage_attempted']==true && prior_installer.fetch('calls').length==1 && prior_installer['calls'][0]['exit_code']==1
  note=p.fetch('notarization');notary=loaded.fetch('notary-result');log=loaded.fetch('notary-log');assessment=loaded.fetch('gatekeeper')
  raise 'signing source mismatch' unless record['binary_source_commit']==p['source'] && record['input_sha256']==p['received_manifest']['unsigned_runtime_sha256'] && record['output_sha256']==p['signed_sha256'] && record['output_path']==p['signed_artifact'] && record['team_identifier']=='4CY8NU24K8' && record['identifier']=='com.zeroemployeeorg.zero-employee.zeo'
  raise 'signing result incomplete' unless signing['state']=='SIGNED_NATIVE_READBACK_PASS' && signing['source']==p['source'] && signing['original_result_sha256']==p['original_held_sha256'] && signing.fetch('calls').length==27 && signing['calls'].all?{|c|c['exit_code']==0 && c['error'].nil? && c['signal'].nil? && c['logs_truncated']==false}
  observed=signing.fetch('observations').select{|o|o['name']=='zeo'}
  raise 'runtime signed native observation mismatch' unless observed.length==1 && observed[0]['signed_path']==p['signed_artifact'] && observed[0]['signed_sha256']==p['signed_sha256'] && observed[0]['unsigned_sha256']==record['input_sha256'] && observed[0]['cdhash']==note['cdhash'] && observed[0]['identifier']==record['identifier']
  raise 'notary source mismatch' unless notary['state']=='ACCEPTED_BINDINGS_VERIFIED_REVIEW_REQUIRED' && notary['source']==p['source'] && notary['signed_sha256']==p['signed_sha256'] && notary['submission_id']==note['submission_id'] && notary['archive_sha256']==note['archive_sha256'] && notary['notary_log_sha256']==note['log_sha256']
  ticket={'path'=>note['archive_name']+'/zeo','digestAlgorithm'=>'SHA-256','cdhash'=>note['cdhash'],'arch'=>'arm64'}
  raise 'notary ticket mismatch' unless log['status']=='Accepted' && log['statusCode']==0 && log['jobId']==note['submission_id'] && log['sha256']==note['archive_sha256'] && log['ticketContents']==[ticket] && log['issues'].nil?
  raise 'actual standalone notarization not qualified' unless assessment['state']=='NOTARIZATION_REQUIREMENT_EXIT_ZERO_REVIEW_REQUIRED' && assessment['source']==p['source'] && assessment['signed_sha256']==p['signed_sha256'] && assessment['notarization_requirement_observed']==true && assessment['verification_exit_code']==0 && assessment['online_ticket_check_requested']==true && assessment['notarization_submission_id']==note['submission_id'] && assessment['notarization_result_sha256']==note['result_sha256'] && assessment['notarization_log_sha256']==note['log_sha256']
  expected_check=['/usr/bin/codesign','--verify','--strict','--verbose=4','-R=notarized','--check-notarization',p['signed_artifact']]
  raise 'notarization native call incomplete' unless assessment.fetch('calls').length==1 && assessment['calls'].all?{|c|c['argv']==expected_check && c['exit_code']==0 && c['error'].nil? && c['signal'].nil? && c['logs_truncated']==false}
  %w[stdout stderr].each do |stream|
    path=File.dirname(gate['result'])+'/verify.'+stream
    call=assessment['calls'][0]
    f,st=pinned_file(path,call.fetch(stream+'_sha256'),0600);held<<f;pins<<[path,f,st,call.fetch(stream+'_sha256')]
    raise 'notarization stream size mismatch' unless st.size==call.fetch(stream+'_bytes')
  end
  selectors=loaded.fetch('selectors')
  raise 'selector inventory mismatch' unless selectors.map{|s|s['path']}==['/Users/rodbot/.local/bin/zeo','/Users/rodbot/.local/bin/sow-lint','/Users/rodbot/code/zeroemployeeorg/org/.codex/config.toml']
  selectors.each{|s|raise 'selector preimage drift' unless selector_snapshot(s['path'])==s}
  newdata={}
  [['index',received['index'],received['index_sha256']],['manifest',received['manifest'],received['manifest_sha256']],['receipt',received['receipt'],received['receipt_sha256']]].each do |label,path,sha|
    private_ancestry(File.dirname(path))
    f,st=pinned_file(path,sha,0600);held<<f;pins<<[path,f,st,sha];newdata[label]=parsed(f.read)
  end
  private_ancestry(File.dirname(received['log']))
  lf,ls=pinned_file(received['log'],received['log_sha256'],0600);held<<lf;pins<<[received['log'],lf,ls,received['log_sha256']]
  full=p.fetch('full_gate');fr,frst=pinned_file(full.fetch('receipt'),full.fetch('receipt_sha256'),0600);held<<fr;pins<<[full['receipt'],fr,frst,full['receipt_sha256']]
  fl,flst=pinned_file(full.fetch('log'),full.fetch('log_sha256'),0600);held<<fl;pins<<[full['log'],fl,flst,full['log_sha256']]
  fq=parsed(fr.read);fqreq=fq.fetch('request')
  raise 'full gate qualification mismatch' unless full['request']=='82e7d5d27e304fa184283af6b4f52ed9e469f9d4186a1b8256761fc2ab8b32a9' && fq['schema']=='zeo.ci-receipt/v1' && fq['state']=='PASSED' && fq['exit_code']==0 && fqreq['id']==full['request'] && fqreq['head_sha']==p['source'] && fq['plan_digest']==fqreq['plan_digest'] && fq['log_digest']==full['log_sha256'] && fq['log_bytes']==flst.size
  qualification=newdata['receipt'];request=qualification.fetch('request')
  raise 'bootstrap qualification failed or mismatched' unless qualification['schema']=='zeo.ci-receipt/v1' && qualification['state']=='PASSED' && qualification['exit_code']==0 && request['id']==boot['qualification_request'] && request['head_sha']==boot['source'] && qualification['plan_digest']==request['plan_digest'] && qualification['log_digest']==received['log_sha256'] && qualification['log_bytes']==ls.size
  index=newdata['index'];manifest=newdata['manifest']
  raise 'corrected receiving scope mismatch' unless index['schema']=='zeo.darwin-runtime-receiving/v1' && index['source']==boot['source'] && index['request']==boot['qualification_request'] && index.fetch('members').map{|m|m['path']}.sort==names.sort
  raise 'receiving index result/manifest mismatch' unless index['manifest_sha256']==received['manifest_sha256'] && index['candidate_executed']==false && index['installed']==false && index['alias']=={'name'=>'sow-lint','target'=>'zeo'} && received['alias']==index['alias']
  source_alias=received['root']+'/sow-lint';source_alias_stat=File.lstat(source_alias)
  raise 'receiving alias mismatch' unless source_alias_stat.symlink? && source_alias_stat.uid==Process.uid && File.readlink(source_alias)=='zeo'
  expected_modes=names.to_h{|name|[name,name=='zeo-release-support' ? '0500' : '0600']}
  raise 'unexpected current receiving mode map' unless received['current_member_modes']==expected_modes
  index['members'].each do |member|
    path=received['root']+'/'+member.fetch('path');private_ancestry(File.dirname(path))
    existing=pins.find{|pin|pin[0]==path}
    if existing
      raise 'receiving duplicate pin differs' unless existing[3]==member['sha256'] && existing[2].size==member['size']
    else
      member_mode=Integer(expected_modes.fetch(member.fetch('path')),8)
      f,st=pinned_file(path,member.fetch('sha256'),member_mode);held<<f;pins<<[path,f,st,member.fetch('sha256')]
      raise 'corrected member size mismatch' unless st.size==member.fetch('size')
    end
  end
  raise 'corrected manifest target mismatch' unless manifest['schema_version']==1 && manifest['source_commit']==boot['source'] && manifest['goos']=='darwin' && manifest['goarch']=='arm64'
  raise 'manifest aliases/companions mismatch' unless manifest['aliases']==[{'name'=>'sow-lint','target'=>'zeo'}] && manifest.fetch('companions').map{|c|c['name']}.sort==%w[zeo-app-support zeo-archive-audit zeo-bootstrap zeo-cutover zeo-native-runner zeo-org-governance zeo-release-support zeo-repo-check]
  raise 'runtime and bootstrap manifest diverge' unless received['manifest']==p['received_manifest']['path'] && received['manifest_sha256']==p['received_manifest']['sha256'] && manifest['binary_sha256']==p['received_manifest']['unsigned_runtime_sha256'] && manifest['version']==p['received_manifest']['version'] && index==loaded['members']
  companion=manifest.fetch('companions').select{|c|c['name']=='zeo-bootstrap'}
  expected_companion={'name'=>'zeo-bootstrap','binary_sha256'=>boot['sha256'],'source_commit'=>boot['source'],'goos'=>'darwin','goarch'=>'arm64','build_metadata'=>'build-metadata/zeo-bootstrap.txt','build_metadata_sha256'=>boot['sidecar_sha256']}
  raise 'bootstrap companion metadata mismatch' unless companion==[expected_companion]
  sidecar_pin=pins.find{|pin|pin[0]==boot['sidecar']}
  raise 'bootstrap sidecar not pinned' unless sidecar_pin && sidecar_pin[3]==boot['sidecar_sha256']
  sidecar_pin[1].rewind;sidecar=sidecar_pin[1].read
  required=["path\tgithub.com/zeroemployeeorg/zero-employee/cmd/zeo-bootstrap","build\tGOOS=darwin","build\tGOARCH=arm64","build\tvcs.revision="+boot['source'],"build\tvcs.modified=false"]
  lines=sidecar.lines.map{|line|line.strip}
  raise 'bootstrap sidecar command/source mismatch' unless required.all?{|line|lines.count(line)==1}
  bootstrap_pin=pins.find{|pin|pin[0]==p['bootstrap']['path']}
  raise 'bootstrap identity not in receiving manifest' unless bootstrap_pin && bootstrap_pin[3]==p['bootstrap']['sha256']
  signed,st=pinned_file(p['signed_artifact'],p['signed_sha256'],0700);held<<signed;pins<<[p['signed_artifact'],signed,st,p['signed_sha256']]
  p.fetch('native_tools').each do |tool|
    f,st=pinned_system_tool(tool.fetch('path'),tool.fetch('sha256'));held<<f;pins<<[tool['path'],f,st,tool['sha256']]
  end
  expected={'schema'=>'zeo.binary-pin/v1','state'=>'PINNED','source_revision'=>p['source'],'version'=>p['received_manifest']['version'],'sha256'=>p['signed_sha256'],
    'binary'=>PIN_ROOT+'/pins/'+p['signed_sha256']+'/bin/zeo','sow_lint_alias'=>PIN_ROOT+'/pins/'+p['signed_sha256']+'/bin/sow-lint',
    'manifest'=>PIN_ROOT+'/pins/'+p['signed_sha256']+'/manifest.json','team_id'=>'4CY8NU24K8'}
  argv=[p['bootstrap']['path'],'install-binary','--root',PIN_ROOT,'--artifact',p['signed_artifact'],'--sha256',p['signed_sha256'],
    '--revision',p['source'],'--version',p['received_manifest']['version'],'--team-id','4CY8NU24K8','--apply']
  raise 'unexpected apply argv' unless p['argv']==argv && p['no_activate_flag']==true
  Dir.mkdir(ROOT,0700);created=true
  proposal.rewind;write_new(ROOT+'/proposal.json',proposal.read)
  json_new(ROOT+'/intent.json',{state:'ONE_UNSELECTED_APPLY_ONLY',source:p['source'],signed_sha256:p['signed_sha256'],bootstrap_sha256:p['bootstrap']['sha256'],bootstrap_source:boot['source'],standalone_notarization_result_sha256:gate['result_sha256'],argv:argv})
  pins.each{|pin|recheck_pin(*pin)}
  selectors.each{|s|raise 'selector drift before apply' unless selector_snapshot(s['path'])==s}
  bootstrap_pin[1].chmod(0500);result[:bootstrap_mode_changed]=true
  bootstrap_pin[2]=bootstrap_pin[1].stat
  raise 'bootstrap mode transition mismatch' unless (bootstrap_pin[2].mode&07777)==0500
  pins.each{|pin|recheck_pin(*pin)}
  result[:bootstrap_attempted]=true
  call=run_exact(argv,p.fetch('environment'),p.fetch('cwd'),p.fetch('stdout'),p.fetch('stderr'),monotonic+180)
  calls<<call;json_new(ROOT+'/bootstrap-call.json',call)
  raise 'bootstrap failed or uncertain; preserve partial pin' unless call[:exit_code]==0 && call[:error].nil? && call[:signal].nil? && !call[:logs_truncated]
  raise 'bootstrap receipt mismatch' unless parsed(File.binread(p['stdout']))==expected
  pins.each{|pin|recheck_pin(*pin)}
  selectors.each{|s|raise 'selector changed during unselected apply' unless selector_snapshot(s['path'])==s}
  raise 'receiving alias changed during apply' unless stamp(File.lstat(source_alias))==stamp(source_alias_stat) && File.readlink(source_alias)=='zeo'
  pin=PIN_ROOT+'/pins/'+p['signed_sha256'];bin=pin+'/bin'
  exact_directory(PIN_ROOT,['pins']);exact_directory(PIN_ROOT+'/pins',[p['signed_sha256']])
  exact_directory(pin,['bin','manifest.json']);exact_directory(bin,['zeo','sow-lint'])
  installed,installed_st=pinned_file(expected['binary'],p['signed_sha256'],0700);held<<installed
  alias_st=File.lstat(expected['sow_lint_alias'])
  raise 'installed alias mismatch' unless alias_st.symlink? && alias_st.uid==Process.uid && File.readlink(expected['sow_lint_alias'])=='zeo'
  manifest=File.open(expected['manifest'],File::RDONLY|File::NOFOLLOW|File::NONBLOCK);held<<manifest
  manifest_st=manifest.stat
  raise 'manifest custody' unless manifest_st.file? && manifest_st.uid==Process.uid && (manifest_st.mode&07777)==0600 && manifest_st.size<=10000
  manifest_bytes=manifest.read(10001)
  raise 'installed manifest mismatch' unless manifest_bytes.bytesize==manifest_st.size && parsed(manifest_bytes)==expected
  recheck_pin(expected['binary'],installed,installed_st,p['signed_sha256'])
  recheck_pin(expected['manifest'],manifest,manifest_st,Digest::SHA256.hexdigest(manifest_bytes))
  json_new(ROOT+'/installed-readback.json',{receipt:expected,manifest_sha256:Digest::SHA256.hexdigest(manifest_bytes),binary_sha256:p['signed_sha256'],binary_mode:'0700',manifest_mode:'0600',alias_target:'zeo',selectors:selectors,current_absent:true,bootstrap_lock_absent:true})
  result.merge!({state:'PINNED_UNSELECTED_REVIEW_REQUIRED',installed:true,selected:false,source:p['source'],signed_sha256:p['signed_sha256'],bootstrap_sha256:p['bootstrap']['sha256'],bootstrap_source:boot['source'],standalone_notarization_result_sha256:gate['result_sha256'],receipt:expected})
rescue Exception=>error
  result.merge!({state:'HELD',error:error.class.name+': '+error.message,automatic_retry:false})
ensure
  result[:completed_at]=Time.now.utc.iso8601;result[:calls]=calls
  result[:pin_root_exists]=File.exist?(PIN_ROOT)||File.symlink?(PIN_ROOT)
  json_new(ROOT+'/result.json',result) if created
  held.each{|f|f.close unless f.closed?}
end
puts JSON.pretty_generate(result)
exit(result[:state]=='PINNED_UNSELECTED_REVIEW_REQUIRED' ? 0 : 1)
