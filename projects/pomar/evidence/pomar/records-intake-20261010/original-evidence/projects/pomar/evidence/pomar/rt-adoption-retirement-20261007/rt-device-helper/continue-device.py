#!/opt/homebrew/bin/python3
"""Explicit same-device/scope one-hour development continuation through supported CLI."""
from pathlib import Path
import datetime,hashlib,json,os,pwd,stat,subprocess,sys
os.umask(0o077)
NOW=datetime.datetime.now(datetime.timezone.utc)
DEADLINE=datetime.datetime(2026,10,7,23,0,tzinfo=datetime.timezone.utc)
OWNER=Path("/Users/rodbot/zeo/rt-operational-messaging-20261007")
RUNTIME=OWNER/"runtime"
BINARY=OWNER/"candidates/e9e7b108-20261007-v1/zeo"
BIN_SHA="ca3cb44ff1bfb7057b8f3c7f586a286af13734a6f5acaf5de5a912affdcdd8b3"
DEVICE="rod-rt-pomar-dev-20261007"
SCOPE={"organization_id":"rt-pomar-development-20261006","project_id":"message-roundtrip"}
CAPS=["read","intake","decide","message-bootstrap"]
def stop(message):print("STOP: "+message,file=sys.stderr);sys.exit(1)
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def private(path,kind):
    s=path.lstat()
    if s.st_uid!=503 or s.st_mode&0o077 or not kind(s.st_mode):stop("unsafe owner-private metadata: "+str(path))
    return s
host=subprocess.check_output(["/bin/hostname"],text=True).strip()
print("UTC:",NOW.isoformat(),"HOST:",host,"USER:",pwd.getpwuid(os.getuid()).pw_name,"UID/GID:",os.getuid(),os.getgid())
print("EXPECTED: ENG-UK-0006 / rodbot UID503; same development device, one scope, unchanged read/intake/decide/message-bootstrap")
if host!="ENG-UK-0006" or os.getuid()!=503 or pwd.getpwuid(os.getuid()).pw_name!="rodbot":stop("wrong host/user; use the existing rodbot owner channel, never sudo")
if NOW>=DEADLINE:stop("prepared continuation window expired; do not replay")
private(OWNER,stat.S_ISDIR);private(RUNTIME,stat.S_ISDIR);private(RUNTIME/"operator",stat.S_ISDIR)
private(BINARY,stat.S_ISREG)
if sha(BINARY)!=BIN_SHA:stop("qualified staged development binary changed")
state_path=RUNTIME/"operator/state.json";s=private(state_path,stat.S_ISREG)
if s.st_size>32<<20:stop("operator state exceeds supported bound")
# This is the organisation/device authority journal, not an authentication/key
# store. Raw private operations and records remain local and are never printed.
raw=state_path.read_bytes();st=json.loads(raw)
settings=st.get("settings");device=st.get("devices",{}).get(DEVICE)
if st.get("version")!=1 or not st.get("epoch") or not isinstance(settings,dict) or not isinstance(device,dict):stop("current authority metadata missing")
if settings.get("operator_id")!="rod" or settings.get("shift_id")!="rt-pomar-development-20261007" or settings.get("projects")!=[SCOPE] or settings.get("timezone")!="Europe/London":stop("settings identity/scope changed; no continuation")
if device.get("id")!=DEVICE or device.get("operator_id")!="rod" or device.get("revoked") is not False or device.get("scopes")!=[SCOPE] or sorted(device.get("capabilities",[]))!=sorted(CAPS) or device.get("bindings",[]) not in [None,[]]:stop("device revoked/identity/scope/capabilities/bindings changed; no continuation")
for x in [settings,device]:
    if type(x.get("revision")) is not int or x["revision"]<1:stop("current revision invalid")
# Do not make an uncertain or old-revision operation disappear by renewing the
# device. Return metadata only and leave original operations/recovery untouched.
ops=[x for x in st.get("operations",{}).values() if x.get("device_id")==DEVICE and x.get("state")!="COMPLETED"]
if ops:stop("device has unresolved operation reservations; reconcile existing outcomes before changing revision")
summary={"device_id":DEVICE,"device_revision":device["revision"],"device_revoked":device["revoked"],"device_expires_at":device["expires_at"],"settings_revision":settings["revision"],"settings_valid_until":settings["valid_until"],"scope":SCOPE,"capabilities":device["capabilities"],"unresolved_device_operations":0}
print(json.dumps(summary,indent=2))
action=sys.argv[1] if len(sys.argv)>1 else "inspect"
if action=="inspect" and len(sys.argv)<=2:sys.exit(0)
if action!="apply" or len(sys.argv)!=2:stop("usage: inspect | apply")
old_expiry=datetime.datetime.fromisoformat(device["expires_at"].replace("Z","+00:00"))
if old_expiry>NOW:stop("device grant already current; do not unnecessarily change revision")
expires=min(NOW+datetime.timedelta(hours=1),DEADLINE).isoformat().replace("+00:00","Z")
settings_new=dict(settings);settings_new["revision"]+=1;settings_new["valid_until"]=expires
device_new=dict(device);device_new["revision"]+=1;device_new["expires_at"]=expires
folder=OWNER/"device-continuation-e9e7b108-20261007-v1"
if folder.exists() or folder.is_symlink():stop("prior continuation exists; reconcile it, do not replay")
folder.mkdir(mode=0o700)
# Preserve original authority snapshot locally only; no private export/upload.
with (folder/"operator-state-before.json").open("xb") as f:f.write(raw);f.flush();os.fsync(f.fileno())
for name,value in [("settings.json",settings_new),("device.json",device_new),("authority.json",{"operator":"Rod","scope":"existing authorised development continuation; council769/6044973137 directs supported same-device/same-scope renewal","old_state_sha256":hashlib.sha256(raw).hexdigest(),"old_settings_revision":settings["revision"],"old_device_revision":device["revision"],"expires_at":expires,"scope":SCOPE,"capabilities":CAPS,"no_new_identity":True,"no_native_or_runtime_admission":True})]:
    with (folder/name).open("x") as f:json.dump(value,f,indent=2);f.write("\n");f.flush();os.fsync(f.fileno())
if sha(state_path)!=hashlib.sha256(raw).hexdigest():stop("authority state changed during preparation; retained inputs require reconciliation")
for action,name in [("configure","settings.json"),("enroll","device.json")]:
    with (folder/(action+"-entered.json")).open("x") as f:json.dump({"at":datetime.datetime.now(datetime.timezone.utc).isoformat(),"action":action,"automatic_retry":False},f);f.flush();os.fsync(f.fileno())
    # Supported store transactions enforce actual +1 revision. No raw state edit.
    with (folder/(action+"-result.json")).open("xb") as out, (folder/(action+"-stderr.log")).open("xb") as err:
        result=subprocess.run([str(BINARY),"operator",action,"--runtime-root",str(RUNTIME),"--file",str(folder/name)],stdout=out,stderr=err)
    if result.returncode:stop("supported "+action+" failed/uncertain; results retained, no automatic retry")
actual=json.loads(state_path.read_bytes())
def instant(value):return datetime.datetime.fromisoformat(value.replace("Z","+00:00"))
ad=dict(actual.get("devices",{}).get(DEVICE,{}));expected=dict(device_new)
actual_expiry=ad.pop("expires_at","");expected_expiry=expected.pop("expires_at")
if ad!=expected or instant(actual_expiry)!=instant(expected_expiry) or actual.get("settings",{}).get("revision")!=settings_new["revision"] or instant(actual["settings"].get("valid_until",""))!=instant(expires):stop("continuation readback differs; retain uncertainty")
receipt={"at":datetime.datetime.now(datetime.timezone.utc).isoformat(),"device_id":DEVICE,"device_revision":device_new["revision"],"settings_revision":settings_new["revision"],"expires_at":expires,"scope":SCOPE,"capabilities":CAPS,"supported_cli_results_verified":True,"prior_state_sha256":hashlib.sha256(raw).hexdigest(),"no_native_enrollment":True,"no_runtime_admission":True}
with (folder/"completion.json").open("x") as f:json.dump(receipt,f,indent=2);f.write("\n");f.flush();os.fsync(f.fileno())
print("PASS: explicit same-device/same-scope one-hour development continuation; metadata receipt",folder/"completion.json")
print(json.dumps(receipt,indent=2))
