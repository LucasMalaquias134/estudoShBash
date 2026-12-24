#!/bin/bash

verde='\033[0;32m'
amarelo='\033[1;33m'
vermelho='\033[0;31m'
azul='\033[0;34m'
tiracor='\033[0m'

areaDeTrabalho=$(xdg-user-dir DESKTOP)
pastaToListShSalvar="$areaDeTrabalho/pastaToListShSalvar"

mkdir -p "$pastaToListShSalvar" && touch "$pastaToListShSalvar/arquivoParaSalvar.txt"


funcaoRepeticao(){

    tamanho=`wc -l < "$pastaToListShSalvar/arquivoParaSalvar.txt"`

    echo -e "$azul|------------------------------------------------------------------------------------------------------------|
|                                            To-do List interativa                                           |
|------------------------------------------------------------------------------------------------------------|
|1. Listar suas Tarefas                                                                                      |
|2. Criar novas Tarefas                                                                                      |
|3. Remover alguma tarefa                                                                                    |
|4. Cancelar                                                                                                 |
|------------------------------------------------------------------------------------------------------------|
    $tiracor"

    read -p 'Selecione uma opção: ' opcao

    case $opcao in 
        1)
            echo -e "\n$azul|------------------------------------------------------------------------------------------------------------|
|                                            Listagem                                                        |
|------------------------------------------------------------------------------------------------------------|
    $tiracor"

        if (($tamanho==0)); then
            echo -e "$amarelo\nSem nada para listar! Voltando...$tiracor"
            read -p "Continuar?(qualquer tecla)" pass
            echo -e "\n"
            funcaoRepeticao
        else
            echo -e "$(nl "$pastaToListShSalvar/arquivoParaSalvar.txt")\n"
            read -p "Continuar?(qualquer tecla)" pass
            echo -e "\n"
            funcaoRepeticao
        fi

        ;;
        2)
            echo -e "$azul\nPreencha as seguintes informações: $tiracor"
            read -p "Nome da tarefa : " tarefa
            read -p "Horário de dia : " data
            
            resultado="Tarefa: $tarefa         Data: $data"
            echo "$resultado" >> "$pastaToListShSalvar/arquivoParaSalvar.txt"

            echo -e "$verde\nSalvo com Sucesso! Voltando...\n$tiracor"
            funcaoRepeticao
        ;;
        3)
            read -p "Digite a posição da tarefa.(Digite q para cancelar): " posicaoIndicada

            if [[ "$posicaoIndicada" == "q" || "$posicaoIndicada" == "Q" ]]; then
                echo -e "$verde\nVoltando... $tiracor\n"
                funcaoRepeticao
            else
                if (($posicaoIndicada>$tamanho||$posicaoIndicada<=0)); then
                    echo -e "$vermelho\nEssa tarefa não está listada! Voltando... $tiracor\n"
                else
                    sed -i "${posicaoIndicada}d" "$pastaToListShSalvar/arquivoParaSalvar.txt"
                    echo -e "$verde\nTarefa apagada! Voltando... $tiracor\n"
                fi
                funcaoRepeticao
            fi
        ;;
        4)
            echo -e "$verde\nSaindo... $tiracor"
        ;;
        *)
            echo -e "$vermelho\nOpção Inválida, tente novamente... $tiracor"
            funcaoRepeticao
        ;;
    esac
}

funcaoRepeticao
