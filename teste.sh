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

if grep -F 'id="promo-terca"' "$f" >/dev/null && grep -F 'Pizza grande por R$ 39,90' "$f" >/dev/null && grep -F 'Válida só às terças' "$f" >/dev/null; then
  echo "OK: promoção de terça por R\$ 39,90 presente"
else echo "ERRO: promoção de terça por R\$ 39,90 não encontrada"; erros=1; fi

if grep -F '<li data-d="0"><span>Domingo</span><span>18h – 23h</span></li>' "$f" >/dev/null && grep -F '0:[18,23]' "$f" >/dev/null && grep -F -- '- Domingo: 18h – 23h' CLAUDE.md >/dev/null; then
  echo "OK: domingo 18h–23h (site, selo e CLAUDE.md)"
else echo "ERRO: domingo 18h–23h não confere"; erros=1; fi

if grep -F 'id="frete-gratis"' "$f" | grep -F 'Entrega grátis em pedidos acima de R$ 80' >/dev/null && grep -F 'Entrega grátis em pedidos acima de R$ 80' CLAUDE.md >/dev/null && grep -F 'todo orçamento daqui pra frente' CLAUDE.md >/dev/null; then
  echo "OK: entrega grátis acima de R\$ 80 (site e CLAUDE.md, inclusive orçamentos)"
else echo "ERRO: regra de entrega grátis não confere"; erros=1; fi

exit $erros
