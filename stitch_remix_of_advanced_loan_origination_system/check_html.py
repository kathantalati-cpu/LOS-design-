from html.parser import HTMLParser
import sys

class MyHTMLParser(HTMLParser):
    def __init__(self):
        super().__init__()
        self.tags = []
        self.void_elements = {"area", "base", "br", "col", "embed", "hr", "img", "input", "link", "meta", "param", "source", "track", "wbr"}

    def handle_starttag(self, tag, attrs):
        if tag not in self.void_elements:
            self.tags.append((tag, self.getpos()))

    def handle_endtag(self, tag):
        if tag not in self.void_elements:
            if not self.tags:
                print(f"Error: Closing tag {tag} found without matching start tag at line {self.getpos()[0]}")
            else:
                last_tag, pos = self.tags.pop()
                if last_tag != tag:
                    print(f"Error: Mismatched tags! Expected </{last_tag}> (opened at {pos[0]}), but found </{tag}> at line {self.getpos()[0]}")
                    self.tags.append((last_tag, pos)) # Push it back to try to recover

parser = MyHTMLParser()
with open("del_capital_live_transfer_control_center/Loan.html", "r", encoding="utf-8") as f:
    parser.feed(f.read())

if parser.tags:
    print(f"Error: Unclosed tags remaining: {[t for t, _ in parser.tags]}")
else:
    print("HTML looks well-formed!")
