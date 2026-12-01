
#!/bin/bash

# PIEDRA, PAPEL O TIJERA

victorias=0
derrotas=0
empates=0

while true
do
    clear

    echo "=============================="
    echo "    PIEDRA, PAPEL O TIJERA"
    echo "=============================="
    echo ""
    echo "Jugador: $victorias victorias"
    echo "Computadora: $derrotas victorias"
    echo "Empates: $empates"
    echo ""
    echo "1. Piedra"
    echo "2. Papel"
    echo "3. Tijera"
    echo "4. Salir"
    echo ""

    read -p "Elige una opcion: " jugador

    # Validar opcion
    if [[ ! "$jugador" =~ ^[1-4]$ ]]
    then
        echo ""
        echo "Error: opcion incorrecta."
        sleep 2
        continue
    fi

    # Salir del juego
    if [[ "$jugador" == "4" ]]
    then
        break
    fi

    # Eleccion aleatoria de la computadora
    computadora=$((RANDOM % 3 + 1))

    # Convertir numeros a opciones
    case $jugador in
        1) opcion_jugador="Piedra" ;;
        2) opcion_jugador="Papel" ;;
        3) opcion_jugador="Tijera" ;;
    esac

    case $computadora in
        1) opcion_computadora="Piedra" ;;
        2) opcion_computadora="Papel" ;;
        3) opcion_computadora="Tijera" ;;
    esac

    echo ""
    echo "Tu elegiste: $opcion_jugador"
    echo "La computadora eligio: $opcion_computadora"
    echo ""

    # Determinar ganador
    if [[ "$jugador" == "$computadora" ]]
    then
        echo "¡EMPATE!"
        ((empates++))

    elif [[ "$jugador" == "1" && "$computadora" == "3" ||
            "$jugador" == "2" && "$computadora" == "1" ||
            "$jugador" == "3" && "$computadora" == "2" ]]
    then
        echo "¡FELICIDADES! GANASTE."
        ((victorias++))

    else
        echo "¡PERDISTE! Gano la computadora."
        ((derrotas++))
    fi

    echo ""
    read -p "Presiona ENTER para continuar..."

done

clear

echo "=============================="
echo "       FIN DEL JUEGO"
echo "=============================="
echo ""
echo "Victorias: $victorias"
echo "Derrotas: $derrotas"
echo "Empates: $empates"
echo ""
echo "¡Gracias por jugar!"
