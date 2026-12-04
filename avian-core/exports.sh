# What other apps on the Umbrel use to reach this node
export APP_AVIAN_NODE_HOST="avian-core_node_1"
export APP_AVIAN_DATA_DIR="${EXPORTS_APP_DATA_DIR}/avian"
export APP_AVIAN_NETWORK="mainnet"

export APP_AVIAN_P2P_PORT="7895"
export APP_AVIAN_RPC_PORT="7896"
# Stratum v2 Template Provider, for mining apps. No password: reachable on the Umbrel network only.
export APP_AVIAN_SV2_PORT="8442"

export APP_AVIAN_RPC_USER="umbrel"
# A fixed name, not ${app_entropy_identifier}: an app that depends on this one sources the
# file as itself, and would otherwise derive a different password
export APP_AVIAN_RPC_PASS="$(derive_entropy "avian-core-rpc-password")"
