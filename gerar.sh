#!/usr/bin/env bash
# Regera o index.html a partir da prévia da calculadora.
#
# A fonte é ../calculadora-br.html, que sai do plugin WordPress
# (../wordpress/plugin-propspeed-calculadora/). Esse arquivo nasceu para o
# wrapper de Artifact e não tem <!doctype>/<head>/<body> — este script só
# acrescenta o esqueleto que uma página hospedada precisa. Nada do conteúdo,
# do modelo de cálculo ou do CSS é tocado.
set -euo pipefail
cd "$(dirname "$0")"
FONTE=../calculadora-br.html

{
  cat cabecalho.html
  tail -n +2 "$FONTE"   # linha 1 é o <title> antigo, substituído pelo do <head>
  printf '</body>\n</html>\n'
} > index.html

echo "index.html regerado — $(du -h index.html | cut -f1)"
