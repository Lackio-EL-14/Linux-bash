#!/bin/bash

next="$(7z l data.gz | tail -n 3 | head -n 1 | awk 'NF{print $NF}')"
first="data.gz"
iterador=1
ctl_c()
{
  echo -e "\n\n[+]Saliendo..... \n"
  exit 1
}

trap ctl_c INT


echo -e "\n\t\t[-] OJO ARCHIVO INICIAL : $first \n"

7z x $first &>/dev/null

while [ $next ]; do
  echo -e "\n Descompresion $iterador: $next \n"
  7z x $next &>/dev/null
  next="$(7z l $next 2>/dev/null | tail -n 3 | head -n 1 | awk 'NF{print $NF}')"
  ((iterador++)) 
done

#Intenta crear un descifrador para Español de las letras de la A-Z

