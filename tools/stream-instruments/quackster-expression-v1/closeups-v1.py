# PROVES: Review closeups come directly from the delivered production motion.
# PAID-FAILURE: Still comparisons hide blink and articulation defects.
# proven-at: pending
import subprocess,sys
from pathlib import Path
root=Path(sys.argv[1]);movie=root/'hud-quackster-smooth-v1/scene.mp4';out=root/'review-v1/quackster-expression-closeups.mp4';assert not out.exists()
f='[0:v]split[a][b];[a]crop=490:480:290:40,scale=640:626,pad=640:640:0:7:color=0xf3eee4[head];[b]crop=620:250:200:745,scale=640:258,pad=640:640:0:191:color=0xf3eee4[feet];[head][feet]hstack[out]'
subprocess.run(['/opt/homebrew/bin/ffmpeg','-hide_banner','-loglevel','error','-i',str(movie),'-filter_complex',f,'-map','[out]','-an','-c:v','libx264','-crf','18','-pix_fmt','yuv420p','-movflags','+faststart',str(out)],check=True)
for frame in [14,62,104,115,154]:
 subprocess.run(['/opt/homebrew/bin/ffmpeg','-hide_banner','-loglevel','error','-i',str(out),'-vf',f'select=eq(n\\,{frame})','-frames:v','1',str(root/f'review-v1/evidence/closeup-{frame}.png')],check=True)
print(out)
