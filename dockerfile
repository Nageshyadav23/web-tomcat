FROM tomcat
RUN rm -rf /usr/local/tomcat/webapps
COPY target/*.war /usr/local/tomcat/webapps/myweb.war
EXPOSE 8080
CMD ['catilina.sh' ,'-g','run']
