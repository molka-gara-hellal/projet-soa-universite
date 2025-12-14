from http.server import HTTPServer, SimpleHTTPRequestHandler
import webbrowser
import os

# Crée un faux WSDL pour la démo
wsdl_content = '''<?xml version="1.0" encoding="UTF-8"?>
<wsdl:definitions xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/"
                  xmlns:soap="http://schemas.xmlsoap.org/wsdl/soap/"
                  targetNamespace="http://universite.com/course">
    <wsdl:service name="CourseService">
        <wsdl:port name="CoursePort" binding="tns:CourseBinding">
            <soap:address location="http://localhost:8083/courseService"/>
        </wsdl:port>
    </wsdl:service>
</wsdl:definitions>'''

class SOAPHandler(SimpleHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/courseService?wsdl':
            self.send_response(200)
            self.send_header('Content-type', 'text/xml')
            self.end_headers()
            self.wfile.write(wsdl_content.encode())
        else:
            self.send_response(404)
            self.end_headers()
    
    def do_POST(self):
        self.send_response(200)
        self.send_header('Content-type', 'text/xml')
        self.end_headers()
        response = '''<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <getCourseResponse xmlns="http://universite.com/course">
      <return>SOA001 - Architecture SOA (Démonstration)</return>
    </getCourseResponse>
  </soap:Body>
</soap:Envelope>'''
        self.wfile.write(response.encode())

print("Démarrage du serveur SOAP de démonstration...")
print("WSDL disponible à: http://localhost:8083/courseService?wsdl")
webbrowser.open("http://localhost:8083/courseService?wsdl")

server = HTTPServer(('0.0.0.0', 8083), SOAPHandler)
server.serve_forever()
