# A change to the Caddyfile changes the rendered manifest, so the next reconcile restarts the pod.
apiVersion: v1
kind: Pod
metadata:
  name: caddy
  annotations:
    io.podcd.networks: {{ .Values.network | quote }}
spec:
  restartPolicy: Always
  terminationGracePeriodSeconds: 10
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: caddy-data
    - name: config
      configMap:
        name: caddy-config
  containers:
    - name: caddy
      image: {{ .Values.images.caddy | quote }}
      ports:
        - containerPort: {{ .Values.caddy.port }}
          hostPort: {{ .Values.caddy.port }}
          hostIP: {{ .Values.caddy.listen | quote }}
      volumeMounts:
        - name: data
          mountPath: /data
        - name: config
          mountPath: /etc/caddy
          readOnly: true
      resources:
        limits:
          memory: 128Mi
