from pathlib import Path
import argparse, json, shutil

root=Path(__file__).resolve().parents[1]
parser=argparse.ArgumentParser()
parser.add_argument('--out',required=True)
args=parser.parse_args()
out=Path(args.out).resolve()
manifest=out/'.openai/hosting.json'
settings=json.loads(manifest.read_text(encoding='utf-8-sig'))
settings['d1']='DB'
settings['r2']=None
manifest.write_text(json.dumps(settings,indent=2)+'\n',encoding='utf-8')
assets={}
for file,type in [('index.html','text/html'),('app.js','text/javascript'),('styles.css','text/css'),('favicon.svg','image/svg+xml')]:
    assets['/'+file]={'body':(root/'src/main/resources/web'/file).read_text(encoding='utf-8'),'type':type+'; charset=utf-8'}
worker=(root/'hosting/worker.mjs').read_text(encoding='utf-8').replace('__MUSE_ASSETS__',json.dumps(assets,ensure_ascii=False)).replace('__MUSE_CLOUD_API__',(root/'hosting/cloud-api.mjs').read_text(encoding='utf-8'))
for directory in ['worker','dist/server','dist/.openai','drizzle/meta']:
    (out/directory).mkdir(parents=True,exist_ok=True)
(out/'worker/index.js').write_text(worker,encoding='utf-8')
(out/'dist/server/index.js').write_text(worker,encoding='utf-8')
shutil.copyfile(manifest,out/'dist/.openai/hosting.json')
(out/'package.json').write_text(json.dumps({'private':True,'type':'module','scripts':{'check':'node --check worker/index.js'}},indent=2),encoding='utf-8')
(out/'.gitignore').write_text('node_modules/\ndist/\n*.tar.gz\n',encoding='utf-8')
(out/'drizzle/0000_muse_runtime.sql').write_text('CREATE TABLE `muse_runtime` (\n `name` text PRIMARY KEY NOT NULL,\n `value` text NOT NULL,\n `updated_at` text DEFAULT CURRENT_TIMESTAMP NOT NULL\n);\n',encoding='utf-8')
shutil.copyfile(root/'hosting/migrations/0001_cloud_music.sql',out/'drizzle/0001_cloud_music.sql')
(out/'drizzle/meta/_journal.json').write_text(json.dumps({'version':'7','dialect':'sqlite','entries':[{'idx':0,'version':'6','when':1795982400000,'tag':'0000_muse_runtime','breakpoints':True},{'idx':1,'version':'6','when':1796169600000,'tag':'0001_cloud_music','breakpoints':True}]},indent=2),encoding='utf-8')
print('Cloud API built: D1 music data; no local Java/Oracle dependency; uploads remain browser-only.')
