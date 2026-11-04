import os,sys,subprocess,json,hashlib,plistlib,socket
from pathlib import Path
from xml.parsers.expat import ExpatError
needle='pos'+'tiz'
raw=subprocess.check_output(['ps','-axo','pid=,ppid=,comm=,args='],text=True)
processes=[]
for line in raw.splitlines():
 if needle not in line.lower():continue
 fields=line.strip().split(None,3)
 if len(fields)<3:continue
 processes.append({'pid':int(fields[0]),'ppid':int(fields[1]),'executable':fields[2],'command_sha256':hashlib.sha256(line.encode()).hexdigest()})
items=[]
for root in [Path.home()/'Library/LaunchAgents',Path('/Library/LaunchAgents'),Path('/Library/LaunchDaemons'),Path('/System/Library/LaunchAgents'),Path('/System/Library/LaunchDaemons')]:
 if not root.exists():continue
 for p in root.glob('*.plist'):
  try:
   b=p.read_bytes();j=plistlib.loads(b)
   if needle in p.name.lower() or needle in json.dumps(j,default=str).lower():items.append({'path':str(p),'label':j.get('Label'),'program':j.get('Program'),'sha256':hashlib.sha256(b).hexdigest()})
  except (OSError,ValueError,TypeError,ExpatError):
   if needle in p.name.lower() or ('b' in locals() and needle.encode() in b.lower()): items.append({'path':str(p),'parse':'UNREADABLE_OR_INVALID'})
   continue
loaded=subprocess.run(['launchctl','list'],capture_output=True,text=True)
print(json.dumps({'host':socket.gethostname(),'uid':os.getuid(),'processes':processes,'matching_plists':items,'loaded_labels':[line for line in loaded.stdout.splitlines() if needle in line.lower()],'launchctl_exit':loaded.returncode,'read_only':True,'removed':[]},indent=2))
