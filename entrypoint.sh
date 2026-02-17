#!/usr/bin/env bash
set -euo pipefail

# SSH host keys
ssh-keygen -A

# RStudio runtime dirs + permissions (avoid cookie/session weirdness)
mkdir -p /var/lib/rstudio-server /var/log/rstudio/rstudio-server /var/run/rstudio-server
chown -R rstudio:rstudio /var/lib/rstudio-server /var/log/rstudio /var/run/rstudio-server
chmod 1777 /tmp

# Provide a default DISPLAY for "X11 running in container" (Xvfb :0)
# SSH -X users will get their own DISPLAY set automatically; this doesn't break that.
if ! grep -q 'export DISPLAY=' /etc/profile.d/x11-display.sh 2>/dev/null; then
  echo 'export DISPLAY=:0' >/etc/profile.d/x11-display.sh
fi

exec /usr/bin/supervisord -c /etc/supervisor/conf.d/supervisord.conf