#!/bin/bash
# ============================================================
#  KaoutarCare — build, deploy & run on Tomcat 11 + Postgres
#  Usage:  ./run.sh          (build + deploy + start)
#          ./run.sh stop     (stop the server)
#          ./run.sh seed     (load the fake data)
# ============================================================
set -e

export JAVA_HOME=/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home
export CATALINA_HOME=/opt/homebrew/opt/tomcat/libexec
export CATALINA_BASE=/tmp/clinica-tomcat
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8091

stop_tomcat() {
  [ -x "$CATALINA_HOME/bin/catalina.sh" ] && "$CATALINA_HOME/bin/catalina.sh" stop 2>/dev/null || true
  sleep 3
}

case "$1" in
  stop)
    echo "⏹  Arrêt de Tomcat..."
    stop_tomcat
    echo "✅ Arrêté."
    exit 0
    ;;
  seed)
    echo "🌱 Chargement des données..."
    PGPASSWORD=12345 psql -h localhost -U postgres -d cliniqueDigital -f "$PROJECT_DIR/seed_data.sql"
    echo "✅ Données chargées."
    exit 0
    ;;
esac

# 0) Base de données (créée si absente)
PGPASSWORD=12345 psql -h localhost -U postgres -tc \
  "SELECT 1 FROM pg_database WHERE datname='cliniqueDigital'" | grep -q 1 || \
  PGPASSWORD=12345 psql -h localhost -U postgres -c 'CREATE DATABASE "cliniqueDigital" OWNER postgres;'

# 1) Build du WAR
echo "🔨 Build Maven..."
cd "$PROJECT_DIR"
mvn -q -DskipTests clean package

# 2) Préparer l'instance Tomcat isolée (port $PORT)
echo "📦 Déploiement..."
stop_tomcat
mkdir -p "$CATALINA_BASE"/{conf,logs,temp,webapps,work}
cp "$CATALINA_HOME"/conf/{server.xml,web.xml,context.xml,tomcat-users.xml,catalina.policy,catalina.properties,logging.properties} "$CATALINA_BASE/conf/" 2>/dev/null || true
# ports uniques (shutdown 8006, http 8091) pour ne pas gêner un autre Tomcat
sed -i '' 's/<Server port="8005"/<Server port="8006"/'      "$CATALINA_BASE/conf/server.xml" 2>/dev/null || true
sed -i '' 's/<Connector port="8080"/<Connector port="8091"/' "$CATALINA_BASE/conf/server.xml" 2>/dev/null || true
sed -i '' 's/<Connector port="8090"/<Connector port="8091"/' "$CATALINA_BASE/conf/server.xml" 2>/dev/null || true
rm -rf "$CATALINA_BASE"/webapps/ROOT "$CATALINA_BASE"/webapps/ROOT.war "$CATALINA_BASE"/work/*
cp "$PROJECT_DIR/target/Clinica.war" "$CATALINA_BASE/webapps/ROOT.war"

# 3) Démarrage
"$CATALINA_HOME/bin/catalina.sh" start
echo ""
echo "🚀 Application lancée : http://localhost:$PORT"
echo "   Logs : tail -f $CATALINA_BASE/logs/catalina.out"
echo "   Stop : ./run.sh stop"
