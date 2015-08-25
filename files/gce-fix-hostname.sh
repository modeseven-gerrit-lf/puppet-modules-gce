#! /bin/bash
# Get the x-fqdn metadata value from the metadata server.

fqdn=$(curl --fail --silent "http://metadata.google.internal/computeMetadata/v1/instance/attributes/x-fqdn" -H "Metadata-Flavor: Google")

if [ -n "$fqdn" ]; then
  echo "Setting Hostname to ${fqdn}"

  # Set the hostname
  hostnamectl set-hostname ${fqdn}

  # Replace the 'Added by Google' line in /etc/hosts
  sed -i '/Added by Google/d' /etc/hosts
  echo "$(hostname -I) ${fqdn} ${fqdn%%.*}  # Added by Google" >> /etc/hosts

  # Let syslogd and sssd know we've changed the hostname.
  pkill -HUP syslogd || true
  pkill -HUP sssd || true
fi
