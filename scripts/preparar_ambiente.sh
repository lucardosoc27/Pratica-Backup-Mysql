#!/bin/bash
# preparar_ambiente.sh
# Equivalente Linux do preparar_ambiente.bat do roteiro de backup MySQL
# Cria a estrutura de pastas usada nas 4 praticas do laboratorio

BASE="$HOME/AulaBackup"

echo "=== Preparacao do ambiente de backup ==="
echo "Base: $BASE"

mkdir -p "$BASE/scripts"
mkdir -p "$BASE/dados"
mkdir -p "$BASE/backups/arquivos"
mkdir -p "$BASE/backups/fisico"
mkdir -p "$BASE/backups/tabelas"
mkdir -p "$BASE/backups/completo"
mkdir -p "$BASE/logs"
mkdir -p "$BASE/restauracao"

echo ""
echo "Estrutura criada com sucesso:"
echo ""
tree "$BASE" 2>/dev/null || find "$BASE" -print | sed "s|$BASE|AulaBackup|"

echo ""
echo "Pronto. Salve os proximos scripts (.sh) dentro de $BASE/scripts/"
