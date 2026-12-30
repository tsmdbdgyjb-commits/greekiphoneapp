# Baut web/index.html aus web/app.html und den Inhalten der iOS-App (Ellinika/*.swift).
# Aufruf: python3 web/build.py
import re,json,os
ROOT=os.path.dirname(os.path.abspath(__file__))
os.chdir(os.path.join(ROOT,'..','Ellinika'))
S=r'"((?:[^"\\]|\\.)*)"'
def un(s): return s.replace('\\n','\n').replace('\\"','"')
c=open('Content.swift').read()
cats=re.search(r'case (gruss[^\n]+)',c).group(1).split(', ')
titles=dict(re.findall(r'case \.(\w+): "([^"]+)"',c))
raw=c[c.index('rawWords'):c.index('// Reihenfolge')]
words=[[un(a),un(b),un(d),e] for a,b,d,e in re.findall(r'\('+S+r', '+S+r', '+S+r', \.(\w+)\)',raw)]
ws=''
for f,v in [('Wortschatz.swift','wortschatz'),('Wortschatz2.swift','wortschatz2')]:
    t=open(f).read(); m=re.search(r'let '+v+r' = """\n(.*?)\n\s*"""',t,re.S); ws+=m.group(1)+'\n'
cat='alltag'
for line in ws.split('\n'):
    t=line.strip()
    if not t: continue
    if t.startswith('@'): cat=t[1:]; continue
    p=[x.strip() for x in t.split('|')]
    if len(p)==3: words.append(p+[cat])
letters=[list(map(un,x)) for x in re.findall(r'\.init\(upper: '+S+', lower: '+S+', name: '+S+', latin: '+S+', sound: '+S+r'\)',c)]
cb=c[c.index('let combos'):]
combos=[list(map(un,x)) for x in re.findall(r'\('+S+', '+S+', '+S+r'\)',cb)]
g=open('GrammarContent.swift').read()
lessons=[]
for blk in g.split('    Lesson(id: ')[1:]:
    h=re.match(S+', title: '+S+', subtitle: '+S,blk)
    intro=re.search(r'intro: '+S,blk).group(1)
    tip=re.search(r'tip: (?:'+S+'|nil)',blk); tip=tip.group(1) if tip else None
    tables=[]
    for tt,rows in re.findall(r'GTable\(title: '+S+r', rows: \[(.*?)\]\)',blk,re.S):
        tables.append({'title':un(tt),'rows':[ [un(x) for x in re.findall(S,r)] for r in re.findall(r'\[([^\[\]]*)\]',rows)]})
    ex=[{'s':un(a),'de':un(b),'a':un(d),'w':[un(x) for x in re.findall(S,w)]} for a,b,d,w in re.findall(r'sentence: '+S+', german: '+S+', answer: '+S+r', wrong: \[(.*?)\]',blk)]
    lessons.append({'id':un(h.group(1)),'title':un(h.group(2)),'sub':un(h.group(3)),'intro':un(intro),'tip':un(tip) if tip else None,'tables':tables,'ex':ex})
d=open('DialogContent.swift').read()
P=r'p\('+S+', '+S+r'\)'
dialogs=[]
for blk in d.split('    Dialog(id: ')[1:]:
    h=re.match(S+', title: '+S+', setting: '+S+', partnerName: '+S,blk)
    steps=[]
    for st in blk.split('.init(partner: ')[1:]:
        first=re.match(r'p\('+S+', '+S,st)
        rest=re.findall(P,st[first.end():])
        steps.append({'p':list(map(un,first.groups())),'c':list(map(un,rest[0])),'w':[list(map(un,x)) for x in rest[1:3]]})
    dialogs.append({'id':h.group(1),'title':un(h.group(2)),'setting':un(h.group(3)),'partner':un(h.group(4)),'steps':steps})
r=open('ReadingContent.swift').read()
readings=[]
for blk in r.split('    ReadingText(id: ')[1:]:
    h=re.match(S+', level: '+S+', title: '+S+', subtitle: '+S,blk)
    gr=re.search(r'gr: '+S,blk).group(1); de=re.search(r'de: '+S,blk).group(1)
    qs=[[un(x) for x in re.findall(S,qq)] for qq in re.findall(r'q\((.*?)\),\n',blk)]
    readings.append({'id':h.group(1),'level':h.group(2),'title':un(h.group(3)),'sub':un(h.group(4)),'gr':un(gr),'de':un(de),'q':[{'q':x[0],'o':x[1:]} for x in qs]})
out={'cats':[[k,titles[k]] for k in cats],'words':words,'letters':letters,'combos':combos,'lessons':lessons,'dialogs':dialogs,'readings':readings}
print(len(words),len(letters),len(combos),len(lessons),[len(l['ex']) for l in lessons],len(dialogs),[len(x['steps']) for x in dialogs],len(readings),[len(x['q']) for x in readings])
assert all(w[3] in cats for w in words)
data=json.dumps(out,ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')
html=open(os.path.join(ROOT,'app.html')).read()
assert '/*DATA*/null' in html
open(os.path.join(ROOT,'index.html'),'w').write(html.replace('/*DATA*/null',data).replace('/*VERSION*/',__import__('datetime').datetime.now().strftime('%d.%m.%Y %H:%M')))
# GitHub Pages liefert den Ordner docs/ aus
import shutil
docs=os.path.join(ROOT,'..','docs'); os.makedirs(docs,exist_ok=True)
for f in ['index.html','manifest.webmanifest','sw.js','icon-180.png','icon-192.png','icon-512.png']: shutil.copy(os.path.join(ROOT,f),docs)
open(os.path.join(docs,'.nojekyll'),'w').close()
