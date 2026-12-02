from pathlib import Path
import json, urllib.request, urllib.error, time

root=Path(__file__).resolve().parents[1]
settings=dict(line.split('=',1) for line in (root/'config/web-gateway.properties').read_text(encoding='utf-8').splitlines() if '=' in line and not line.startswith('#'))
secret=settings['gateway.secret']
catalog=json.loads((root/'hosting/catalog.seed.json').read_text(encoding='utf-8'))
assert len(catalog['tracks'])==150
url='https://muse-yumin-2601110285.yuminkim9815.chatgpt.site'
for start in range(0,150,20):
    data=json.dumps({'tracks':catalog['tracks'][start:start+20]},ensure_ascii=False).encode()
    for attempt in range(5):
        req=urllib.request.Request(url+'/__muse/seed',data=data,method='POST',headers={'User-Agent':'muse-project-publisher/1.0','Content-Type':'application/json','X-Muse-Gateway':secret})
        try:
            with urllib.request.urlopen(req,timeout=30) as response:result=json.load(response)
            assert result['ok'];break
        except urllib.error.HTTPError as error:
            if attempt==4:raise RuntimeError('Cloud catalog seed failed: HTTP '+str(error.code)) from None
            time.sleep(1)
req=urllib.request.Request(url+'/api/health',headers={'User-Agent':'muse-project-publisher/1.0'})
with urllib.request.urlopen(req,timeout=20) as response:health=json.load(response)
assert health['backend']=='cloud' and health['catalogCount']==150 and health['localServerRequired'] is False
print('Cloud catalog ready: 150 tracks. Local Java/Oracle dependency: false. No user accounts, audio files or private records copied.')
