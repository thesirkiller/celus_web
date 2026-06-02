#!/bin/bash
# Script para iniciar o servidor de desenvolvimento web do Celus Admin

echo "🚀 Iniciando o servidor de desenvolvimento do Celus Admin..."
echo "📍 O aplicativo estará disponível em: http://localhost:8080"
echo "--------------------------------------------------------"

~/development/flutter/bin/flutter run -d web-server --web-port=8080 --web-hostname=0.0.0.0
