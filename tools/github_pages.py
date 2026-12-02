from pathlib import Path
import argparse, json, os, subprocess, urllib.request, urllib.error

ROOT=Path(__file__).resolve().parents[1]
REPO='yumin0117/JavaTermProject'

def request(method,path,body=None):
    env=dict(os.environ,GIT_TERMINAL_PROMPT='0',GCM_INTERACTIVE='Never')
    credential=subprocess.run(['git','credential','fill'],input='protocol=https\nhost=github.com\n\n',text=True,capture_output=True,cwd=ROOT,env=env,check=True)
    fields=dict(line.split('=',1) for line in credential.stdout.splitlines() if '=' in line)
    token=fields.get('password')
    if not token:raise RuntimeError('GitHub credential unavailable')
    headers={'Accept':'application/vnd.github+json','Authorization':'Bearer '+token,'User-Agent':'muse-java-project','X-GitHub-Api-Version':'2026-03-10'}
    payload=None if body is None else json.dumps(body).encode()
    if payload is not None:headers['Content-Type']='application/json'
    req=urllib.request.Request('https://api.github.com'+path,data=payload,headers=headers,method=method)
    try:
        with urllib.request.urlopen(req,timeout=30) as response:return response.status,json.load(response)
    except urllib.error.HTTPError as error:
        data=json.loads(error.read())
        return error.code,{'message':data.get('message','Request failed'),'documentation_url':data.get('documentation_url')}

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('action',choices=['status','enable','build'])
    action=parser.parse_args().action
    if action=='status':status,result=request('GET','/repos/'+REPO+'/pages')
    elif action=='enable':
        current,_=request('GET','/repos/'+REPO+'/pages')
        status,result=request('PUT' if current==200 else 'POST','/repos/'+REPO+'/pages',{'build_type':'legacy','source':{'branch':'main','path':'/docs'}})
    else:status,result=request('POST','/repos/'+REPO+'/pages/builds',{})
    allowed=['html_url','status','source','build_type','public','https_enforced','message','documentation_url']
    print(json.dumps({'http':status,**{k:result[k] for k in allowed if k in result}},ensure_ascii=False))
