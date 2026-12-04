# Avian Network apps for umbrelOS

An Umbrel Community App Store with two apps:

- **Avian Core**: a full node of the Avian Network with a dashboard that shows synchronisation, peers, mempool, the latest blocks and the network hashrate and difficulty of X16RT and MinotaurX.
- **Avian Solo Pool**: a Stratum v2 solo pool on that node. Miners on your network connect to it, and each block they find pays their own address.

## Installing

In umbrelOS, open the App Store, choose the menu at the top right, then **Community App Stores**, and add:

```
https://github.com/AvianNetwork/umbrel-app-store
```

Both apps then appear under the Avian store.

The first sync takes a long time, longest on a Raspberry Pi, because every block's proof of work is checked. Leave the app running until it has caught up.

## Avian Core

| Service | Image | Source |
|---|---|---|
| `node` | `ghcr.io/aviannetwork/avian-core` | [AvianNetwork/avian-core-docker](https://github.com/AvianNetwork/avian-core-docker): `aviand` from a signed release |
| `web` | `ghcr.io/aviannetwork/avian-core-ui` | [AvianNetwork/avian-core-ui](https://github.com/AvianNetwork/avian-core-ui): the dashboard |

- P2P port 7895 is published for inbound peers. Forward it on your router to accept peers from outside your network.
- RPC (7896) stays on the Umbrel network. Other apps get its host, port, user and password from `exports.sh` (`APP_AVIAN_NODE_HOST`, `APP_AVIAN_RPC_PORT`, `APP_AVIAN_RPC_USER`, `APP_AVIAN_RPC_PASS`).
- Umbrel backups leave out blocks, chain state, indexes, `powcache.dat` and `debug.log`.
- Your own `aviand` settings go in `user.conf` in the app's data directory.

## Avian Solo Pool

Install Avian Core first and let it synchronise; the pool cannot hand out work before then.

| Service | Image | Source |
|---|---|---|
| `pool` | `ghcr.io/aviannetwork/avian-sv2-pool` | [AvianNetwork/avian-sv2-pool-docker](https://github.com/AvianNetwork/avian-sv2-pool-docker): `avian-sv2-solo` |
| `resolver` | `ghcr.io/aviannetwork/avian-sv2-pool-resolver` | the same repository: checks each block with the node |
| `web` | `ghcr.io/aviannetwork/avian-sv2-pool-web` | the same repository: the pool's page |

- Miners connect to port 7899 on your Umbrel, for example `avian-miner -a minotaurx --sv2=umbrel.local:7899 --sv2-user=ADDRESS.worker1`. The page shows the command with the pool's authority key.
- The pool takes block templates from Avian Core's Stratum v2 port (8442), which stays on the Umbrel network.
- Each install stamps a coinbase tag of its own, `/avian-sv2/<8 hex>/`, so its page lists only its own blocks.

## Updating an app

1. Publish the app's images for the new version with their publish workflows.
2. Put each tag and its multi-arch digest (`tag@sha256:...`) into the app's `docker-compose.yml`.
3. Raise `version` and set `releaseNotes` in the app's `umbrel-app.yml`.

## Licence

MIT, see [LICENSE](LICENSE).
