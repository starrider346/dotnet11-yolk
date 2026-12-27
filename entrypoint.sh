#!/bin/bash
set -e
cd /home/container
if [[ -z ${STARTUP:-} ]]; then
    exec "$@"
fi
INTERNAL_IP=$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{for(i=1;i<NF;i++) if($i=="src") print $(i+1)}')
export INTERNAL_IP
command=$(printf '%s' "$STARTUP" | sed -E 's/\{\{([a-zA-Z_][a-zA-Z_0-9]*)\}\}/"${\1}"/g')
exec /bin/bash -c "$command"
