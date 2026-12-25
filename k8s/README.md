# Kubernetes deployment

Build and publish the application image to GitHub Container Registry. The
Dockerfile builds the WAR as part of the image build:

```sh
docker build -t ghcr.io/vijay1912/javawebcalculator:latest .
docker push ghcr.io/vijay1912/javawebcalculator:latest
```

The image must be readable by the Kubernetes cluster. Then apply the resources:

```sh
kubectl apply -f k8s/
kubectl rollout status deployment/javawebcalculator
kubectl get service javawebcalculator
```

The Service uses `NodePort` 30080 and serves port 8080. To access it locally,
forward port 8080:

```sh
kubectl port-forward service/javawebcalculator 8080:8080
```

Open `http://localhost:8080`. The application is also reachable on port 30080
of a Kubernetes node.

For detailed Docker Desktop and WSL setup instructions, see [`wsl.md`](../wsl.md).
