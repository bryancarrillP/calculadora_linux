#!/bin/bash

# Función para validar números (enteros y decimales)
validar_numero() {
    [[ "$1" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]
}

# Función para validar números positivos (para logaritmos y raíces)
validar_positivo() {
    [[ "$1" =~ ^[0-9]+(\.[0-9]+)?$ ]] && (( $(echo "$1 > 0" | bc -l) ))
}

# Función para validar números no negativos (para raíz cuadrada)
validar_no_negativo() {
    [[ "$1" =~ ^[0-9]+(\.[0-9]+)?$ ]] && (( $(echo "$1 >= 0" | bc -l) ))
}

# Función para pedir número con validación
pedir_numero() {
    local prompt="$1"
    local num
    while true; do
        read -p "$prompt" num
        if validar_numero "$num"; then
           echo "$num"
            return 0
        else
            echo "ERROR: Solo números y punto decimal (ej: 5, -3, 2.5)" >&2
        fi
    done
}

# Función para pedir número positivo
pedir_positivo() {
    local prompt="$1"
    local num
    while true; do
        read -p "$prompt" num
        if validar_numero "$num" && (( $(echo "$num > 0" | bc -l) )); then
            echo "$num"
            return 0
        else
            echo "ERROR: Debe ser un número positivo (mayor que 0)" >&2
        fi
    done
}

# Función para pedir número no negativo
pedir_no_negativo() {
    local prompt="$1"
    local num
    while true; do
        read -p "$prompt" num
        if validar_numero "$num" && (( $(echo "$num >= 0" | bc -l) )); then
            echo "$num"
            return 0
        else
            echo "ERROR: Debe ser un número no negativo (>= 0)" >&2
        fi
    done
}

# Función para pedir ángulo en grados
pedir_angulo() {
    local prompt="$1"
    local angulo
    while true; do
        read -p "$prompt" angulo
        if validar_numero "$angulo"; then
            echo "$angulo"
            return 0
        else
            echo "ERROR: Ingresa un número válido" >&2
        fi
    done
}

# Función para convertir grados a radianes
grados_a_radianes() {
    echo "$1 * 4 * a(1) / 180" | bc -l
}

# Función para mostrar mensaje de error y esperar
mostrar_error() {
    echo "ERROR: $1"
    echo ""
    read -p "Presiona Enter para continuar..."
}

# Menú principal
mostrar_menu() {
    clear
    echo "==========================================="
    echo "     CALCULADORA CIENTÍFICA EN BASH        "
    echo "==========================================="
    echo "1. Suma"
    echo "2. Resta"
    echo "3. Multiplicación"
    echo "4. División"
    echo "5. Potencia (x^n)"
    echo "6. Logaritmo natural (ln)"
    echo "7. Logaritmo base 10 (log)"
    echo "8. Seno (sin)"
    echo "9. Coseno (cos)"
    echo "10. Tangente (tan)"
    echo "11. Arcoseno (asin)"
    echo "12. Arcocoseno (acos)"
    echo "13. Arcotangente (atan)"
    echo "14. Raíz cuadrada (√)"
    echo "15. Raíz n-ésima"
    echo "0. Salir"
    echo "==========================================="
}

# Bucle principal
while true; do
    mostrar_menu
    read -p "Selecciona una opcion: " opcion
    
    case $opcion in
        1) # Suma
            echo "--- SUMA ---"
            num1=$(pedir_numero "Primer numero: ")
            num2=$(pedir_numero "Segundo numero: ")
            resultado=$(echo "$num1 + $num2" | bc -l)
            echo "$num1 + $num2 = $resultado"
            ;;
            
        2) # Resta
            echo "--- RESTA ---"
            num1=$(pedir_numero "Primer numero: ")
            num2=$(pedir_numero "Segundo numero: ")
            resultado=$(echo "$num1 - $num2" | bc -l)
            echo "$num1 - $num2 = $resultado"
            ;;
            
        3) # Multiplicación
            echo "--- MULTIPLICACION ---"
            num1=$(pedir_numero "Primer numero: ")
            num2=$(pedir_numero "Segundo numero: ")
            resultado=$(echo "$num1 * $num2" | bc -l)
            echo "$num1 * $num2 = $resultado"
            ;;
            
        4) # División
            echo "--- DIVISION ---"
            num1=$(pedir_numero "Numerador: ")
            num2=$(pedir_numero "Denominador: ")
            if (( $(echo "$num2 == 0" | bc -l) )); then
                mostrar_error "No se puede dividir entre cero"
            else
                resultado=$(echo "$num1 / $num2" | bc -l)
                echo "$num1 / $num2 = $resultado"
            fi
            ;;
            
        5) # Potencia
            echo "--- POTENCIA ---"
            base=$(pedir_numero "Base: ")
            exponente=$(pedir_numero "Exponente: ")
            resultado=$(echo "$base ^ $exponente" | bc -l)
            echo "$base ^ $exponente = $resultado"
            ;;
            
        6) # Logaritmo natural
            echo "--- LOGARITMO NATURAL (ln) ---"
            num=$(pedir_positivo "Numero (x > 0): ")
            resultado=$(echo "l($num)" | bc -l)
            echo "ln($num) = $resultado"
            ;;
            
        7) # Logaritmo base 10
            echo "--- LOGARITMO BASE 10 (log) ---"
            num=$(pedir_positivo "Numero (x > 0): ")
            resultado=$(echo "l($num) / l(10)" | bc -l)
            echo "log10($num) = $resultado"
            ;;
            
        8) # Seno
            echo "--- SENO ---"
            angulo=$(pedir_angulo "Angulo en grados: ")
            rad=$(grados_a_radianes "$angulo")
            resultado=$(echo "s($rad)" | bc -l)
            echo "sin($angulo°) = $resultado"
            ;;
            
        9) # Coseno
            echo "--- COSENO ---"
            angulo=$(pedir_angulo "Angulo en grados: ")
            rad=$(grados_a_radianes "$angulo")
            resultado=$(echo "c($rad)" | bc -l)
            echo "cos($angulo°) = $resultado"
            ;;
            
        10) # Tangente
            echo "--- TANGENTE ---"
            angulo=$(pedir_angulo "Angulo en grados: ")
            rad=$(grados_a_radianes "$angulo")
            # Verificar que no sea coseno = 0 (90°, 270°, etc.)
            cos=$(echo "c($rad)" | bc -l)
            if (( $(echo "$cos == 0" | bc -l) )); then
                mostrar_error "Tangente indefinida para este angulo"
            else
                resultado=$(echo "s($rad) / c($rad)" | bc -l)
                echo "tan($angulo°) = $resultado"
            fi
            ;;
            
        11) # Arcoseno
            echo "--- ARCOSENO (asin) ---"
            num=$(pedir_numero "Valor (-1 <= x <= 1): ")
            if (( $(echo "$num < -1 || $num > 1" | bc -l) )); then
                mostrar_error "El valor debe estar entre -1 y 1"
            else
                rad=$(echo "a($num / sqrt(1 - $num^2))" | bc -l)
                grados=$(echo "$rad * 180 / (4 * a(1))" | bc -l)
                echo "asin($num) = $grados°"
            fi
            ;;
            
        12) # Arcocoseno
            echo "--- ARCOCOSENO (acos) ---"
            num=$(pedir_numero "Valor (-1 <= x <= 1): ")
            if (( $(echo "$num < -1 || $num > 1" | bc -l) )); then
                mostrar_error "El valor debe estar entre -1 y 1"
            else
                rad=$(echo "4 * a(1) / 2 - a($num / sqrt(1 - $num^2))" | bc -l)
                grados=$(echo "$rad * 180 / (4 * a(1))" | bc -l)
                echo "acos($num) = $grados°"
            fi
            ;;
            
        13) # Arcotangente
            echo "--- ARCOTANGENTE (atan) ---"
            num=$(pedir_numero "Valor: ")
            rad=$(echo "a($num)" | bc -l)
            grados=$(echo "$rad * 180 / (4 * a(1))" | bc -l)
            echo "atan($num) = $grados°"
            ;;
            
        14) # Raíz cuadrada
            echo "--- RAIZ CUADRADA ---"
            num=$(pedir_no_negativo "Numero (>= 0): ")
            resultado=$(echo "sqrt($num)" | bc -l)
            echo "√$num = $resultado"
            ;;
            
        15) # Raíz n-ésima
            echo "--- RAIZ N-ESIMA ---"
            num=$(pedir_positivo "Numero (> 0): ")
            n=$(pedir_positivo "Indice (n > 0): ")
            resultado=$(echo "e(l($num) / $n)" | bc -l)
            echo "Raiz $n-ésima de $num = $resultado"
            ;;
            
        0) # Salir
            echo "¡Hasta luego!"
            exit 0
            ;;
            
        *)
            mostrar_error "Opcion invalida"
            ;;
    esac
    
    # Solo espera si no hubo error (para evitar doble espera)
    if [ $? -eq 0 ] && [ "$opcion" != "0" ]; then
        echo ""
        read -p "Presiona Enter para continuar..."
    fi
done
