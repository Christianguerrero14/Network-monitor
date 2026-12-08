#!/bin/bash


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_FILE="$SCRIPT_DIR/network-monitor.log"

# Funcion para registrar eventos


registrar_log() {

    fecha=$(date '+%Y-%m-%d %H:%M:%S')

    echo "$fecha | $1 | $2 | $3" >> "$LOG_FILE"

}



#NETWORK MONITOR v1.0


comprobar_conectividad() {
read -p "Ingrese una IP o dominio: " host

    if [ -z "$host" ]; then
        echo "[-] Debe ingresar una IP o dominio."
        registrar_log "PING" "VACIO" "ENTRADA INVALIDA"
        return
    fi

    echo "Comprobando conectividad con $host..."

    if ping -c 4 -W 2 "$host" > /dev/null 2>&1; then

        echo "[+] El equipo esta disponible."
        registrar_log "PING" "$host" "DISPONIBLE"

    else

        echo "[-] No se obtuvo respuesta."
        registrar_log "PING" "$host" "SIN RESPUESTA"

    fi

}


# Funcion para consultar informacion IP

consultar_ip() {

    echo ""
    echo "===== INFORMACION DE RED ====="

    echo "Interfaces y direcciones IP:"
    ip -br -4 addr

    echo ""
    echo "Direcciones MAC y estado:"
    ip -br link
    ip_local=$(hostname -I | awk '{print $1}')

    echo "Dirección IP local: $ip_local"

    registrar_log "IP" "$ip_local" "CONSULTADA"

    echo ""
    echo "=============================="


}


# Funcion para consultar Gateway

consultar_gateway() {

    echo ""
    echo "===== INFORMACION DEL GATEWAY ====="
    gateway=$(ip route | awk '/^default/ {print $3; exit}')

    interfaz=$(ip route | awk '/^default/ {print $5; exit}')

    if [ -n "$gateway" ]; then

        echo "[+] Gateway: $gateway"
        echo "[+] Interfaz: $interfaz"

        registrar_log "GATEWAY" "$gateway ($interfaz)" "ENCONTRADO"

    else

        echo "[-] No se encontro un Gateway predeterminado."

        registrar_log "GATEWAY" "N/A" "NO ENCONTRADO"

    fi

    echo "==================================="

}



# Funcion para consultar DNS

consultar_dns() {

echo ""
    echo "===== SERVIDORES DNS ====="

    dns=$(awk '/^nameserver/ {print $2}' /etc/resolv.conf)

    if [ -n "$dns" ]; then

        echo "[+] Servidores DNS encontrados:"
        echo "$dns"

        dns_log=$(echo "$dns" | paste -sd ',' -)

        registrar_log "DNS" "$dns_log" "ENCONTRADO"

    else

        echo "[-] No se encontraron servidores DNS."

        registrar_log "DNS" "N/A" "NO ENCONTRADO"

    fi

    echo "=========================="

}



# Funcion para mostrar interfaces de red

mostrar_interfaces() {

    echo ""
    echo "===== INTERFACES DE RED ====="

    # Validar consulta de interfaces
    if ! ip link show > /dev/null 2>&1; then
        echo "[-] No se pudo consultar las interfaces de red."
        registrar_log "INTERFACES" "N/A" "ERROR DE CONSULTA"
        return 1
    fi

    echo ""
    echo "[+] Estado de las interfaces:"
    ip -br link

    # Validar consulta IPv4
    if ! ipv4_info=$(ip -br -4 addr 2>/dev/null); then
        echo "[-] Error al consultar las direcciones IPv4."
        registrar_log "INTERFACES" "IPV4" "ERROR DE CONSULTA"
        return 1
    fi

    echo ""
    echo "[+] Direcciones IPv4:"

    if [ -n "$ipv4_info" ]; then
        echo "$ipv4_info"
    else
        echo "[-] No hay direcciones IPv4 asignadas."
    fi

    echo ""
    echo "[+] Direcciones MAC:"

    ip -o link show | awk '
    {
        interfaz=$2
        gsub(":", "", interfaz)

        for (i=1; i<=NF; i++) {
            if ($i == "link/ether") {
                print interfaz " -> " $(i+1)
            }
        }
    }'

    detalle=$(printf '%s' "$ipv4_info" | tr '\n' ';')

    registrar_log "INTERFACES" "$detalle" "CONSULTADAS"

    echo ""
    echo "=============================="

}

# Funcion para consultar historial de registros

consultar_historial() {
    echo ""
    echo "===== HISTORIAL DE REGISTROS ====="
    echo "1. Todos los registros"
    echo "2. Registros de PING"
    echo "3. Registros de DNS"
    echo "4. Registros de IP"
    echo "5. Registros de GATEWAY"
    echo "6. Registros de INTERFACES"
    echo "7. Volver al menu principal"
    echo "=================================="

    read -p "Seleccione una opcion: " filtro

    case $filtro in

        1)
            categoria=""
            ;;

        2)
            categoria="PING"
            ;;

        3)
            categoria="DNS"
            ;;

        4)
            categoria="IP"
            ;;

        5)
            categoria="GATEWAY"
            ;;

        6)
            categoria="INTERFACES"
            ;;

        7)
            return
            ;;

        *)
            echo "[-] Opcion no valida."
            return
            ;;

    esac

    if [ ! -f "$LOG_FILE" ]; then
        echo "[-] No existe el archivo de registros."
        return
    fi

    echo ""
    echo "===== RESULTADO DEL HISTORIAL ====="

    if [ -z "$categoria" ]; then

        cat "$LOG_FILE"

    elif ! grep -F "| $categoria |" "$LOG_FILE"; then

        echo "[-] No existen registros para esta categoria."

    fi

    echo "==================================="

}

while true; do

echo ""
echo ""
echo "========================================"
echo "        NETWORK MONITOR v1.0"
echo "========================================"
echo "1. Comprobar conectividad"
echo "2. Consultar direccion IP"
echo "3. Consultar Gateway"
echo "4. Consultar DNS"
echo "5. Mostrar interfaces de red"
echo "6. Consultar historial de registros"
echo "7. Salir"

echo "========================================"

read -p "Seleccione una opcion: " opcion
echo "Has seleccionado la opcion: $opcion"



case $opcion in

    1)
        comprobar_conectividad
        ;;

    2)
	consultar_ip
        ;;

    3)
        echo "Consultando Gateway..."
	consultar_gateway
        ;;

    4)
        echo "Consultando DNS..." 
	consultar_dns
        ;;

    5)
        echo "Mostrando interfaces de red..."
	mostrar_interfaces
        ;;

    6)	echo "Mostrando historial de registros..."
        consultar_historial
        ;;

    7)
        echo "Saliendo de Network Monitor..."
        exit 0
        ;;

    *)
        echo "Opcion no valida."
        ;;

esac

done
