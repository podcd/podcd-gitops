apiVersion: v1
kind: ConfigMap
metadata:
  name: caddy-config
data:
  Caddyfile: |
    {
    	admin off
    	auto_https off
    }

    :{{ .Values.caddy.port }} {
    	# gitea is the pod name, resolved on the shared network.
    	reverse_proxy gitea:3000
    }
