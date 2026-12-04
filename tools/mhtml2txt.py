"""Convert Confluence 'Export to Word' (.doc MHTML) files to readable text.
Usage: python mhtml2txt.py <input_dir_or_file> <output_dir>
"""
import sys, os, email, re
from email import policy
from html.parser import HTMLParser

BLOCK = {"p", "div", "br", "tr", "h1", "h2", "h3", "h4", "h5", "h6", "table", "ul", "ol"}

class T(HTMLParser):
    def __init__(self):
        super().__init__()
        self.out, self.skip, self.row = [], 0, None
    def handle_starttag(self, tag, a):
        if tag in ("style", "script", "head", "title"):
            self.skip += 1
        elif tag == "li":
            self.out.append("\n- ")
        elif tag == "tr":
            self.out.append("\n| ")
        elif tag in ("td", "th"):
            pass
        elif re.fullmatch(r"h[1-6]", tag):
            self.out.append("\n\n" + "#" * int(tag[1]) + " ")
        elif tag in BLOCK:
            self.out.append("\n")
    def handle_endtag(self, tag):
        if tag in ("style", "script", "head", "title"):
            self.skip = max(0, self.skip - 1)
        elif tag in ("td", "th"):
            self.out.append(" | ")
        elif tag in BLOCK:
            self.out.append("\n")
    def handle_data(self, d):
        if not self.skip:
            self.out.append(d)

def convert(path, outdir):
    with open(path, "rb") as f:
        msg = email.message_from_binary_file(f, policy=policy.default)
    html = None
    for part in msg.walk():
        if part.get_content_type() == "text/html":
            html = part.get_content()
            break
    if html is None:
        print("no html in", path)
        return
    p = T()
    p.feed(html)
    text = "".join(p.out)
    text = re.sub(r"[ \t\xa0]+", " ", text)
    text = re.sub(r"\n\s*\n\s*\n+", "\n\n", text).strip()
    name = os.path.basename(path)
    name = re.sub(r"^[0-9a-f-]{36}-", "", name)
    name = re.sub(r"\.doc$", ".txt", name)
    with open(os.path.join(outdir, name), "w", encoding="utf-8") as o:
        o.write(text)
    print(name, len(text))

if __name__ == "__main__":
    src, out = sys.argv[1], sys.argv[2]
    os.makedirs(out, exist_ok=True)
    files = [os.path.join(src, f) for f in os.listdir(src) if f.lower().endswith(".doc")] if os.path.isdir(src) else [src]
    for f in files:
        convert(f, out)
