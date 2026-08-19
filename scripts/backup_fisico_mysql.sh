#!/bin/bash
# backup_fisico_mysql.sh
# Equivalente Linux do backup_fisico_mysql.bat (Pratica 2 do roteiro)
#
# ATENCAO: este script para e reinicia o servico do MySQL de verdade.
# So execute em ambiente de laboratorio/testes, nunca em producao.
# Precisa ser rodado com sudo, pois /var/lib/mysql so pode ser lido
# pelo usuario "mysql" e pelo root.

if [ "$EUID" -ne 0 ]; then
  echo "ERRO: este script precisa ser executado como administrador."
  echo "Uso: sudo ./backup_fisico_mysql.sh"
  exit 1
fi

# Descobre o usuario "dono" da pasta AulaBackup mesmo rodando com sudo,
# para o backup nao ficar com dono "root" no final.
REAL_USER="${SUDO_USER:-$(whoami)}"
BASE="/home/$REAL_USER/AulaBackup"

SERVICO="mysql"
ORIGEM="/var/lib/mysql"
DESTINO="$BASE/backups/fisico"
LOG="$BASE/logs/backup_fisico_mysql.log"

DATAHORA=$(date +%Y-%m-%d_%H-%M-%S)
PASTA_BACKUP="$DESTINO/mysql_fisico_$DATAHORA"

{
  echo "=================================================="
  echo "Inicio: $(date)"
  echo "Servico: $SERVICO"
} >> "$LOG"

if [ ! -d "$ORIGEM" ]; then
  echo "ERRO: Diretorio de dados nao encontrado."
  echo "Diretorio inexistente: $ORIGEM" >> "$LOG"
  exit 1
fi

mkdir -p "$PASTA_BACKUP"

echo "Interrompendo o servico MySQL..."
systemctl stop "$SERVICO" >> "$LOG" 2>&1

if [ $? -ne 0 ]; then
  echo "Nao foi possivel interromper o MySQL."
  echo "Verifique se o nome do servico esta correto (systemctl status mysql)." >> "$LOG"
  exit 2
fi

echo "Copiando os arquivos fisicos..."
rsync -av --stats "$ORIGEM/" "$PASTA_BACKUP/" >> "$LOG" 2>&1
RESULTADO=$?

echo "Reiniciando o MySQL..."
systemctl start "$SERVICO" >> "$LOG" 2>&1

if [ $RESULTADO -eq 0 ]; then
  echo "Backup fisico concluido."
  echo "Resultado da copia: sucesso. Codigo $RESULTADO" >> "$LOG"
else
  echo "A copia apresentou erro. Consulte o log."
  echo "Resultado da copia: erro. Codigo $RESULTADO" >> "$LOG"
fi

# Devolve a pasta de backup e o log para o dono real (nao root)
chown -R "$REAL_USER":"$REAL_USER" "$PASTA_BACKUP"
chown "$REAL_USER":"$REAL_USER" "$LOG"

{
  echo "Termino: $(date)"
  echo "=================================================="
} >> "$LOG"

echo "Log salvo em: $LOG"
