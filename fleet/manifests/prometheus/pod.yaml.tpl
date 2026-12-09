apiVersion: v1
kind: Pod
metadata:
  name: prometheus
  annotations:
    io.podcd.networks: {{ .Values.network | quote }}
spec:
  restartPolicy: Always
  volumes:
    - name: data
      persistentVolumeClaim:
        claimName: prometheus-data
    - name: config
      configMap:
        name: prometheus-config
  containers:
    - name: prometheus
      image: {{ .Values.images.prometheus | quote }}
      args:
        - --config.file=/etc/prometheus/prometheus.yml
        - --storage.tsdb.path=/prometheus
        - --storage.tsdb.retention.time={{ .Values.prometheus.retention }}
      ports:
        - containerPort: 9090
          hostPort: 9090
          hostIP: 127.0.0.1
      volumeMounts:
        - name: data
          mountPath: /prometheus
        - name: config
          mountPath: /etc/prometheus
          readOnly: true
      resources:
        limits:
          memory: 512Mi
