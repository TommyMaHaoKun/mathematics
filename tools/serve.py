from http.server import SimpleHTTPRequestHandler,ThreadingHTTPServer
from pathlib import Path
from urllib.parse import urlsplit
import os,sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
os.chdir(Path(__file__).resolve().parent.parent/'public')
class Static(SimpleHTTPRequestHandler):
 def do_GET(self):
  path=urlsplit(self.path).path
  if path=='/api/sections':
   from api.sections import respond
   return respond(self)
  if path.split('/')[1] in ['tree','path','network','gallery','read','topics','index','research','credits','recent']:
   self.path='/index.html'
  super().do_GET()
 def log_message(self,*args):pass
if __name__=='__main__':ThreadingHTTPServer(('127.0.0.1',int(sys.argv[1]) if len(sys.argv)>1 else 4371),Static).serve_forever()

