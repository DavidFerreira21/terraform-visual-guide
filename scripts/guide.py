#!/usr/bin/env python3
"""Render deterministic readable diagrams and validate the GitHub-native guide."""
from pathlib import Path
from html import escape
from urllib.parse import unquote, urlsplit
import json
import os
import re
import subprocess
import sys
import textwrap
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
LAYER = {
    "01-fundamentos": ("Fundamentos", "Do primeiro arquivo HCL à primeira mudança na AWS.", 12),
    "02-codigo-reutilizavel": ("Código reutilizável", "Expressões, inputs e módulos com contratos que fazem sentido.", 17),
    "03-operacao-segura": ("Operação segura", "State, drift e mudanças em infraestrutura existente.", 15),
    "04-opentofu": ("OpenTofu", "Compatibilidade, migração e diferenças sem repetir o Terraform.", 7),
}
PALETTES = [
    ("#43329d", "#eee9ff", "#6d52ca"),
    ("#144371", "#e8f4ff", "#2280b5"),
    ("#284f52", "#e8f7f2", "#297d76"),
    ("#613c00", "#fff3d3", "#99620b"),
]

def svg(d, label):
    title, subtitle = d["title"], d["subtitle"]
    nodes = d["nodes"]
    footer = d["footer"]
    mode = d.get("layout", "flow")
    assert 3 <= len(nodes) <= 4 and mode in ("flow", "compare", "layers"), label
    S = []
    def add(*lines): S.extend(lines)
    def rect(x,y,w,h,fill,rad=16,stroke="none"):
        add(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rad}" fill="{fill}" stroke="{stroke}" stroke-width="2"/>')
    def line(x1,y1,x2,y2,color="#8c78c6",arrow=False):
        add(f'<path d="M{x1} {y1} L{x2} {y2}" stroke="{color}" stroke-width="3.5" fill="none"'+(' marker-end="url(#arrow)"' if arrow else '')+'/>')
    def txt(x,y,s,size=20,color="#24194c",bold=False,anchor="start",wrap=None,leading=None):
        out = textwrap.wrap(s, width=wrap, break_long_words=False, break_on_hyphens=False) if wrap else [s]
        for i,v in enumerate(out):
            add(f'<text x="{x}" y="{y+i*(leading or size+6)}" text-anchor="{anchor}" font-size="{size}" fill="{color}" font-weight="{700 if bold else 400}">{escape(v)}</text>')
    def icon(x, y, i, color):
        add(f'<g transform="translate({x} {y})" fill="none" stroke="{color}" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round">')
        add([
            '<path d="M3 5h12v15H3z M6 9h6 M6 13h6 M6 17h4 M15 8h6v13h-5"/>',
            '<circle cx="12" cy="12" r="8"/><path d="M8 12l3 3 5-6"/>',
            '<path d="M4 7l8-4 8 4-8 4z M4 7v10l8 4 8-4V7 M12 11v10"/>',
            '<path d="M4 18h16 M6 15v-4 M12 15V7 M18 15V4"/>',
        ][i]); add('</g>')
    add('<svg xmlns="http://www.w3.org/2000/svg" width="820" height="590" viewBox="0 0 820 590" role="img" aria-labelledby="title desc">',
        f'<title id="title">{escape(title)}</title><desc id="desc">{escape(subtitle+" "+". ".join(x+": "+y for x,y in nodes)+". "+footer)}</desc>',
        '<defs><marker id="arrow" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="4.3" markerHeight="4.3" orient="auto-start-reverse"><path d="M 0 0 L 10 5 L 0 10 z" fill="#8c78c6"/></marker></defs>',
        '<g font-family="DejaVu Sans,Arial,sans-serif">')
    rect(2,2,816,586,"#fbfaff",26,"#e4dbff")
    rect(24,23,772,153,"#251a49",22)
    rect(46,42,236,30,"#4f3a87",15)
    txt(60,63,label,13,"#fff",True)
    # Original three-tile mark echoes IaC blocks, not the official product logo.
    add('<path d="M731 43l16 9v18l-16-9z M750 54l16 9v18l-16-9z M750 76l16 9v17l-16-9z" fill="#ccb4ff"/>')
    ts = 40 if len(title) < 29 else 34 if len(title) < 39 else 28
    txt(46,117,title,ts,"#fff",True)
    txt(47,149,subtitle,17,"#ded4fa")
    if mode == "layers":
        for i, (name,detail) in enumerate(nodes):
            color,bg,accent = PALETTES[i]
            y = 199+i*72
            rect(85+i*16,y,646-i*32,58,bg,15)
            rect(102+i*16,y+10,35,35,"#ffffff",9)
            icon(108+i*16,y+16,i,accent)
            txt(151+i*16,y+24,name,18,color,True)
            txt(152+i*16,y+45,detail,14,color)
    elif mode == "compare":
        n=len(nodes)
        for i,(name,detail) in enumerate(nodes):
            color,bg,accent=PALETTES[i]
            gap=12
            w=(752-(n-1)*gap)//n
            x=34+i*(w+gap)
            rect(x,218,w,237,bg,18)
            rect(x+17,237,42,42,"#fff",11)
            icon(x+26,246,i,accent)
            txt(x+17,316,name,17,color,True,wrap=max(15,(w-31)//9),leading=24)
            txt(x+17,374,detail,15,color,wrap=max(17,(w-31)//8),leading=22)
    else:
        n=len(nodes)
        for i,(name,detail) in enumerate(nodes):
            color,bg,accent=PALETTES[i]
            x,y= (62 if i%2==0 else 444), (209 if i<2 else 353)
            if i==0: line(385,268,432,268,arrow=True)
            if i==1 and n>2:
                add('<path d="M621 326 V337 H240 V347" fill="none" stroke="#8c78c6" stroke-width="3.5" marker-end="url(#arrow)"/>')
            if i==2 and n==4: line(385,411,432,411,arrow=True)
            rect(x,y,320,117,bg,16)
            rect(x+15,y+18,43,43,"#fff",12)
            icon(x+24,y+27,i,accent)
            txt(x+72,y+39,name,20,color,True,wrap=23,leading=24)
            txt(x+72,y+87,detail,15,color,wrap=28,leading=19)
    rect(34,490,752,72,"#fff2cc",15)
    txt(52,516,"IDEIA-CHAVE",13,"#754600",True)
    txt(52,542,footer,16,"#4b3300",wrap=85,leading=19)
    add("</g></svg>")
    return "\n".join(S)+"\n"

def lessons():
    out={}
    for layer,(name, desc, count) in LAYER.items():
        rows=[]
        for p in (ROOT/"trilhas"/layer).glob("*/assets/diagram.json"):
            lesson=p.parent.parent
            md=(lesson/"README.md").read_text()
            title=next(s for s in md.splitlines() if s.startswith("# "))[2:].strip()
            ids=re.search(r"\b(0[1-4]\.\d{2})\b",title) or re.search(r"\b(0[1-4]\.\d{2})\b",md[:550])
            if not ids: raise SystemExit(f"ID ausente: {lesson}")
            id=ids[1]
            title=re.sub(r"^\s*(?:Aula\s+)?"+re.escape(id)+r"\s*[·—:\-]*\s*", "", title, flags=re.I)
            rows.append((id,title,lesson,p))
        out[layer]=sorted(rows)
    return out

def tbl(rows,from_dir):
    head="| Aula | Conceito | Aprender | Praticar |\n| :-- | :-- | :-- | :-- |\n"
    for id,title,lesson,_ in rows:
        path=Path(os.path.relpath(lesson,from_dir)).as_posix()
        head+=f"| {id} | {title.replace('|','&#124;')} | [📖 Aula]({path}/README.md) | [🧪 Lab {id}]({path}/lab/README.md) |\n"
    return head

def generate():
    all_rows=lessons()
    catalog="# Catálogo de aulas e infográficos\n\n[⌂ Início](../README.md) · [Guia dos labs](labs.md)\n"
    evidence=json.loads((ROOT/"docs/evidencias-locais.json").read_text()) if (ROOT/"docs/evidencias-locais.json").exists() else {}
    matrix="# Matriz de validação\n\n[⌂ Início](../README.md) · [Catálogo](catalogo.md)\n\n**Revisão estática não é homologação na AWS.** Os checks locais e seus limites estão abaixo. Nenhum recurso AWS foi provisionado para esta entrega.\n\n| Aula | Estrutura | Comportamento local verificado |\n| :--- | :--- | :--- |\n"
    for layer,rows in all_rows.items():
        name,desc,count=LAYER[layer]
        index=ROOT/"trilhas"/layer/"README.md"
        index.parent.mkdir(parents=True,exist_ok=True)
        index.write_text(f"# Camada {layer[:2]} · {name}\n\n[⌂ Início](../../README.md) · [Catálogo](../../docs/catalogo.md) · [Guia dos labs](../../docs/labs.md)\n\n{desc}\n\n"+tbl(rows,index.parent))
        catalog+=f"\n## {layer[:2]} · {name}\n\n{desc}\n\n"+tbl(rows,ROOT/"docs")
        for id,title,lesson,p in rows:
            p.with_name("infografico.svg").write_text(svg(json.loads(p.read_text()),f"GUIA VISUAL  /  AULA {id}"))
            matrix+=f"| [{id}](../{lesson.relative_to(ROOT).as_posix()}/lab/README.md) | Aula, infográfico e roteiro | {evidence.get(id,'Não registrado; consulte os pré-requisitos do roteiro.')} |\n"
    (ROOT/"docs/catalogo.md").write_text(catalog)
    (ROOT/"docs/matriz-validacao.md").write_text(matrix)
    (ROOT/"assets/capa.svg").write_text(svg({
        "title":"Terraform Visual Guide","subtitle":"Do primeiro plan à operação segura, com AWS e OpenTofu",
        "nodes":[["Fundamentos","Declare e observe"],["Reutilização","Crie contratos com módulos"],["Operação segura","Mude sem surpresas"],["OpenTofu","Compare antes de migrar"]],
        "footer":"Em cada aula: um desenho, uma explicação e um experimento.","layout":"compare"
    },"TRILHA PRÁTICA · PT-BR"))

def check():
    issues=[]
    total=0
    for layer,rows in lessons().items():
        count=LAYER[layer][2]
        expected=[f"{layer[:2]}.{n:02}" for n in range(1,count+1)]
        if [i for i,*_ in rows]!=expected: issues.append(f"{layer}: IDs incompletos ou duplicados")
        for id,title,lesson,p in rows:
            total+=1
            custom = p.with_name("infografico.webp")
            infographic = custom if custom.is_file() else p.with_name("infografico.svg")
            for f in (lesson/"lab/README.md",infographic):
                if not f.is_file(): issues.append(f"{id}: {f.name} ausente")
            try:
                if infographic.suffix == ".svg":
                    ET.parse(infographic)
                else:
                    header = infographic.read_bytes()[:12]
                    if not (header.startswith(b"RIFF") and header[8:12] == b"WEBP"):
                        issues.append(f"{id}: WebP inválido")
            except (OSError,ET.ParseError) as e:
                issues.append(f"{id}: {e}")
            md=(lesson/"README.md").read_text()
            if f"assets/{infographic.name}" not in md or "lab/README.md" not in md: issues.append(f"{id}: aula sem imagem ou lab")
    links=0
    for p in ROOT.rglob("*.md"):
        if any(part.startswith(".") for part in p.relative_to(ROOT).parts): continue
        body=re.sub(r"(?ms)^ *```.*?^ *```[^\n]*","",p.read_text())
        hrefs = re.findall(r"!?\[[^\]\n]+\]\(([^ )\n]+)\)",body)
        hrefs += re.findall(r'<img\b[^>]*\bsrc="([^"]+)"', body, re.I)
        for href in hrefs:
            url=urlsplit(href)
            if url.scheme or url.netloc or not url.path or url.path.startswith("/"): continue
            links+=1
            if not (p.parent/unquote(url.path)).exists(): issues.append(f"{p.relative_to(ROOT)} → {href}")
    if issues: raise SystemExit("\n".join(issues))
    print(f"{total} aulas, {total} infográficos, {total} roteiros de lab e {links} links relativos verificados.")

if __name__=="__main__":
    {"generate":generate,"check":check}[sys.argv[1]]()
