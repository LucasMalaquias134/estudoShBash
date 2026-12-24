#!/bin/bash


funcaoRepeticao(){

    echo -e "\n\nSelecione uma opção\n"
    echo "1-Conversor Decimal em Hexadecimal"
    echo "2-Conversor Decimal em Octal"
    echo "3-Conversor Decimal em Binario"
    echo "4-Conversor Real em Dolar"
    echo "5-Conversor Celsius em Fahrenheit"
    echo "6-Conversor Celsius em Kelvin"
    echo "7-Conversor Metros em Kilometros"
    echo "8-Conversor Metros em Centimetros"
    echo "9-Conversor Metros Cúbicos em Litros"
    echo "0-Cancelar"
    
    read opcao;

    case $opcao in 
        1)
            echo -e "\n|---------------------------------|\n| Decimal->Hexadecimal            |\n|---------------------------------| 
                    "

            read -p "Digite o valor Decimal : " valor
            printf "\nO resultado é %x\n" $valor
        ;;
        2)
            echo -e "\n|---------------------------------|\n| Decimal->Octal                  |\n|---------------------------------| 
                    "

            read -p "Digite o valor Decimal : " valor
            printf "\nO resultado é %o\n" $valor
        ;;
        3)
            echo -e "\n|---------------------------------|\n| Decimal->Binario                |\n|---------------------------------| 
                    "

            read -p "Digite o valor Decimal : " valor

            resultado=$(bc <<< "obase=2;$valor");
            
            echo "O resultado é $resultado"
        ;;
        4)
            echo -e "\n|---------------------------------|\n| Real->Dolar 1R\$->0.18D$         |\n|---------------------------------| 
                    "

            read -p "Digite o valor em Reais : " valor
            resultado=$(bc<<<"$valor*0.18")
            echo "O resultado é D\$$resultado"
        ;;
        5)
            echo -e "\n|---------------------------------|\n| Celsius->Fahrenheit             |\n|---------------------------------| 
                    "

            read -p "Digite o valor em Celcius : " valor
            resultado=$(bc<<<"$valor*1.8+32")
            echo "O resultado é $resultado ºF"
        ;;
        6)
            echo -e "\n|---------------------------------|\n| Celsius->Kelvin                 |\n|---------------------------------| 
                    "

            read -p "Digite o valor em Celcius : " valor
            resultado=$(bc<<<"$valor+273.15")
            echo "O resultado é $resultado ºK"
        ;;
        7)
            echo -e "\n|---------------------------------|\n| Metros->Kilometro               |\n|---------------------------------| 
                    "

            read -p "Digite o valor em metros : " valor
            resultado=$(bc -l<<<"$valor/1000;")
            echo "O resultado é $resultado Km"
        ;;
        8)
            echo -e "\n|---------------------------------|\n| Metros->Centimetro              |\n|---------------------------------| 
                    "

            read -p "Digite o valor em metros : " valor
            resultado=$(bc -l<<<"$valor*100;")
            echo "O resultado é $resultado Cm"
        ;;
        9)
            echo -e "\n|---------------------------------|\n| Metros Cúbicos->Litros          |\n|---------------------------------| 
                    "

            read -p "Digite o valor em metros cubicos : " valor
            resultado=$(bc -l<<<"$valor*1000;")
            echo "O resultado é $resultado Litros"
        ;;
        0)
            echo -e '\033[1;32mSaindo...\033[0m'
        ;;
        *)
            echo -e '\033[1;31mOpção inválida, tente novamente\033[0m\n'
            funcaoRepeticao
        ;;
    esac
    
    if (($opcao != 0)); then
    
        echo -e '\n'
        read -p "Deseja realizar outra ação de novo?(S/n)" voltar
    
        if [[ "$voltar" == "s" || "$voltar" == "S" ]]; then
            funcaoRepeticao
        fi
    fi
}

funcaoRepeticao
echo -e '\033[1;34mAté mais!\033[0m\n'