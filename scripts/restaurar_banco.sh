#!/bin/bash
# restaurar_banco.sh
# Restaura o backup completo mais recente em um banco de teste separado
# e valida se os dados batem com o banco original.
# Fecha os objetivos "Restaurar um banco de dados" e "Validar se o
# backup e utilizavel" do roteiro (Pratica 4).

BASE="$HOME/AulaBackup"
LOGIN_PATH="aula_backup"
BANCO_ORIGINAL="db_techestoque"
BANCO_RESTAURADO="db_techestoque_restaurado"
ORIGEM_BACKUPS="$BASE/backups/completo"
DESTINO="$BASE/restauracao"
LOG="$BASE/logs/restaurar_banco.log"

mkdir -p "$DESTINO"

{
  echo "=================================================="
  echo "Inicio da restauracao: $(date)"
} >> "$LOG"

# Pega o backup completo mais recente pela data de modificacao
ARQUIVO=$(ls -1t "$ORIGEM_BACKUPS"/*.sql 2>/dev/null | head -n 1)

if [ -z "$ARQUIVO" ]; then
  echo "ERRO: Nenhum backup completo encontrado em $ORIGEM_BACKUPS"
  echo "Nao ha arquivo .sql para restaurar." >> "$LOG"
  exit 1
fi

echo "Usando o backup: $ARQUIVO"
echo "Arquivo usado: $ARQUIVO" >> "$LOG"

cp "$ARQUIVO" "$DESTINO/"

# Remove as linhas de DROP/CREATE DATABASE e USE do dump, para restaurar
# sob um nome de banco diferente sem tocar no banco original.
DUMP_FILTRADO="$DESTINO/dump_filtrado_temp.sql"
grep -v -E "DROP DATABASE|CREATE DATABASE|^USE " "$ARQUIVO" > "$DUMP_FILTRADO"

echo "Recriando o banco de teste $BANCO_RESTAURADO..."
mysql --login-path="$LOGIN_PATH" -e "DROP DATABASE IF EXISTS $BANCO_RESTAURADO;" 2>> "$LOG"
mysql --login-path="$LOGIN_PATH" -e "CREATE DATABASE $BANCO_RESTAURADO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>> "$LOG"

echo "Restaurando o dump..."
mysql --login-path="$LOGIN_PATH" "$BANCO_RESTAURADO" < "$DUMP_FILTRADO" 2>> "$LOG"

if [ $? -ne 0 ]; then
  echo "ERRO: Falha ao restaurar o dump. Consulte o log."
  echo "Falha na restauracao: $(date)" >> "$LOG"
  rm -f "$DUMP_FILTRADO"
  exit 2
fi

rm -f "$DUMP_FILTRADO"

echo ""
echo "Validando: comparando contagem de registros (original x restaurado)..."
echo "" >> "$LOG"
echo "--- Comparacao de registros ---" >> "$LOG"

TABELAS="categorias fornecedores produtos entradas itens_entrada saidas itens_saida"
FALHOU=0

printf "%-16s %-10s %-12s %s\n" "Tabela" "Original" "Restaurado" "Status"
printf "%-16s %-10s %-12s %s\n" "Tabela" "Original" "Restaurado" "Status" >> "$LOG"

for TABELA in $TABELAS; do
  ORIGINAL=$(mysql --login-path="$LOGIN_PATH" -N -e "SELECT COUNT(*) FROM $BANCO_ORIGINAL.$TABELA;")
  RESTAURADO=$(mysql --login-path="$LOGIN_PATH" -N -e "SELECT COUNT(*) FROM $BANCO_RESTAURADO.$TABELA;")

  if [ "$ORIGINAL" == "$RESTAURADO" ]; then
    STATUS="OK"
  else
    STATUS="DIVERGENTE"
    FALHOU=1
  fi

  printf "%-16s %-10s %-12s %s\n" "$TABELA" "$ORIGINAL" "$RESTAURADO" "$STATUS"
  printf "%-16s %-10s %-12s %s\n" "$TABELA" "$ORIGINAL" "$RESTAURADO" "$STATUS" >> "$LOG"
done

echo ""
if [ $FALHOU -eq 0 ]; then
  echo "Restauracao validada com sucesso: todos os registros batem."
  echo "" >> "$LOG"
  echo "Resultado: restauracao validada com sucesso." >> "$LOG"
else
  echo "ALERTA: alguma tabela ficou com contagem diferente. Verifique o log."
  echo "" >> "$LOG"
  echo "Resultado: divergencia encontrada na restauracao." >> "$LOG"
fi

{
  echo "Termino: $(date)"
  echo "=================================================="
} >> "$LOG"

echo ""
echo "Banco de teste usado: $BANCO_RESTAURADO"
echo "Log salvo em: $LOG"
