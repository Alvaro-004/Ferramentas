#!/usr/bin/env bash

# Função para exibir a ajuda
function exibir_ajuda() {
    echo "Uso: $0 <rede> <comando>"
    echo "Descrição: Este script realiza uma enumeração de hosts ativos na rede local."
    echo "Argumentos:"
    echo "  <rede> - Endereço de rede no formato CIDR (ex: 192.168.0.0/24) somente aceito /24"
    echo "  <comando> - Comando a ser executado: ping_sweep ou arp_sweep"
}

# Verifica se o número de argumentos é válido
if [[ $# -ne 2 ]]; then
    exibir_ajuda
    exit 1
fi

network=$1
# Verifica se a rede é /24
if [[ $network != *"/24" ]]; then
    echo "A rede deve ser especificada no formato /24."
    exit 1
fi

          