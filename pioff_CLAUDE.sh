#!/usr/bin/bash
#
# pioff.sh - Desmonta recursos de red y apaga un Raspberry Pi remoto de forma segura.
#
# Uso:
#   ./pioff.sh            Ejecuta normalmente
#   ./pioff.sh --dry-run  Muestra qué haría, sin ejecutar nada

set -euo pipefail

# ---------- Configuración ----------
REMOTE_HOST="pi@pi4"
MOUNTS=(/nfs /music /pishare
WAIT_SECONDS=5
SSH_TIMEOUT=5
LOCKFILE="/tmp/pioff.lock"

DRY_RUN=false
if [[ "${1:-}" == "--dry-run" ]]; then
    DRY_RUN=true
fi

# ---------- Logging ----------
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*"
}

run() {
    if $DRY_RUN; then
        log "DRY-RUN: $*"
    else
        "$@"
    fi
}

# ---------- Evitar ejecuciones simultáneas ----------
exec 200>"$LOCKFILE"
if ! flock -n 200; then
    log "Error: ya hay una instancia de este script en ejecución."
    exit 1
fi

# ---------- Desmontar ----------
for mp in "${MOUNTS[@]}"; do
    if mountpoint -q "$mp"; then
        log "Desmontando $mp..."
        if ! run sudo umount "$mp"; then
            log "Error: no se pudo desmontar $mp"
            exit 1
        fi
    else
        log "Aviso: $mp no está montado, se omite."
    fi
done

# ---------- Espera ----------
log "Esperando ${WAIT_SECONDS}s antes de apagar el equipo remoto..."
run sleep "$WAIT_SECONDS"

# ---------- Apagado remoto ----------
log "Enviando orden de apagado a $REMOTE_HOST..."
if ! run ssh -o ConnectTimeout="$SSH_TIMEOUT" -o StrictHostKeyChecking=accept-new \
        "$REMOTE_HOST" -t sudo poweroff; then
    log "Error: no se pudo apagar $REMOTE_HOST"
    exit 1
fi

log "Proceso completado con éxito."
