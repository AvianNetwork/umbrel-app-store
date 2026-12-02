# Avian Network apps for umbrelOS

An Umbrel Community App Store with one app, **Avian Core**: a full node of the Avian Network with a dashboard that shows synchronisation, peers, mempool, the latest blocks and the network hashrate and difficulty of X16RT and MinotaurX.

## Installing

In umbrelOS, open the App Store, choose the menu at the top right, then **Community App Stores**, and add:

```
https://github.com/AvianNetwork/umbrel-app-store
```

Avian Core then appears under the Avian store.

The first sync takes a long time, longest on a Raspberry Pi, because every block's proof of work is checked. Leave the app running until it has caught up.

## What the app runs

| Service | Image | Source |
|---|---|---|
| `node` | `ghcr.io/aviannetwork/avian-core` | [AvianNetwork/avian-core-docker](https://github.com/AvianNetwork/avian-core-docker): `aviand` from a signed release |
| `web` | `ghcr.io/aviannetwork/avian-core-ui` | [AvianNetwork/avian-core-ui](https://github.com/AvianNetwork/avian-core-ui): the dashboard |

- P2P port 7895 is published for inbound peers. Forward it on your router to accept peers from outside your network.
- RPC (7896) stays on the Umbrel network. Other apps get its host, port, user and password from `exports.sh` (`APP_AVIAN_NODE_HOST`, `APP_AVIAN_RPC_PORT`, `APP_AVIAN_RPC_USER`, `APP_AVIAN_RPC_PASS`).
- Umbrel backups leave out blocks, chain state, indexes, `powcache.dat` and `debug.log`.
- Your own `aviand` settings go in `user.conf` in the app's data directory.

## Updating the app

1. Publish both images for the new version with their `Publish image` workflows.
2. Put each tag and its multi-arch digest (`tag@sha256:...`) into `avian-core/docker-compose.yml`.
3. Raise `version` and set `releaseNotes` in `avian-core/umbrel-app.yml`.

## Licence

MIT, see [LICENSE](LICENSE).
