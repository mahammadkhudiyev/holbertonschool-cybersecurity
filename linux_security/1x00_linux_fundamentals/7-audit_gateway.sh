#!/bin/bash

TARGET_USER="$1"

if [ -z "$TARGET_USER" ]; then
    echo "Usage: $0 <username>"
    exit 1
fi

WRAPPER="/usr/local/bin/audit-read-secret"
SUDOERS_FILE="/etc/sudoers.d/audit-gateway"

cat <<'INNER_EOF' > "$WRAPPER"
#!/bin/bash
if [ "$#" -ne 0 ]; then
    echo "Error: Arguments are not allowed" >&2
    exit 1
fi
exec /bin/cat /var/www/html/secret_config.php
INNER_EOF

chown root:root "$WRAPPER"
chmod 0755 "$WRAPPER"

echo "$TARGET_USER ALL=(root) NOPASSWD: $WRAPPER" > "$SUDOERS_FILE"

chown root:root "$SUDOERS_FILE"
chmod 0440 "$SUDOERS_FILE"

visudo -cf "$SUDOERS_FILE"
