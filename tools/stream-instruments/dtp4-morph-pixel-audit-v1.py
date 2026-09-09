# PROVES: Actual HUD video changes painted area by the independently specified morph.
# PAID-FAILURE: A moving rotation alone could disguise an unwired morph channel.
# proven-at: pending first execution.
import hashlib
import json
import subprocess
import sys
from pathlib import Path
movie, output = map(Path, sys.argv[1:])
probe = json.loads(subprocess.run(["ffprobe", "-v", "error", "-show_streams", "-of", "json", str(movie)], check=True, capture_output=True).stdout)
video = next(s for s in probe["streams"] if s["codec_type"] == "video")
assert (video["width"], video["height"], int(video["nb_frames"]), video["r_frame_rate"]) == (512,512,24,"12/1")
records=[]
for frame, expected in ((0,152**2),(6,212**2),(12,152**2),(18,212**2)):
 raw=subprocess.run(["ffmpeg","-v","error","-i",str(movie),"-vf",f"select=eq(n\\,{frame})","-frames:v","1","-pix_fmt","rgb24","-f","rawvideo","-"],check=True,capture_output=True).stdout
 assert len(raw)==512*512*3
 painted=sum(1 for i in range(0,len(raw),3) if raw[i]<80 and raw[i+1]>100 and raw[i+2]>150)
 assert abs(painted-expected)<=1000,(frame,painted,expected)
 records.append({"frame":frame,"expectedArea":expected,"measuredBluePixels":painted,"absoluteTolerance":1000,"decodedRgbSha256":hashlib.sha256(raw).hexdigest()})
with output.open("x") as f: json.dump({"movieSha256":hashlib.sha256(movie.read_bytes()).hexdigest(),"frames":24,"records":records,"qualification":"UNKNOWN"},f,indent=2); f.write("\n")
print(json.dumps(records))
