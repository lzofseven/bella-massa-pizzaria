#!/usr/bin/env bash
# Confere preços e link do WhatsApp em index.html
cd "$(dirname "$0")" || exit 1
f=index.html
erros=0

precos=$(grep -o 'class="price">R\$ [0-9]*' "$f" | wc -l)
if [ "$precos" -eq 6 ]; then echo "OK: 6 preços encontrados"
else echo "ERRO: esperado 6 preços, encontrado $precos"; erros=1; fi

if grep -E 'id="order"[^>]*href="https://wa\.me/5511999999999(\?|")' "$f" >/dev/null; then
  echo "OK: botão Fazer pedido aponta para wa.me/5511999999999"
else echo "ERRO: botão não aponta para wa.me/5511999999999"; erros=1; fi

exit $erros
