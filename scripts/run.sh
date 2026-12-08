#!/usr/bin/env bash
# Compila o projeto, instala o Tomcat 11 (se preciso) e inicia a aplicação em http://localhost:8080
set -e
cd "$(dirname "$0")/.."

TOMCAT_VERSION=11.0.5
TOMCAT_HOME="$HOME/tomcat-$TOMCAT_VERSION"

echo ">> Aguardando o PostgreSQL em localhost:5432..."
for i in $(seq 1 60); do
  if (echo > /dev/tcp/localhost/5432) 2>/dev/null; then break; fi
  sleep 2
done

echo ">> Compilando o projeto..."
if command -v mvn >/dev/null 2>&1; then
  mvn -q -DskipTests package
else
  bash ./mvnw -q -DskipTests package
fi

if [ ! -d "$TOMCAT_HOME" ]; then
  echo ">> Baixando o Tomcat $TOMCAT_VERSION..."
  curl -fsSL "https://archive.apache.org/dist/tomcat/tomcat-11/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz" -o /tmp/tomcat.tar.gz
  mkdir -p "$TOMCAT_HOME"
  tar -xzf /tmp/tomcat.tar.gz -C "$TOMCAT_HOME" --strip-components=1
fi

# garante que não há outra instância rodando e publica o WAR na raiz (/)
"$TOMCAT_HOME/bin/shutdown.sh" >/dev/null 2>&1 || true
sleep 2
rm -rf "$TOMCAT_HOME/webapps/ROOT" "$TOMCAT_HOME/webapps/ROOT.war"
cp target/prova.war "$TOMCAT_HOME/webapps/ROOT.war"

# tenta deixar a porta 8080 pública (se não funcionar, faça manualmente na aba PORTAS)
if [ -n "$CODESPACE_NAME" ]; then
  ( sleep 30; gh codespace ports visibility 8080:public -c "$CODESPACE_NAME" >/dev/null 2>&1 || true ) &
fi

echo ">> Iniciando o Tomcat..."
exec "$TOMCAT_HOME/bin/catalina.sh" run
