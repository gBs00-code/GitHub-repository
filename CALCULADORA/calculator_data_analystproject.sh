#!/bin/bash

soma() {
    echo "$1 + $2" | bc
}

subtracao() {
    echo "$1 - $2" | bc
}

multiplicacao() {
    echo "$1 * $2" | bc
}

divisao() {
    if [ "$2" = "0" ]; then
        echo "Erro: divisão por zero"
    else
        echo "scale=2; $1 / $2" | bc
    fi
}

calculadora() {
    echo "=== Calculadora ==="
    echo "1 - Soma"
    echo "2 - Subtração"
    echo "3 - Multiplicação"
    echo "4 - Divisão"

    read -p "Escolha uma opção (1/2/3/4): " opcao

    read -p "Digite o primeiro número: " num1
    read -p "Digite o segundo número: " num2

    # validação simples (sem regex avançada)
    if ! echo "$num1" | grep -Eq '^-?[0-9]+(\.[0-9]+)?$'; then
        echo "Entrada inválida"
        return
    fi

    if ! echo "$num2" | grep -Eq '^-?[0-9]+(\.[0-9]+)?$'; then
        echo "Entrada inválida"
        return
    fi

    case $opcao in
        1) echo "Resultado: $(soma $num1 $num2)" ;;
        2) echo "Resultado: $(subtracao $num1 $num2)" ;;
        3) echo "Resultado: $(multiplicacao $num1 $num2)" ;;
        4) echo "Resultado: $(divisao $num1 $num2)" ;;
        *) echo "Opção inválida" ;;
    esac
}

calculadora
