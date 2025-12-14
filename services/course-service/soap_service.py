from spyne import Application, ServiceBase, rpc, Unicode, Integer
from spyne.model.complex import Iterable
from spyne.protocol.soap import Soap11
from spyne.server.wsgi import WsgiApplication
from wsgiref.simple_server import make_server

class CourseService(ServiceBase):
    @rpc(Unicode, Unicode, Integer, _returns=Unicode)
    def addCourse(ctx, title, description, credits):
        return f"Cours ajouté: {title} ({credits} crédits)"

    @rpc(_returns=Iterable(Unicode))
    def getAllCourses(ctx):
        courses = [
            "Architecture SOA - 4 crédits",
            "Services Web - 3 crédits", 
            "Docker & Conteneurisation - 3 crédits",
            "Cloud Computing - 4 crédits"
        ]
        for course in courses:
            yield course

    @rpc(Integer, _returns=Unicode)
    def getCourseById(ctx, course_id):
        courses = {
            1: "Architecture SOA - 4 crédits",
            2: "Services Web - 3 crédits",
            3: "Docker & Conteneurisation - 3 crédits"
        }
        return courses.get(course_id, "Cours non trouvé")

# Application SOAP
application = Application(
    [CourseService],
    'http://localhost/universite',
    in_protocol=Soap11(validator='lxml'),
    out_protocol=Soap11()
)

# Application WSGI
wsgi_app = WsgiApplication(application)

if __name__ == '__main__':
    print("=" * 60)
    print("🚀 Course Service (SOAP) starting...")
    print(f"📡 URL: http://0.0.0.0:5000")
    print(f"📄 WSDL: http://0.0.0.0:5000/?wsdl")
    print("=" * 60)
    
    try:
        server = make_server('0.0.0.0', 5000, wsgi_app)
        print("✅ Service démarré avec succès!")
        server.serve_forever()
    except Exception as e:
        print(f"❌ Erreur: {e}")
        import traceback
        traceback.print_exc()
