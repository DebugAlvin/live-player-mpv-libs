import re,hashlib,subprocess,sys,pathlib,concurrent.futures as cf
s=open(sys.argv[1]).read(); out=pathlib.Path(sys.argv[2]); (out/'zip').mkdir(parents=True,exist_ok=True); (out/'x').mkdir(exist_ok=True)
t=re.findall(r'\.binaryTarget\(\s*name:\s*"([^"]+)",\s*url:\s*"([^"]+)",\s*checksum:\s*"([0-9a-f]{64})"',s)
t=[x for x in t if 'GPL' not in x[0] and x[0] not in('Libluajit','Libsmbclient')]
def get(x):
    n,u,c=x; f=out/'zip'/(n+'.zip')
    if not u.startswith('https://github.com/mpvkit/'): return n,'来源不是 mpvkit：'+u
    if not (f.exists() and hashlib.sha256(f.read_bytes()).hexdigest()==c):
        r=subprocess.run(['curl','-fsSL','--retry','3','--max-time','500','-o',str(f),u])
        if r.returncode: return n,f'下载失败 {r.returncode}'
    if hashlib.sha256(f.read_bytes()).hexdigest()!=c: return n,'校验不符'
    d=out/'x'/n
    if not d.exists():
        d.mkdir(); subprocess.run(['ditto','-x','-k',str(f),str(d)],check=True)
    return n,f'ok {f.stat().st_size/1048576:.1f}MB'
with cf.ThreadPoolExecutor(6) as p:
    r=list(p.map(get,t))
for n,m in r: print(n,m)
print(len(t),'个，失败',sum(not m.startswith('ok') for _,m in r))
