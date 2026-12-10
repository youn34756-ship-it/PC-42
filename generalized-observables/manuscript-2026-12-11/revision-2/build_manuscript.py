from pathlib import Path
import re, subprocess
ROOT=Path(__file__).resolve().parent
EN=r'''\documentclass[12pt,a4paper]{article}
\usepackage[T1]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage{newtxtext,newtxmath,amsmath}
\usepackage[margin=25mm,includefoot]{geometry}
\usepackage{setspace,lineno,enumitem,mathtools}
\usepackage{microtype}
\usepackage{titlesec}
\titleformat{\section}{\large\bfseries}{}{0pt}{}
\titleformat{\subsection}{\normalsize\bfseries}{}{0pt}{}
\titlespacing*{\section}{0pt}{12pt}{4pt}
\titlespacing*{\subsection}{0pt}{9pt}{3pt}
\doublespacing
\setlength{\parindent}{0pt}
\setlength{\parskip}{5pt}
'''
ZH=r'''\documentclass[12pt,a4paper,fontset=none]{ctexart}
\usepackage[margin=25mm,includefoot]{geometry}
\usepackage{fontspec}
\setmainfont{Liberation Serif}
\setCJKmainfont{Noto Serif CJK SC}
\setCJKsansfont{Noto Sans CJK SC}
\setCJKmonofont{Noto Sans CJK SC}
\usepackage{amsmath,amssymb,mathtools,setspace,enumitem}
\setstretch{1.30}
\setlength{\parindent}{2em}
\setlength{\parskip}{3pt}
\ctexset{section={format=\large\bfseries,beforeskip=12pt,afterskip=4pt},subsection={format=\normalsize\bfseries,beforeskip=9pt,afterskip=3pt}}
'''
COMMON=r'''\usepackage[hidelinks,unicode]{hyperref}
\usepackage{url}
\urlstyle{same}
\setlength{\emergencystretch}{3em}
\setcounter{secnumdepth}{0}
\setlength{\abovedisplayskip}{8pt}
\setlength{\belowdisplayskip}{8pt}
\setlength{\abovedisplayshortskip}{5pt}
\setlength{\belowdisplayshortskip}{5pt}
\raggedbottom
\clubpenalty=10000
\widowpenalty=10000
\providecommand{\tightlist}{\setlength{\itemsep}{1pt}\setlength{\parskip}{0pt}}
\providecommand{\pandocbounded}[1]{#1}
\hypersetup{pdfauthor={Jing-Hong Han}}
'''
def texify(t):
    t=re.sub(r'<sup>(.*?)</sup>',lambda m: r'\textsuperscript{'+m.group(1).replace('–','--')+'}',t)
    # Headings in the canonical Markdown are offset by one level for the title.
    t=re.sub(r'^(#{2,3}) ',lambda m:m.group(1)[1:]+' ',t,flags=re.M)
    # Use only the text in refs, not automatic links to anchors.
    return subprocess.check_output(['pandoc','-f','markdown+tex_math_dollars+raw_tex','-t','latex','--wrap=none'],input=t.encode()).decode()

def make_source(part,lang):
    md=(ROOT/f'{part}_{lang}.md').read_text()
    # Split off title and author to use a journal-style header rather than a section title.
    paras=md.split('\n\n')
    title=paras[0].removeprefix('# ').strip()
    if part=='article':
        author=paras[1].strip(); affiliation=paras[2].strip(); body='\n\n'.join(paras[3:])
        header=(r'{\LARGE\bfseries '+title+r'\par}'+'\n'+r'\vspace{6pt}'+'\n'+r'{\large Jing-Hong Han$^{*}$\par}'+'\n'+r'{\small '+affiliation+r'\par}'+'\n'+r'\vspace{8pt}'+'\n')
    else:
        subtitle=paras[1].strip().strip('*'); body='\n\n'.join(paras[3:])
        header=(r'{\LARGE\bfseries '+title+r'\par}'+'\n'+r'\vspace{5pt}'+'\n'+r'{\large\bfseries '+subtitle+r'\par}'+'\n'+r'\vspace{5pt}'+'\n'+r'{\large Jing-Hong Han\par}'+'\n'+r'\vspace{8pt}'+'\n')
    # Format references as a compact journal bibliography and use the same numbers in the text.
    ref_heading='## '+('References' if lang=='en' else '参考文献')
    start=body.index(ref_heading)
    rest=body[start+len(ref_heading):].lstrip('\n')
    end=rest.find('\n\n## ')
    if end<0: refs=rest.strip(); trailing=''
    else: refs=rest[:end].strip(); trailing=rest[end:].lstrip('\n')
    before=body[:start].rstrip()+'\n'
    # Space before superscripts would be inappropriate in Nature style; remove it.
    before=re.sub(r' +(?=<sup>)','',before)
    trailing=re.sub(r' +(?=<sup>)','',trailing)
    bib=texify(refs)
    bibliography=(r'\section*{'+('References' if lang=='en' else '参考文献')+'}\n'+r'{\small\setstretch{1.15}'+'\n'+bib+'\n}\n')
    pre=(EN if lang=='en' else ZH)+COMMON+'\n'
    pre+=r'\hypersetup{pdftitle={'+(title if part=='article' else title+' - '+subtitle)+'}}'+'\n'
    out=pre+r'\begin{document}'+'\n'+(r'\linenumbers'+'\n' if lang=='en' else r'\pagestyle{plain}'+'\n')+r'\noindent'+header+texify(before)+bibliography+texify(trailing)+r'\end{document}'+'\n'
    basename=('main' if part=='article' else 'supplement')+('_zh' if lang=='zh' else '')
    (ROOT/f'{basename}.tex').write_text(out)

if __name__=='__main__':
    for part in ('article','supplement'):
        for lang in ('en','zh'):
            make_source(part,lang)
