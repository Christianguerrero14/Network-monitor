# Network Monitor v1.0

Herramienta de monitoreo básico de redes desarrollada en Bash para sistemas Linux. Permite consultar información de red, comprobar conectividad y registrar eventos mediante un sistema de logs.

## Objetivo del proyecto

Desarrollar una herramienta que facilite la consulta de parámetros básicos de red desde una terminal Linux, utilizando comandos del sistema y funciones de Bash.

## Funcionalidades

- **Comprobación de conectividad:** verifica la disponibilidad de una dirección IP o dominio mediante ICMP (Ping).
- **Consulta de direcciones IP:** muestra las interfaces de red y sus direcciones IPv4.
- **Consulta de Gateway:** identifica la puerta de enlace predeterminada y la interfaz asociada.
- **Consulta de DNS:** obtiene los servidores DNS configurados en el sistema.
- **Monitoreo de interfaces:** muestra el estado, las direcciones IPv4 y las direcciones MAC.
- **Sistema de registros (Logs):** almacena las operaciones realizadas con fecha, hora, categoría y resultado.
- **Historial de registros:** permite consultar todos los eventos o filtrarlos por categoría.

## Capturas de pantalla

### Menú principal

![Menú principal](screenshots/menu%20principal%20network_monitor.png)

### Menú de historial de registros

![Menú de historial de registros](screenshots/menu%20de%20historial%20de%20registros.png)

### Registros de conectividad

![Registros de conectividad](screenshots/Registros%20de%20conectividad.png)


## Tecnologías utilizadas

- Kali Linux
- GNU Bash
- Git y GitHub
- iproute2
- iputils-ping
- AWK
- Grep
- Coreutils

## Requisitos

- Sistema operativo Linux.
- Bash.
- Herramientas `ip`, `ping`, `awk`, `grep`, `paste` y `hostname`.

## Instalación

Clonar el repositorio:

```bash
git clone https://github.com/Christianguerrero14/Network-monitor.git
```

Ingresar al directorio:

```bash
cd Network-monitor
```

Dar permisos de ejecución:

```bash
chmod +x network-monitor.sh
```

## Ejecución

Iniciar la herramienta con:

```bash
./network-monitor.sh
```

## Estructura del proyecto

```text
Network-monitor/
│
├── network-monitor.sh
├── .gitignore
└── README.md
```

El archivo `network-monitor.log` se genera durante la ejecución y está excluido del repositorio mediante `.gitignore`.

## Aprendizajes y conocimientos aplicados

Este proyecto permitió poner en práctica:

- Administración básica de redes en Linux.
- Automatización de tareas mediante scripts Bash.
- Consulta y análisis de interfaces de red.
- Manejo de variables, funciones y estructuras condicionales.
- Gestión de archivos y registros de eventos.
- Control de versiones mediante Git y GitHub.

## Alcance del proyecto

Network Monitor v1.0 es una herramienta de consulta y monitoreo básico. No reemplaza plataformas profesionales de monitorización ni realiza detección avanzada de amenazas.

## Autor

**Christian Guerrero**

Proyecto personal de aprendizaje y aplicación de conocimientos en redes, Linux y automatización mediante Bash.

## Repositorio

[GitHub - Network Monitor](https://github.com/Christianguerrero14/Network-monitor)
