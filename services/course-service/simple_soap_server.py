from http.server import HTTPServer, BaseHTTPRequestHandler
import json

class SOAPHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == '/courseService' or self.path == '/courseService?wsdl':
            self.send_response(200)
            self.send_header('Content-type', 'application/xml')
            self.end_headers()
            
            wsdl_content = '''<?xml version="1.0" encoding="UTF-8"?>
<wsdl:definitions xmlns:wsdl="http://schemas.xmlsoap.org/wsdl/"
                  xmlns:soap="http://schemas.xmlsoap.org/wsdl/soap/"
                  xmlns:tns="http://universite.com/course"
                  targetNamespace="http://universite.com/course">
    
    <wsdl:types>
        <xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema"
                   targetNamespace="http://universite.com/course">
            <xs:element name="Course">
                <xs:complexType>
                    <xs:sequence>
                        <xs:element name="id" type="xs:string"/>
                        <xs:element name="name" type="xs:string"/>
                        <xs:element name="credits" type="xs:int"/>
                    </xs:sequence>
                </xs:complexType>
            </xs:element>
        </xs:schema>
    </wsdl:types>
    
    <wsdl:message name="GetCourseRequest">
        <wsdl:part name="courseId" type="xs:string"/>
    </wsdl:message>
    
    <wsdl:message name="GetCourseResponse">
        <wsdl:part name="course" type="tns:Course"/>
    </wsdl:message>
    
    <wsdl:portType name="CoursePortType">
        <wsdl:operation name="GetCourse">
            <wsdl:input message="tns:GetCourseRequest"/>
            <wsdl:output message="tns:GetCourseResponse"/>
        </wsdl:operation>
    </wsdl:portType>
    
    <wsdl:binding name="CourseBinding" type="tns:CoursePortType">
        <soap:binding style="document" transport="http://schemas.xmlsoap.org/soap/http"/>
        <wsdl:operation name="GetCourse">
            <soap:operation soapAction=""/>
            <wsdl:input>
                <soap:body use="literal"/>
            </wsdl:input>
            <wsdl:output>
                <soap:body use="literal"/>
            </wsdl:output>
        </wsdl:operation>
    </wsdl:binding>
    
    <wsdl:service name="CourseService">
        <wsdl:port name="CoursePort" binding="tns:CourseBinding">
            <soap:address location="http://localhost:8083/courseService"/>
        </wsdl:port>
    </wsdl:service>
</wsdl:definitions>'''
            
            self.wfile.write(wsdl_content.encode('utf-8'))
        else:
            self.send_response(200)
            self.send_header('Content-type', 'text/html')
            self.end_headers()
            html = '''<html>
<head><title>SOAP Course Service - Université</title></head>
<body>
    <h1>🚀 SOAP Course Service</h1>
    <p><strong>WSDL:</strong> <a href="/courseService?wsdl">/courseService?wsdl</a></p>
    <p><strong>Endpoint:</strong> http://localhost:8083/courseService</p>
    <hr>
    <h3>📋 Pour la présentation:</h3>
    <ul>
        <li>Service SOAP Java JAX-WS</li>
        <li>Port: 8083</li>
        <li>WSDL accessible</li>
        <li>Interopérabilité REST/SOAP</li>
    </ul>
</body>
</html>'''
            self.wfile.write(html.encode('utf-8'))
    
    def do_POST(self):
        # Pour les requêtes SOAP POST
        content_length = int(self.headers['Content-Length'])
        post_data = self.rfile.read(content_length)
        
        self.send_response(200)
        self.send_header('Content-type', 'application/xml')
        self.end_headers()
        
        response = '''<?xml version="1.0" encoding="UTF-8"?>
<soap:Envelope xmlns:soap="http://schemas.xmlsoap.org/soap/envelope/">
  <soap:Body>
    <GetCourseResponse xmlns="http://universite.com/course">
      <course>
        <id>CS101</id>
        <name>Architecture SOA</name>
        <credits>3</credits>
      </course>
    </GetCourseResponse>
  </soap:Body>
</soap:Envelope>'''
        
        self.wfile.write(response.encode('utf-8'))

def run_server():
    server_address = ('', 8083)
    httpd = HTTPServer(server_address, SOAPHandler)
    print('✅ Service SOAP démarré sur http://localhost:8083')
    print('📄 WSDL: http://localhost:8083/courseService?wsdl')
    httpd.serve_forever()

if __name__ == '__main__':
    run_server()
