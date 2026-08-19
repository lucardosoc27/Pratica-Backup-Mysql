#!/bin/bash
# backup_arquivos.sh
# Equivalente Linux do backup_arquivos.bat (Pratica 1 do roteiro)
# Copia os arquivos do projeto (pasta dados/) usando rsync no lugar do ROBOCOPY

BASE="$HOME/AulaBackup"
ORIGEM="$BASE/dados"
DESTINO="$BASE/backups/arquivos"
LOG="$BASE/logs/backup_arquivos.log"

DATAHORA=$(date +%Y-%m-%d_%H-%M-%S)
PASTA_BACKUP="$DESTINO/backup_$DATAHORA"

{
  echo "=================================================="
  echo "Inicio: $(date)"
  echo "Origem: $ORIGEM"
  echo "Destino: $PASTA_BACKUP"
} >> "$LOG"

if [ ! -d "$ORIGEM" ]; then
  echo "ERRO: A pasta de origem nao existe."
  echo "ERRO: Pasta de origem inexistente." >> "$LOG"
  exit 1
fi

mkdir -p "$PASTA_BACKUP"

# -a  = modo arquivo (preserva permissoes, dono, timestamps -> equivalente ao /COPY:DAT)
# -v  = mostra os arquivos copiados no log
# --stats = resumo estatistico ao final (equivalente ao relatorio do ROBOCOPY)
rsync -av --stats "$ORIGEM/" "$PASTA_BACKUP/" >> "$LOG" 2>&1

RESULTADO=$?

if [ $RESULTADO -eq 0 ]; then
  echo "Backup concluido com sucesso."
  echo "Resultado: sucesso. Codigo $RESULTADO" >> "$LOG"
else
  echo "O backup apresentou erro. Consulte o arquivo de log."
  echo "Resultado: erro. Codigo $RESULTADO" >> "$LOG"
fi

{
  echo "Termino: $(date)"
  echo "=================================================="
} >> "$LOG"

echo "Log salvo em: $LOG"
