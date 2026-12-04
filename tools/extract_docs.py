import sys, pathlib, pypdf, docx
src = pathlib.Path(sys.argv[1]); out = pathlib.Path(sys.argv[2]); out.mkdir(parents=True, exist_ok=True)
for f in src.rglob("*"):
    t = None
    try:
        if f.suffix.lower() == ".pdf":
            r = pypdf.PdfReader(str(f))
            t = "\n".join(f"[page {i+1}]\n" + (p.extract_text() or "") for i, p in enumerate(r.pages))
        elif f.suffix.lower() == ".docx":
            d = docx.Document(str(f))
            parts = [p.text for p in d.paragraphs]
            for tb in d.tables:
                for row in tb.rows:
                    parts.append(" | ".join(c.text.strip() for c in row.cells))
            t = "\n".join(parts)
    except Exception as e:
        t = f"ERROR {e}"
    if t is not None:
        (out / (f.stem + ".txt")).write_text(t, encoding="utf-8")
        print(f"{f.name}: {len(t)} chars")
