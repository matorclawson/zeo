import time,json,subprocess,shutil,os

def emit(**data):
 print(json.dumps(data,sort_keys=True),flush=True)
def diagnostics(phase):
 for command in [['cat','/sys/devices/system/clocksource/clocksource0/current_clocksource'],['timedatectl','timesync-status'],['adjtimex','--print'],['chronyc','tracking']]:
  if not shutil.which(command[0]):
   emit(kind='diagnostic',phase=phase,command=command,state='UNAVAILABLE'); continue
  try:
   r=subprocess.run(command,capture_output=True,text=True,timeout=8)
   emit(kind='diagnostic',phase=phase,command=command,exit_code=r.returncode,stdout=r.stdout[:16384],stderr=r.stderr[:4096])
  except subprocess.TimeoutExpired:
   emit(kind='diagnostic',phase=phase,command=command,state='TIMEOUT')

def sample():
 before=time.clock_gettime_ns(time.CLOCK_MONOTONIC)
 real=time.clock_gettime_ns(time.CLOCK_REALTIME)
 after=time.clock_gettime_ns(time.CLOCK_MONOTONIC)
 return real,after,before

diagnostics('before')
start=time.monotonic_ns(); deadline=start+900_000_000_000
last=sample(); count=0; regressions=0; mono_regressions=0; largest=0; next_report=start+30_000_000_000
emit(kind='start',pid=os.getpid(),duration_seconds=900,sample_sleep_seconds=.001,realtime_ns=last[0],monotonic_ns=last[1])
while time.monotonic_ns()<deadline:
 time.sleep(.001)
 current=sample(); count+=1
 dr=current[0]-last[0]; dm=current[1]-last[1]
 if dr<0:
  regressions+=1; largest=max(largest,-dr)
  emit(kind='realtime_regression',sample=count,elapsed_monotonic_ns=current[1]-start,realtime_ns=current[0],previous_realtime_ns=last[0],monotonic_ns=current[1],previous_monotonic_ns=last[1],magnitude_ns=-dr,monotonic_delta_ns=dm,delta_difference_ns=dr-dm,sampling_span_ns=current[1]-current[2])
 if dm<0:
  mono_regressions+=1
  emit(kind='monotonic_regression',sample=count,magnitude_ns=-dm,realtime_delta_ns=dr)
 if current[1]>=next_report:
  emit(kind='progress',elapsed_seconds=(current[1]-start)/1e9,samples=count,realtime_regressions=regressions,monotonic_regressions=mono_regressions,max_regression_ns=largest)
  next_report=current[1]+30_000_000_000
 last=current
emit(kind='complete',elapsed_seconds=(time.monotonic_ns()-start)/1e9,samples=count,realtime_regressions=regressions,monotonic_regressions=mono_regressions,max_regression_ns=largest)
diagnostics('after')
