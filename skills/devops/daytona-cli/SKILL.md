---
name: daytona-cli
description: "Commands and patterns for interacting with the Daytona gateway, including file transfers and cluster management."
tags:
  - devops
  - daytona
---
## Overview
The Daytona CLI (`daytona`) is a wrapper around the `daytona` Go binaries that interact with the Daytona gateway. It does **not** provide a generic SFTP or SCP interface; instead, files are uploaded via specific API endpoints or by cloning the node’s local repository.

## Prerequisites
1. The `daytona` binary is installed and available in the PATH.
2. You have authenticated with the Daytona portal (usually via a JWT token supplied with `--token`).
3. The target cluster node is listed in the portal and is reachable.

## Uploading Files
Daytona does **not** accept raw `scp` or `sftp`; instead you must use one of the following patterns:

1. **Push via Git** – if the node hosts a Git repo you can `git push` from the local machine and the node will fetch the changes on its next sync.
2. **Use the `daytona upload` command** (if available) – some nodes expose an `upload` sub‑command, e.g. `daytona upload <node> --file ./path --remote /tmp/target`.
3. **Use the portal’s web interface** – manually copy the file into the node’s workspace.
4. **Invoke a custom script** – write a small Go or shell script that uses the Daytona HTTP API (see [References](references/daytona-file-transfer.md)).

### Example: Git Push
```bash
# On the local machine
# Add the node repo as a remote
git remote add node git@github.com:abstryaproject/lailaba-state.git
# Commit changes and push
git commit -am "Update cluster.conf"
git push node main
```
The node will pull the changes when it next syncs.

## Pitfalls
- **SCP/SFTP failures** – the gateway closes the connection after authentication (see [References](references/daytona-file-transfer.md)). Do not rely on `scp`.
- **Missing `--token`** – commands will fail if no token is supplied.
- **Wrong `node` name** – ensure you reference the exact node identifier shown in the portal.

---
References: `references/daytona-file-transfer.md`