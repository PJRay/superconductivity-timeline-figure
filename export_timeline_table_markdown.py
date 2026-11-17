#!/usr/bin/env python3
"""Export the main SCtimeline longtable and its cited references to Markdown.

Run from Windows Command Prompt in this folder:
    py export_timeline_table_markdown_v7.py

By default the script reads Superconductivity_Timeline_table.tex and
SCtimeline_refs.bib beside itself. Use --tex, --bib, or --out to override.
Both input files are read afresh on every run. No third-party packages needed.
"""
from pathlib import Path
from collections import OrderedDict
import argparse, re, sys

FIELDS = set('family marker material detail year month day datenote Tc pressure crit critalt authors title journal doi citelabel refnote notes shortnote status todo'.split())


def strip_comments(text):
    # TeX comments run to end of physical line; preserve the newline.
    lines = []
    for line in text.splitlines():
        out, i = [], 0
        while i < len(line):
            if line[i] == '%' and (i == 0 or line[i-1] != '\\'):
                break
            out.append(line[i]); i += 1
        lines.append(''.join(out))
    return '\n'.join(lines)


def read_group(text, pos):
    while pos < len(text) and text[pos].isspace(): pos += 1
    if pos >= len(text) or text[pos] != '{':
        raise ValueError(f'Expected opening brace at character {pos}')
    depth, i = 0, pos
    while i < len(text):
        c = text[i]
        # A brace is escaped only by an odd-length run of preceding backslashes.
        nbs, k = 0, i-1
        while k >= 0 and text[k] == '\\': nbs += 1; k -= 1
        escaped = nbs % 2 == 1
        if not escaped and c == '{': depth += 1
        elif not escaped and c == '}':
            depth -= 1
            if depth == 0: return text[pos+1:i], i+1
        i += 1
    raise ValueError(f'Unclosed brace group at character {pos}')


def unwrap(value):
    value = value.strip()
    if value.startswith('{'):
        try:
            inner, end = read_group(value, 0)
            if end == len(value): return inner.strip()
        except ValueError: pass
    return value


def split_top(text, delimiter=','):
    result, start, depth, i = [], 0, 0, 0
    while i < len(text):
        c = text[i]
        nbs, k = 0, i-1
        while k >= 0 and text[k] == '\\': nbs += 1; k -= 1
        if nbs % 2 == 0:
            if c == '{': depth += 1
            elif c == '}': depth -= 1
            elif c == delimiter and depth == 0:
                result.append(text[start:i].strip()); start = i+1
        i += 1
    result.append(text[start:].strip())
    return [x for x in result if x]


def parse_fields(block):
    fields = OrderedDict()
    for part in split_top(block):
        if '=' in part:
            key, value = part.split('=', 1)
            fields[key.strip()] = unwrap(value)
    return fields


def commands_in(text, name):
    needle, pos, found = '\\' + name, 0, []
    while True:
        start = text.find(needle, pos)
        if start < 0: break
        after = start + len(needle)
        if after < len(text) and (text[after].isalpha() or text[after] == '@'):
            pos = after; continue
        try: value, end = read_group(text, after)
        except ValueError: pos = after; continue
        found.append((value, start, end)); pos = end
    return found


def extract_table(source):
    a = source.find(r'\begin{longtable}')
    if a < 0: raise ValueError('Could not find \\begin{longtable}.')
    b = source.find(r'\end{longtable}', a)
    if b < 0: raise ValueError('Could not find matching \\end{longtable}.')
    body, rows, current_family = source[a:b], [], None
    token = re.compile(r'\\(SCfamilyheader|SCpoint)\b')
    for m in token.finditer(body):
        try: arg, _ = read_group(body, m.end())
        except ValueError as exc: raise ValueError(f'Malformed \\{m.group(1)}: {exc}')
        if m.group(1) == 'SCfamilyheader':
            current_family = arg.strip()
        else:
            fields = parse_fields(arg)
            if not fields: continue
            if not fields.get('family'): fields['family'] = current_family or 'other'
            rows.append(fields)
    return rows


def parse_bibtex(text):
    """Read BibTeX entries and nested braced/quoted field values."""
    entries, i, n = {}, 0, len(text)
    head = re.compile(r'@([A-Za-z]+)\s*([({])')
    while i < n:
        m = head.search(text, i)
        if not m: break
        typ, op, j = m.group(1).lower(), m.group(2), m.end()
        close = '}' if op == '{' else ')'
        depth, quoted = 1, False
        while j < n:
            c = text[j]
            # Quotes only toggle outside braced values.
            if c == '"' and (j == 0 or text[j-1] != '\\'): quoted = not quoted
            if not quoted:
                if c == op: depth += 1
                elif c == close:
                    depth -= 1
                    if depth == 0: break
            j += 1
        if depth: break
        body = text[m.end():j].strip()
        if typ not in ('comment', 'preamble', 'string') and ',' in body:
            key, raw = body.split(',', 1)
            fields, p = {}, 0
            while p < len(raw):
                while p < len(raw) and (raw[p].isspace() or raw[p] == ','): p += 1
                fm = re.match(r'([A-Za-z][A-Za-z0-9_-]*)\s*=', raw[p:])
                if not fm: break
                fname = fm.group(1).lower(); p += fm.end()
                while p < len(raw) and raw[p].isspace(): p += 1
                if p >= len(raw): break
                if raw[p] == '{':
                    try: val, p = read_group(raw, p)
                    except ValueError: break
                elif raw[p] == '"':
                    q, p = p+1, p+1
                    while p < len(raw) and not (raw[p] == '"' and raw[p-1] != '\\'): p += 1
                    val = raw[q:p]; p += 1
                else:
                    vm = re.match(r'[^,\s]+', raw[p:])
                    if not vm: break
                    val = vm.group(0); p += vm.end()
                fields[fname] = val.strip()
            entries[key.strip()] = fields
        i = j+1
    return entries


def _subscript_html(value):
    """Format a formula subscript as HTML, keeping variables italic."""
    value = value.strip().replace('$', '')
    value = re.sub(r'\\(?:mathrm|textrm|text)\s*\{([^{}]*)\}', r'\1', value)
    value = re.sub(r'\\delta\b', 'δ', value)
    value = re.sub(r'\\alpha\b', 'α', value)
    value = re.sub(r'\\pm\b', '±', value)
    value = re.sub(r'([A-Za-z])', r'<i>\1</i>', value)
    return '<sub>' + value + '</sub>'


def chemical_formula_to_text(formula):
    """Convert mhchem-like formula syntax to upright text with HTML subscripts.

    This deliberately avoids putting whole chemical formulae into math mode:
    element symbols and stoichiometric numbers are ordinary text, while
    subscripts are represented with HTML <sub> tags.
    """
    formula = formula.strip().replace('$', '')
    formula = formula.replace(r'\\ ', ' ').replace(r'\\,', '')
    formula = re.sub(r'\\(?:mathrm|textrm|text)\s*\{([^{}]*)\}', r'\1', formula)
    # Consume element symbols and their optional subscripts.
    token = re.compile(r'([A-Z][a-z]?)(?:_\{([^{}]*)\}|_([A-Za-z0-9.+-]))?')
    out, pos = [], 0
    for m in token.finditer(formula):
        if m.start() > pos:
            out.append(formula[pos:m.start()])
        symbol = m.group(1)
        out.append(symbol)
        sub = m.group(2) if m.group(2) is not None else m.group(3)
        if sub is not None:
            out.append(_subscript_html(sub))
        pos = m.end()
    out.append(formula[pos:])
    return ''.join(out)

def replace_ce(s):
    r"""Convert balanced \\ce{...} groups to correctly formatted math."""
    token = re.compile(r'\\ce\s*\{')
    pos = 0
    while True:
        m = token.search(s, pos)
        if not m:
            break
        try:
            content, end = read_group(s, m.end()-1)
        except ValueError:
            pos = m.end()
            continue
        converted = chemical_formula_to_text(content)
        s = s[:m.start()] + converted + s[end:]
        pos = m.start() + len(converted)
    return s


def protect_math(s):
    """Temporarily protect complete $...$ spans from text-mode cleanup."""
    spans = []
    def hold(match):
        spans.append(match.group(0))
        return f'@@MATHSPAN{len(spans)-1}@@'
    return re.sub(r'(?<!\\)\$(?!\$).*?(?<!\\)\$', hold, s), spans


def normalise_accents(s):
    """Decode common BibTeX accent encodings, including M{\\"{u}}ller."""
    accents = {
        '"': {'a':'ä','o':'ö','u':'ü','A':'Ä','O':'Ö','U':'Ü'},
        "'": {'a':'á','e':'é','i':'í','o':'ó','u':'ú','A':'Á','E':'É','I':'Í','O':'Ó','U':'Ú'},
        '`': {'a':'à','e':'è','i':'ì','o':'ò','u':'ù','A':'À','E':'È','I':'Ì','O':'Ò','U':'Ù'},
        '^': {'a':'â','e':'ê','i':'î','o':'ô','u':'û','A':'Â','E':'Ê','I':'Î','O':'Ô','U':'Û'},
    }
    # M{\\"{u}}ller and f{\\"{u}}r: discard the protective outer brace too.
    for command, mapping in accents.items():
        q = re.escape(command)
        pattern = re.compile(r'\{\\' + q + r'\s*\{\s*\{?([a-zA-Z])\}?\s*\}\}')
        s = pattern.sub(lambda m: mapping.get(m.group(1), m.group(1)), s)
        # Also accept the simpler {\\"{u}} form.
        pattern = re.compile(r'\\' + q + r'\s*\{\s*([a-zA-Z])\s*\}')
        s = pattern.sub(lambda m: mapping.get(m.group(1), m.group(1)), s)
    s = re.sub(r'\\~\s*\{\s*([nN])\s*\}', lambda m: {'n':'ñ','N':'Ñ'}[m.group(1)], s)
    s = re.sub(r'\\c\s*\{\s*([cC])\s*\}', lambda m: {'c':'ç','C':'Ç'}[m.group(1)], s)
    # Remaining TeX grouping braces around a single accented character.
    s = re.sub(r'\{([äöüÄÖÜáéíóúÁÉÍÓÚàèìòùÀÈÌÒÙâêîôûÂÊÎÔÛñÑçÇ])\}', r'\1', s)
    return s


def convert_mixed_chemical_math(s):
    """Convert La$_{...}$Ba$_x$... formula fragments to text + subscripts."""
    element = r'[A-Z][a-z]?'
    sub = r'(?:\$_\{[^$]*\}\$|\$_[A-Za-z0-9.+-]+\$)?'
    pattern = re.compile(r'(?:' + element + sub + r'){2,}')

    def convert(match):
        text = match.group(0)
        token = re.compile(r'(' + element + r')(' + sub + r')')
        pieces = []
        for item in token.finditer(text):
            symbol, raw_sub = item.group(1), item.group(2)
            pieces.append(symbol)
            if raw_sub:
                inner = raw_sub[2:-1]
                if inner.startswith('{') and inner.endswith('}'):
                    inner = inner[1:-1]
                pieces.append(_subscript_html(inner))
        return ''.join(pieces)

    return pattern.sub(convert, s)

def strip_outer_tex_group(s):
    """Remove one protective brace pair enclosing the complete field."""
    s = s.strip()
    if s.startswith('{'):
        try:
            inner, end = read_group(s, 0)
            if end == len(s):
                return inner.strip()
        except ValueError:
            pass
    return s


def replace_tc_contextually(s):
    """Render \\Tc as $T_c$ in text, and T_c inside existing math."""
    parts = re.split(r'(\$[^$]*\$)', s)
    for i, part in enumerate(parts):
        if i % 2:
            parts[i] = re.sub(r'\\Tc\b', 'T_c', part)
        else:
            parts[i] = re.sub(r'\\Tc\b', r'$T_c$', part)
    return ''.join(parts)


def tex_to_md(s):
    s = strip_outer_tex_group(normalise_accents((s or '').strip()))
    # Remove \\allowbreak before parsing adjacent \\ce groups; otherwise the
    # generic TeX-command cleanup can read '\\allowbreakCu' as one command and drop Cu.
    s = re.sub(r'\\allowbreak\b', '', s)
    s = replace_ce(s)

    # Convert TeX typography before protecting math spans. These replacements
    # must also work when the source happens to wrap a single symbol in $...$.
    s = s.replace('---', '—').replace('--', '–')
    # TeX paired quotes: ``opening'' closing -> typographic quotation marks.
    s = s.replace('``', '“').replace("''", '”')
    s = convert_mixed_chemical_math(s)
    s = replace_tc_contextually(s)

    # \approx is used here as a standalone symbol, not as mathematical
    # operator notation; render it as ordinary Unicode text.
    s = s.replace(r'\approx', '≈')
    # An approximation sign is punctuation/operator text here, not a math span.
    s = re.sub(r'\$\s*≈\s*\$', '≈', s)
    s = re.sub(r'\\mathrm\s*\{([^{}]*)\}', r'\1', s)
    s = re.sub(r'\\(?:textrm|text|mbox|ensuremath)\s*\{([^{}]*)\}', r'\1', s)
    s = re.sub(r'\\etal\b', 'et al.', s)
    s = re.sub(r'\\textsubscript\s*\{([^{}]*)\}', r'<sub>\1</sub>', s)
    s = re.sub(r'\\textsuperscript\s*\{([^{}]*)\}', r'<sup>\1</sup>', s)
    s = re.sub(r'\\(?:emph|textit)\s*\{([^{}]*)\}', r'*\1*', s)
    s = re.sub(r'\\textbf\s*\{([^{}]*)\}', r'**\1**', s)

    replacements = {
        r'\pm':'±', r'\alpha':'α', r'\delta':'δ',
        r'\kappa':'κ', r'\rho':'ρ', r'\times':'×',
        r'\leq':'≤', r'\geq':'≥', r'\%':'%',
        r'\&':'&', r'\_':'_',
    }
    for old, new in replacements.items():
        s = s.replace(old, new)

    # Keep any remaining genuine math expressions intact.
    s, math_spans = protect_math(s)
    s = re.sub(r'\\allowbreak\b', '', s)
    s = re.sub(r'\\par\b', ' ', s)
    s = s.replace('\\ ', ' ').replace('\\,', ' ').replace('\\;', ' ')
    s = re.sub(r'\\[A-Za-z@]+\*?', '', s)
    s = s.replace('~', ' ')
    s = re.sub(r'\s+', ' ', s).strip()
    for i, span in enumerate(math_spans):
        s = s.replace(f'@@MATHSPAN{i}@@', span)
    return s

def split_authors(s): return [x.strip() for x in re.split(r'\s+and\s+', s or '') if x.strip()]

def author_name(s):
    s = tex_to_md(s)
    if ',' in s:
        surname, given = [x.strip() for x in s.split(',', 1)]
        initials = ' '.join((w[0] + '.') for w in given.split() if w)
        return (initials + ' ' + surname).strip()
    words = s.split()
    return (words[0][0] + '. ' + ' '.join(words[1:])) if len(words) > 1 else s

def author_list(entry):
    names = split_authors(entry.get('author',''))
    if not names: return 'Unknown author'
    if len(names) > 3: return author_name(names[0]) + ' et al.'
    if len(names) == 1: return author_name(names[0])
    return ', '.join(author_name(x) for x in names[:-1]) + ', and ' + author_name(names[-1])

def author_surname(raw):
    """Return only an author's surname, excluding given names/initials.

    A brace-protected BibTeX author is treated as a corporate/group name and
    retained in full rather than reduced to its final word.
    """
    raw = (raw or '').strip()
    if raw.startswith('{') and raw.endswith('}'):
        return tex_to_md(strip_outer_tex_group(raw)).strip()
    name = tex_to_md(raw).strip()
    if ',' in name:
        # BibTeX 'von Last, First' form: retain the surname/particle part.
        surname = name.split(',', 1)[0].strip()
        return tex_to_md(strip_outer_tex_group(surname)).strip()
    words = name.split()
    if not words:
        return 'Unknown'
    # In the common 'First von Last' form, retain lowercase surname particles
    # immediately preceding the final surname word (e.g. 'van der Waals').
    i = len(words) - 1
    while i > 0 and words[i-1][:1].islower():
        i -= 1
    return ' '.join(words[i:])

def short_author_year(key, bib):
    entry = bib.get(key, {})
    authors = split_authors(entry.get('author', ''))
    surnames = [author_surname(a) for a in authors]
    if not surnames:
        label = 'Unknown author'
    elif len(surnames) > 3:
        label = surnames[0] + ' et al.'
    elif len(surnames) == 1:
        label = surnames[0]
    elif len(surnames) == 2:
        label = surnames[0] + ' and ' + surnames[1]
    else:
        label = ', '.join(surnames[:-1]) + ', and ' + surnames[-1]
    year = tex_to_md(entry.get('year', '').strip())
    return f'{label} ({year})' if year else label

def reference(key, bib, title=True, doi_override=None):
    e = bib.get(key)
    if not e: return f'**Missing BibTeX entry:** `{key}`'
    bits = [author_list(e)]
    journal = tex_to_md(e.get('journal',''))
    volume = tex_to_md(e.get('volume',''))
    pages_raw = strip_outer_tex_group(e.get('pages','')).strip()
    pages = tex_to_md(re.sub(r'-{2,}', '–', pages_raw))
    year = tex_to_md(e.get('year',''))
    if journal: bits.append(f'*{journal}*')
    if volume: bits.append(f'**{volume}**')
    if pages: bits.append(pages.split('–')[0].strip())
    result = ', '.join(bits)
    if year: result += f' ({year})'
    if title and e.get('title'): result += f', “{tex_to_md(e["title"])}”'
    doi = strip_outer_tex_group(doi_override or e.get('doi','')).strip()
    if doi: result += f' ([doi](https://doi.org/{doi}))'
    return result


def main():
    base = Path(__file__).resolve().parent
    ap = argparse.ArgumentParser(description='Export the timeline table and bibliography to Markdown.')
    ap.add_argument('--tex', default=str(base/'Superconductivity_Timeline_table.tex'))
    ap.add_argument('--bib', default=str(base/'SCtimeline_refs.bib'))
    ap.add_argument('--out', default=str(base/'Superconductivity_Timeline_table.md'))
    args = ap.parse_args()
    texpath, bibpath, outpath = map(Path, (args.tex,args.bib,args.out))
    for p in (texpath,bibpath):
        if not p.is_file(): print(f'ERROR: cannot find {p}', file=sys.stderr); return 2
    source = strip_comments(texpath.read_text(encoding='utf-8-sig'))
    bib = parse_bibtex(bibpath.read_text(encoding='utf-8-sig'))
    try: rows = extract_table(source)
    except ValueError as e: print('ERROR:',e,file=sys.stderr); return 2

    # Derive family labels and marker shapes from the current source, rather than
    # maintaining a second hard-coded family list in the exporter.
    family_labels, family_shapes = {}, {}
    for m in re.finditer(r'\\SCdeffamily\s*', source):
        try:
            vals, pos = [], m.end()
            for _ in range(5):
                v, pos = read_group(source,pos); vals.append(v.strip())
            family_labels[vals[0]] = vals[1]; family_shapes[vals[0]] = vals[2]
        except ValueError: pass

    keys, missing, warnings = [], [], []
    for row in rows:
        candidates = []
        if row.get('citelabel'): candidates.append(row['citelabel'].strip())
        combined = ' '.join(row.values())
        for m in re.finditer(r'\\(?:cite|fullcite|fullcitewithouttitle|citeauthor)\s*\{([^{}]*)\}', combined):
            candidates.extend(x.strip() for x in m.group(1).split(',') if x.strip())
        for key in candidates:
            if key not in keys: keys.append(key)
            if key not in bib and key not in missing: missing.append(key)
    numbers = {key:i+1 for i,key in enumerate(keys)}

    def replace_cites(text):
        # Collapse \cite{key}~\fullcite{key} (and the without-title variant)
        # into one cite command; the complete reference lives in one footnote.
        pair = re.compile(
            r'\\cite\s*\{([^{}]*)\}(?:\s|~|\\,|\\;)*'
            r'\\(?:fullcite|fullcitewithouttitle)\s*\{\1\}'
        )
        text = pair.sub(lambda m: r'\cite{' + m.group(1) + '}', text)
        pattern = re.compile(r'\\(fullcitewithouttitle|fullcite|citeauthor|cite)\s*\{([^{}]*)\}')
        def sub(m):
            cmd = m.group(1)
            ks = [x.strip() for x in m.group(2).split(',') if x.strip()]
            rendered = []
            for key in ks:
                if cmd == 'citeauthor':
                    rendered.append(author_list(bib.get(key, {})))
                else:
                    rendered.append(f'[^{numbers.get(key, "?")}]' + short_author_year(key, bib))
            return ', '.join(rendered)
        return pattern.sub(sub, text)
    def val(s): return tex_to_md(replace_cites(s or ''))
    def cell(s): return s.replace('|',r'\|').replace('\n',' ').strip()

    months=['','Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec']
    def date(row):
        y=row.get('year','').strip(); mo=row.get('month','').strip(); d=row.get('day','').strip()
        if mo.isdigit() and 1<=int(mo)<=12:
            result=f'{y}-{int(mo):02d}' + (f'-{int(d):02d}' if d.isdigit() else '')
        else: result=y
        if row.get('datenote'): result += ' ('+val(row['datenote'])+')'
        return result

    out=['# Superconductivity timeline: data-point table','',
         'This table accompanies the superconductivity timeline figure. It lists the reported data points and the information used to place and classify them.','',
         '## Marker legend','',
         '- **Standard (`std`)** — the normal marker for the relevant superconducting family.',
         '- **Pressure (`pressure`)** — the pressure-data variant of the family marker.',
         '- **In question (`inq`)** — a dashed/outlined marker used for a questionable or not-yet-established assignment.','',
         'References use linked footnote markers followed by compact author–year labels; each full reference is listed once below.','',
         '**Status:** ✓ verified; ○ to check; ⚑ decision pending. Any following text describes the remaining task.','']
    grouped=OrderedDict()
    for row in rows: grouped.setdefault(row.get('family','other').strip(),[]).append(row)
    for fam, items in grouped.items():
        out += [f'## {family_labels.get(fam,fam)}','',
                '| Marker | Material | Published | $T_c$ / pressure | $T_c$ criterion | Reference | Notes | Status |',
                '|:--|:--|:--|:--|:--|:--|:--|:--|']
        for r in items:
            material=val(r.get('material',''))
            if r.get('detail'):
                detail_raw = r['detail'].strip()
                # Some older entries write formulae directly in TeX math mode
                # instead of using \ce. Convert those as one chemical formula.
                if '$' in detail_raw and r'\ce' not in detail_raw and not re.search(r'\b(with|film|structure|under|type|sample)\b|/', detail_raw, re.I):
                    detail_raw = chemical_formula_to_text(detail_raw)
                material += '<br><small>'+val(detail_raw)+'</small>'
            tc=val(r.get('Tc','')); pressure=val(r.get('pressure',''))
            if pressure: tc += (' ' if tc else '') + '@ '+pressure+' GPa'
            elif tc and not re.search(r'\bK\b',tc): tc += ' K'
            criterion=val(r.get('crit',''))
            if r.get('critalt'): criterion += ('; ' if criterion else '')+val(r['critalt'])
            key=r.get('citelabel','').strip()
            # One footnote per unique BibTeX key; compact surname-year text
            # follows the superscript marker without an intervening space.
            ref = (f'[^{numbers[key]}]' + short_author_year(key, bib) if key in numbers else '')
            if r.get('refnote'): ref += ' ' + val(r['refnote'])
            notes=val(r.get('notes') or r.get('shortnote',''))
            status=val(r.get('status',''))
            status={'ok':'✓','check':'○','decide':'⚑'}.get(status,status)
            if r.get('todo'): status += (' ' if status else '')+val(r['todo'])
            out.append('| '+' | '.join(cell(x) for x in [r.get('marker',''),material,date(r),tc,criterion,ref,notes,status])+' |')
        out.append('')
    # GitHub-style footnote definitions provide the full references and the
    # automatic backlinks to each marker in the Reference column.
    row_dois = {}
    for row in rows:
        k = row.get('citelabel', '').strip()
        d = strip_outer_tex_group(row.get('doi', '')).strip()
        if k and d and k not in row_dois: row_dois[k] = d
    for key in keys: out.append(f'[^{numbers[key]}]: {reference(key,bib,True,doi_override=row_dois.get(key) or None)}')
    out += ['', '---','',f'*Generated with the `export_timeline_table_markdown_v7.py` script using `{texpath.name}` and `{bibpath.name}`. Run the script again to incorporate changes to either source file.*','']
    outpath.parent.mkdir(parents=True,exist_ok=True)
    outpath.write_text('\n'.join(out),encoding='utf-8')

    # Diagnostics: fields, citation resolution, source macros used in actual data.
    for i,r in enumerate(rows,1):
        unknown=set(r)-FIELDS
        if unknown: warnings.append(f'Row {i} ({r.get("material","?")}): unknown fields {sorted(unknown)}')
        if not r.get('material'): warnings.append(f'Row {i}: missing material')
        if not r.get('citelabel'): warnings.append(f'Row {i} ({r.get("material","?")}): no citelabel')
    data=' '.join(' '.join(r.values()) for r in rows)
    macros=set(re.findall(r'\\([A-Za-z@]+)',data))
    handled=set('ce Tc etal textsubscript textsuperscript emph textit textbf mathrm mathbf mathit textrm text mbox ensuremath approx pm alpha delta kappa rho times leq geq allowbreak par cite citeauthor fullcite fullcitewithouttitle'.split())
    unknown=sorted(macros-handled)
    if unknown: warnings.append('Macros in table data not explicitly converted: '+', '.join('\\'+x for x in unknown))
    if missing: warnings.append('Missing BibTeX entries: '+', '.join(missing))
    print(f'Created: {outpath}')
    print(f'Rows exported: {len(rows)}')
    print(f'Families: {len(grouped)}')
    print(f'Unique references: {len(keys)}')
    if warnings:
        print('\nCHECKS / WARNINGS:')
        for w in warnings: print(' - '+w)
    else: print('Checks: no missing references, unknown fields, or unrecognised data macros detected.')
    return 0

if __name__=='__main__': raise SystemExit(main())
