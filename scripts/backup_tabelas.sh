#!/bin/bash
# backup_tabelas.sh
# Equivalente Linux do backup_tabelas.bat (Pratica 3 do roteiro)
# Gera backups logicos (mysqldump) das tabelas categorias, fornecedores
# e produtos, mais um dump conjunto. Usa o login-path seguro configurado
# na etapa de Conexao Segura (sem senha em texto no script).

BASE="$HOME/AulaBackup"
BANCO="db_techestoque"
LOGIN_PATH="aula_backup"
DESTINO="$BASE/backups/tabelas"
LOG="$BASE/logs/backup_tabelas.log"

DATAHORA=$(date +%Y-%m-%d_%H-%M-%S)
PASTA_BACKUP="$DESTINO/tabelas_$DATAHORA"

mkdir -p "$PASTA_BACKUP"

{
  echo "=================================================="
  echo "Inicio do backup: $(date)"
} >> "$LOG"

echo "Gerando backup de categorias..."
mysqldump --login-path="$LOGIN_PATH" --single-transaction --skip-lock-tables "$BANCO" categorias > "$PASTA_BACKUP/categorias.sql" 2>> "$LOG"
if [ $? -ne 0 ]; then echo "ERRO durante o backup."; echo "Falha: $(date)" >> "$LOG"; exit 1; fi

echo "Gerando backup de fornecedores..."
mysqldump --login-path="$LOGIN_PATH" --single-transaction --skip-lock-tables "$BANCO" fornecedores > "$PASTA_BACKUP/fornecedores.sql" 2>> "$LOG"
if [ $? -ne 0 ]; then echo "ERRO durante o backup."; echo "Falha: $(date)" >> "$LOG"; exit 1; fi

echo "Gerando backup de produtos..."
mysqldump --login-path="$LOGIN_PATH" --single-transaction --skip-lock-tables "$BANCO" produtos > "$PASTA_BACKUP/produtos.sql" 2>> "$LOG"
if [ $? -ne 0 ]; then echo "ERRO durante o backup."; echo "Falha: $(date)" >> "$LOG"; exit 1; fi

echo "Gerando backup conjunto..."
mysqldump --login-path="$LOGIN_PATH" --single-transaction --skip-lock-tables "$BANCO" categorias fornecedores produtos > "$PASTA_BACKUP/cadastros.sql" 2>> "$LOG"
if [ $? -ne 0 ]; then echo "ERRO durante o backup."; echo "Falha: $(date)" >> "$LOG"; exit 1; fi

echo "Backup concluido com sucesso."
echo "Sucesso: $(date)" >> "$LOG"

{
  echo "Termino: $(date)"
  echo "=================================================="
} >> "$LOG"

echo "Arquivos gerados em: $PASTA_BACKUP"
echo "Log salvo em: $LOG"
