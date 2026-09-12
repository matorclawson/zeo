require 'json'
require 'digest'
require 'time'
File.umask(0077)
source='/tmp/zeo-runtime-package-presubmit-supervisor-template-20260912-v4.rb'
raise 'source pin' unless Digest::SHA256.file(source).hexdigest=='aee8669220abae76787c1cf2ecef078be7fdf801481889c33ff90c72f3960ec2'
bytes=File.binread(source)
first=bytes.index('def monotonic');last=bytes.index("\nclass UniqueJSON",first)
raise 'extraction boundary' unless first && last
# Only the exact supervisor process-capture helpers are loaded; no admission,
# signing, mode transition, provider, or final production body is evaluated.
eval(bytes.byteslice(first,last-first),TOPLEVEL_BINDING,source)
def monotonic; $observed_clock; end
def monitor_internal_logs; end
module Process
 class << self
  alias_method :control_original_waitpid2, :waitpid2
  alias_method :control_original_kill, :kill
  def waitpid2(*args)
   found=control_original_waitpid2(*args)
   $observed_clock=10.0 if found && $cross_completion
   found
  end
  def kill(*args)
   $signals << args
   control_original_kill(*args)
  end
 end
end
root='/tmp/zeo-runtime-727-presubmit-deadline-control-execution-20260912-v1'
Dir.mkdir(root,0700)
results=[]
[false,true].each do |cross|
 $observed_clock=0.0;$cross_completion=cross;$signals=[]
 name=cross ? 'deadline-crossing' : 'within-deadline'
 c=run_exact(['/usr/bin/true'],{'PATH'=>'/usr/bin:/bin','LC_ALL'=>'C'},root,root+'/'+name+'.stdout',root+'/'+name+'.stderr',10.0)
 raise 'native child did not complete' unless c[:exit_code]==0 && c[:signal].nil?
 raise 'unsafe signal to reaped child' unless $signals.empty?
 if cross
  raise 'expired completion accepted' unless c[:error]=='RuntimeError: operation timed out at completion observation'
 else
  raise 'positive control refused' unless c[:error].nil?
 end
 results<<{case:name,result:c,signals:$signals}
end
out={state:'PASS_INERT_BOUNDARY_CONTROLS',source_sha256:Digest::SHA256.file(source).hexdigest,actual_child:'/usr/bin/true',clock_seam:'advance to exact deadline only after actual waitpid2 returns completed child',cases:results,signing_executed:false}
File.open(root+'/result.json',File::WRONLY|File::CREAT|File::EXCL,0600){|f|f.write(JSON.pretty_generate(out)+"\n")}
puts JSON.pretty_generate(out)
