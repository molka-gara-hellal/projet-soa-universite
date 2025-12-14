@echo off
echo D?marrage du Course Service SOAP...
echo.
echo URL du service: http://localhost:8083/courseService
echo WSDL: http://localhost:8083/courseService?wsdl
echo.
echo Appuyez sur Ctrl+C pour arr?ter
echo.

java -cp "target\classes;C:\Users\%USERNAME%\.m2\repository\*\*" com.universite.soa.MainApplication
