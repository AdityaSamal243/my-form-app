apiVersion: apps/v1
kind: Deployment
metadata:
  name: my-form-app
spec:
  replicas: 1
  selector:
    matchLabels:
      app: my-form-app
  template:
    metadata:
      labels:
        app: my-form-app
    spec:
      containers:
      - name: app
        image: __IMAGE_TAG__  # Will be replaced by Jenkins
        ports:
        - containerPort: 5000
---
apiVersion: v1
kind: Service
metadata:
  name: my-form-app-service
spec:
  type: LoadBalancer
  selector:
    app: my-form-app
  ports:
    - protocol: TCP
      port: 80
      targetPort: 5000
