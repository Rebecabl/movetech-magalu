#!/bin/bash

ARQUIVO="pedidos.csv"

if [ ! -f "$ARQUIVO" ]; then
    touch "$ARQUIVO"
fi

ID=$(wc -l < "$ARQUIVO")
ID=$((ID + 1))

while true
do
    read -p "Digite o nome do produto: " PRODUTO

    PRODUTO=$(echo "$PRODUTO" | xargs)

    if [ -n "$PRODUTO" ]; then
        break
    fi

    echo "Erro: informe um nome de produto válido."
done

echo "$ID,$PRODUTO" >> "$ARQUIVO"

echo "Pedido #$ID registrado com sucesso!"