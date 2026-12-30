import base64,sys,time
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
  b=p.chromium.launch(executable_path='/usr/bin/google-chrome',args=['--use-gl=angle','--use-angle=swiftshader','--enable-unsafe-swiftshader']);g=b.new_page();g.on('pageerror',lambda e:print('ERR',e));g.on('console',lambda m:print('C',m.text[:200]) if m.type=='error' else 0)
  g.goto('http://localhost:8126/film.html');i=g.evaluate('go');print(i)
  if sys.argv[1]=='sheet':
    s=time.time();d=g.evaluate("""()=>{const o=document.createElement('canvas');o.width=300*7;o.height=533*3;const x=o.getContext('2d');[.6,2.2,3.2,4.1,4.9,5.8,7,8.2,9.4,10.4,11.4,12.4,13.4,14.6,15.5,16.6,17.2,17.8,18.4,19,20.5].forEach((t,i)=>{draw(t);x.drawImage(c,(i%7)*300,(i/7|0)*533,296,527)});return o.toDataURL('image/jpeg',.9)}""");print('t',time.time()-s);open('sheet.jpg','wb').write(base64.b64decode(d.split(',')[1]))
  else:
    import subprocess;ff=subprocess.Popen(['ffmpeg','-v','error','-y','-f','image2pipe','-framerate','30','-c:v','mjpeg','-i','-','-i','m.wav','-c:v','libx264','-crf','19','-preset','medium','-pix_fmt','yuv420p','-c:a','aac','-b:a','160k','-shortest','-movflags','+faststart',sys.argv[1]],stdin=subprocess.PIPE)
    for f in range(int(i['DUR']*30)):ff.stdin.write(base64.b64decode(g.evaluate("f=>{draw(f/30);return c.toDataURL('image/jpeg',.94)}",f).split(',')[1]))
    ff.stdin.close();ff.wait()
  b.close()
