#!/bin/bash
# backup_completo.sh
# Equivalente Linux do backup_completo.bat (Pratica 4 do roteiro)
# Gera um dump completo do banco (estrutura + dados + rotinas/triggers/eventos)
# e valida se o arquivo gerado e utilizavel.

BASE="$HOME/AulaBackup"
BANCO="db_techestoque"
LOGIN_PATH="aula_backup"
DESTINO="$BASE/backups/completo"
LOG="$BASE/logs/backup_completo.log"

DATAHORA=$(date +%Y-%m-%d_%H-%M-%S)
ARQUIVO="$DESTINO/${BANCO}_${DATAHORA}.sql"

mkdir -p "$DESTINO"

{
  echo "=================================================="
  echo "Inicio: $(date)"
  echo "Banco: $BANCO"
  echo "Arquivo: $ARQUIVO"
} >> "$LOG"

mysqldump --login-path="$LOGIN_PATH" --single-transaction --routines --events --triggers \
  --databases "$BANCO" > "$ARQUIVO" 2>> "$LOG"

if [ $? -ne 0 ]; then
  echo "ERRO: Nao foi possivel gerar o backup."
  echo "Falha ao gerar o dump: $(date)" >> "$LOG"
  exit 1
fi

TAMANHO=$(stat -c%s "$ARQUIVO")

if [ "$TAMANHO" -eq 0 ]; then
  echo "ERRO: O arquivo foi criado, mas esta vazio."
  echo "Arquivo vazio: $ARQUIVO" >> "$LOG"
  exit 2
fi

if ! grep -q "CREATE TABLE" "$ARQUIVO"; then
  echo "ALERTA: CREATE TABLE nao foi localizado."
  echo "CREATE TABLE nao encontrado em: $ARQUIVO" >> "$LOG"
  exit 3
fi

echo "Backup concluido com sucesso."
echo "Tamanho: $TAMANHO bytes"
echo "Sucesso. Tamanho: $TAMANHO bytes" >> "$LOG"

{
  echo "Termino: $(date)"
  echo "=================================================="
} >> "$LOG"

echo "Arquivo gerado em: $ARQUIVO"
echo "Log salvo em: $LOG"
