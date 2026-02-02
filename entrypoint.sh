#!/bin/bash

# 1. System-Initialisierung
ln -snf /usr/share/zoneinfo/${TZ:-Europe/Berlin} /etc/localtime
echo ${TZ:-Europe/Berlin} > /etc/timezone
export LANG=de_DE.UTF-8
export LANGUAGE=de_DE:de
export LC_ALL=de_DE.UTF-8

# Passwort setzen
echo "root:${ROOT_PASSWORD:-codepass}" | chpasswd

# D-Bus
mkdir -p /var/run/dbus
dbus-uuidgen > /var/lib/dbus/machine-id
dbus-daemon --system --fork --allow-anonymous 2>/dev/null
export DBUS_SESSION_BUS_ADDRESS=unix:path=/var/run/dbus/system_bus_socket

# 2. Grafik-Umgebung
rm -f /tmp/.X*-lock /tmp/.X11-unix/X*
Xvfb :1 -screen 0 ${RESOLUTION:-2560x1440x24} &
sleep 2
export DISPLAY=:1

# Auflösung parsen für wmctrl/devilspie2
WIDTH=$(echo ${RESOLUTION:-2560x1440x24} | cut -d'x' -f1)
HEIGHT=$(echo ${RESOLUTION:-2560x1440x24} | cut -d'x' -f2)

# Openbox Config symlinken
mkdir -p /root/.config/openbox
ln -sf /root/.config/VSCodium/openbox/rc.xml /root/.config/openbox/rc.xml

openbox &

# Devilspie2 Konfiguration anpassen und starten
sed -i "s/set_window_geometry(0, 0, [0-9]*, [0-9]*)/set_window_geometry(0, 0, $WIDTH, $HEIGHT)/" /root/.config/devilspie2/vscodium.lua
devilspie2 &

x11vnc -display :1 -nopw -forever -shared -bg -rfbport 5900 -noxdamage

# noVNC Proxy
/usr/bin/python3 -m websockify --web /usr/share/novnc/ --wrap-mode=ignore 8082 localhost:5900 &

# 3. VSCodium & Fenster-Manager Loop
mkdir -p /tmp/codium-data
export QT_SCALE_FACTOR=${UI_SCALE:-1.0}

(
    export DISPLAY=:1
    while true; do
        # 1. Codium Start
        if ! pgrep -x "codium" > /dev/null; then
            echo "[myVSCodium] Starte VSCodium..."
            codium --no-sandbox \
                   --user-data-dir /tmp/codium-data \
                   --extensions-dir /root/.vscode-oss/extensions \
                   --disable-gpu \
                   /root/workspace &
            sleep 10
        fi
        
        # 2. Aggressives Maximieren
        wmctrl -r "VSCodium" -b add,fullscreen,maximized_vert,maximized_horz
        
        sleep 5
    done
) &

# 4. SSH
mkdir -p /run/sshd
echo "[myVSCodium] Bereit auf http://localhost:8082"
/usr/sbin/sshd -D
