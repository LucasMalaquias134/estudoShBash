#!/bin/bash
read -p 'Digite a expressão matemática : ' numero

valor=`bc -l <<<$numero`;

echo "O resultado é : $valor";