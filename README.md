# podcd-gitops

Example repositories for [podcd](https://podcd.github.io/podcd/). Each folder is a repository root: point an agent at it with `--repo-path`.

| Folder | Shows |
| --- | --- |
| [`minimal/`](minimal/) | One Pod, one Host |
| [`fleet/`](fleet/) | The layout of a fleet in daily use: a folder per application, default values per application, values per host, a shared network, secrets |
| [`multi-env/`](multi-env/) | Environments and zones: values per environment, overrides per group |
| [`secrets/`](secrets/) | One example per secret store: `env`, `file`, `vault` |

## Try it

On a host with podcd [installed](https://podcd.github.io/podcd/installation):

```bash
podcd config create --repo-url https://github.com/podcd/podcd-gitops.git --repo-path minimal --host local
podcd plan
podcd reconcile
curl http://127.0.0.1:8080/
```

Without a host, check an example and list what it defines:

```bash
podcd lint fleet
podcd get all --repo fleet --host node-1
```

## Docs

- [Configuration model](https://podcd.github.io/podcd/configuration/model): Pod, Host, Group, Environment, overrides
- [Values](https://podcd.github.io/podcd/configuration/values): `*.tpl` templates and where values come from
- [Networks](https://podcd.github.io/podcd/configuration/networks)
- [Secrets](https://podcd.github.io/podcd/configuration/secrets)
- [CLI](https://podcd.github.io/podcd/reference/cli)
