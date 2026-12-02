from pathlib import Path
import shutil

root=Path(__file__).resolve().parents[1]
source=root/'src/main/resources/web'
out=root/'docs'
api='https://muse-yumin-2601110285.yuminkim9815.chatgpt.site'
html=(source/'index.html').read_text(encoding='utf-8').replace('<meta name="muse-api" content="">','<meta name="muse-api" content="'+api+'">')
(out/'index.html').write_text(html,encoding='utf-8')
for name in ['app.js','styles.css','favicon.svg']:
    shutil.copyfile(source/name,out/name)
(out/'.nojekyll').write_text('',encoding='utf-8')
print('GitHub Pages files built under docs/. Browser URL: https://yumin0117.github.io/JavaTermProject/')
