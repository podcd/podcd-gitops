# Gitea with SQLite. Settings come from GITEA__section__KEY variables.
apiVersion: v1
kind: Pod
metadata:
  name: gitea
  annotations:
    io.podcd.networks: {{ .Values.network | quote }}
spec:
  restartPolicy: Always
  terminationGracePeriodSeconds: 30
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: gitea-data
    - name: config
      persistentVolumeClaim:
        claimName: gitea-config
    - name: admin
      secret:
        secretName: gitea-admin
  containers:
    - name: gitea
      image: {{ .Values.images.gitea | quote }}
      ports:
        - containerPort: 3000
          hostPort: {{ .Values.gitea.httpPort }}
          hostIP: 127.0.0.1
        - containerPort: 2222
          hostPort: {{ .Values.gitea.sshPort }}
      env:
        - name: GITEA__server__DOMAIN
          value: {{ .Values.gitea.domain | quote }}
        - name: GITEA__server__ROOT_URL
          value: {{ .Values.gitea.rootUrl | quote }}
        - name: GITEA__server__SSH_PORT
          value: {{ .Values.gitea.sshPort | quote }}
        - name: GITEA__database__DB_TYPE
          value: sqlite3
        - name: GITEA__security__INSTALL_LOCK
          value: "true"
        - name: GITEA__service__DISABLE_REGISTRATION
          value: "true"
      volumeMounts:
        - name: data
          mountPath: /var/lib/gitea
        - name: config
          mountPath: /etc/gitea
        - name: admin
          mountPath: /run/gitea-admin
          readOnly: true
      resources:
        limits:
          memory: {{ .Values.gitea.memoryLimit | quote }}
      # podman runs the probe; podcd health and status report it.
      livenessProbe:
        exec:
          command: ["curl", "-fsS", "-o", "/dev/null", "http://localhost:3000/api/healthz"]
        initialDelaySeconds: 60
        periodSeconds: 30
        failureThreshold: 5
