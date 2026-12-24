#!/bin/bash

aleatorio() {
    shuf -i "$1-$2" -n 1
}

lista=("Cara" "Coroa")

funcaoRepeticao(){
    resultado=$(($(aleatorio 1 2) - 1))

    if [[ "$opcao" == "s" || "$opcao" == "S" ]]; then

        areaDeTrabalho=$(xdg-user-dir DESKTOP)
        pastaCaraOuCoroa="$areaDeTrabalho/caraOuCoroaGame"

        mkdir -p "$pastaCaraOuCoroa"
        echo "${lista[$resultado]}" >> "$pastaCaraOuCoroa/partidas.txt"

    fi

    echo "Face sorteada: ${lista[$resultado]}"

    read -p "Deseja jogar de novo?(S/n)" voltar

    if [[ "$voltar" == "s" || "$voltar" == "S" ]]; then
        funcaoRepeticao
    fi
}

read -p "Deseja salvar os resultado em um arquivo .txt na sua Área de Trabalho?(S/n)" opcao

funcaoRepeticao