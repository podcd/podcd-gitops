# fleet

Two hosts: `node-1` serves Gitea behind Caddy, `node-2` runs Prometheus, which scrapes both agents.

| Path | What |
| --- | --- |
| `infrastructure/envs/` | `Environment` shared by every host: the default values of each application |
| `infrastructure/groups/` | One `Group` per role: a list of applications |
| `infrastructure/hosts/` | One `Host` per machine: its environment, groups and own values |
| `infrastructure/networks/` | `Network` the pods join to reach each other by name |
| `manifests/<application>/` | `pod.yaml.tpl`, ConfigMaps, ExternalSecrets, `values.yaml` |
| `manifests/secretstore.yaml` | `SecretStore` every ExternalSecret reads |
| `values/hosts/<host>/` | Values for one host |

## Values

Later wins, per key:

1. `manifests/values.yaml`: values more than one application reads
2. `manifests/<application>/values.yaml`: the application's defaults, listed in the Environment
3. `values/hosts/<host>/*.yaml`: listed in the Host

Every template renders for every host, so every value a template needs has a default.

## Add an application

1. Create `manifests/<application>/` with `values.yaml` and `pod.yaml.tpl`. Pin the image, set a memory limit.
2. Add its `values.yaml` to `infrastructure/envs/env-home.yaml`.
3. Add it to a Group, or a new Group on the hosts that run it.
4. Secrets: an `ExternalSecret` against the `local` store, the value in `agent.env`.
5. Run `podcd lint fleet`, then `podcd plan` on each host it touches.

## Run it

```bash
podcd config create --repo-url https://github.com/podcd/podcd-gitops.git --repo-path fleet --host node-1
(umask 077; echo 'GITEA_ADMIN_PASSWORD=change-me' >> ~/.config/podcd/agent.env)
podcd plan
```

Prometheus scrapes an agent only when its `agent.yaml` sets `metricsEnabled: true` and `metricsAddress: 0.0.0.0:9464`. The endpoint has no authentication: open it only on a network you trust. Put real host names in `values/hosts/node-2/values-monitoring.yaml`.
