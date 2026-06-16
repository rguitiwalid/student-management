@echo off
cd /d C:\Users\rguit\Desktop\lab-1\lab-1
echo Restarting WildFly to fix mount...
docker compose restart wildfly
timeout /t 15 /nobreak
echo Building...
docker compose exec dev mvn clean package -q
echo Deploying...
docker compose exec wildfly rm -f /opt/jboss/wildfly/standalone/deployments/ROOT.war.deployed
docker cp target\ROOT.war lab-1-wildfly-1:/opt/jboss/wildfly/standalone/deployments/ROOT.war
docker compose exec wildfly touch /opt/jboss/wildfly/standalone/deployments/ROOT.war.dodeploy
echo Waiting 30s for deployment...
timeout /t 30 /nobreak
echo Done! Open http://localhost:8080/students
pause
