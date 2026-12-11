#!/usr/bin/env bash
# Opt-in setup for Track #2 (Credential Escape Room): SPIRE server & agent (Apache-2.0)
set -euo pipefail

if [[ "$(uname -s)" != "Linux" ]]; then
  echo "Error: install-spire.sh must be run inside Linux (detected: $(uname -s))." >&2
  exit 1
fi

SPIRE_VERSION="${SPIRE_VERSION:-1.11.2}"
ARCH_RAW="$(uname -m)"
case "$ARCH_RAW" in
  x86_64)  SPIRE_ARCH="amd64" ;;
  aarch64) SPIRE_ARCH="arm64" ;;
  *)
    echo "Unsupported architecture: $ARCH_RAW" >&2
    exit 1
    ;;
esac

TARBALL="spire-${SPIRE_VERSION}-linux-${SPIRE_ARCH}-musl.tar.gz"
URL="https://github.com/spiffe/spire/releases/download/v${SPIRE_VERSION}/${TARBALL}"
INSTALL_DIR="/opt/spire"
LOCAL_CONF_DIR="${HOME}/.config/spire/local"

echo "==> Downloading SPIRE v${SPIRE_VERSION} (${SPIRE_ARCH}, Apache-2.0)..."
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT
curl -fsSL "$URL" -o "${TMP_DIR}/${TARBALL}"

echo "==> Installing SPIRE binaries to ${INSTALL_DIR} and /usr/local/bin..."
sudo mkdir -p "$INSTALL_DIR"
sudo tar -xzf "${TMP_DIR}/${TARBALL}" -C "$INSTALL_DIR" --strip-components=1
sudo ln -sf "${INSTALL_DIR}/bin/spire-server" /usr/local/bin/spire-server
sudo ln -sf "${INSTALL_DIR}/bin/spire-agent" /usr/local/bin/spire-agent

echo "==> Writing minimal local trust-domain starter configs to ${LOCAL_CONF_DIR}..."
mkdir -p "${LOCAL_CONF_DIR}/data/server" "${LOCAL_CONF_DIR}/data/agent"

cat > "${LOCAL_CONF_DIR}/server.conf" <<EOF
server {
    bind_address = "127.0.0.1"
    bind_port = "8081"
    trust_domain = "hackathon.local"
    data_dir = "${LOCAL_CONF_DIR}/data/server"
    log_level = "INFO"
    ca_ttl = "12h"
    default_x509_svid_ttl = "1h"
}

plugins {
    DataStore "sql" {
        plugin_data {
            database_type = "sqlite3"
            connection_string = "${LOCAL_CONF_DIR}/data/server/datastore.sqlite3"
        }
    }
    NodeAttestor "join_token" {
        plugin_data {}
    }
    KeyManager "disk" {
        plugin_data {
            keys_path = "${LOCAL_CONF_DIR}/data/server/keys.json"
        }
    }
}
EOF

cat > "${LOCAL_CONF_DIR}/agent.conf" <<EOF
agent {
    data_dir = "${LOCAL_CONF_DIR}/data/agent"
    log_level = "INFO"
    server_address = "127.0.0.1"
    server_port = "8081"
    socket_path = "/tmp/spire-agent/public/api.sock"
    trust_domain = "hackathon.local"
    insecure_bootstrap = true
}

plugins {
    NodeAttestor "join_token" {
        plugin_data {}
    }
    KeyManager "disk" {
        plugin_data {
            directory = "${LOCAL_CONF_DIR}/data/agent"
        }
    }
    WorkloadAttestor "unix" {
        plugin_data {}
    }
}
EOF

echo "==> Verifying SPIRE binaries:"
spire-server --version
spire-agent --version
echo "Starter configs created in ${LOCAL_CONF_DIR}"
echo "Start server: spire-server run -config ${LOCAL_CONF_DIR}/server.conf"
