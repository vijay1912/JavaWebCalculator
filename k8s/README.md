# Run the calculator on Docker Desktop Kubernetes

These steps build and run the calculator locally on Docker Desktop's Kubernetes
cluster. No image registry or public endpoint is required.

## Prerequisites

- Docker Desktop installed and running on Windows.
- Kubernetes enabled in Docker Desktop (**Settings → Kubernetes**). A single-node
  `kubeadm` cluster is sufficient for local development.
- If using WSL, enable your distribution in **Settings → Resources → WSL
  Integration**, then reopen its terminal.
- Maven, Docker CLI, and `kubectl` available in the terminal.

From WSL, Docker should be able to reach the Docker Desktop engine:

```sh
docker info
kubectl config use-context docker-desktop
kubectl get nodes
```

Confirm the node reports `Ready` before deploying. If `docker info` reports
permission denied, check Docker Desktop's WSL integration for the distribution
in use; do not change `/var/run/docker.sock` permissions. Run Linux commands such
as `docker info` and `kubectl` in the WSL terminal, not PowerShell.

## Build and deploy

Run these commands from the repository root, using the branch/version you want
to test:

```sh
mvn clean package
docker build -t ghcr.io/vijay1912/javawebcalculator:latest .
kubectl apply -f k8s/
kubectl rollout restart deployment/javawebcalculator
kubectl rollout status deployment/javawebcalculator
```

The Docker image tag must match the image in `k8s/deployment.yaml`. The restart
ensures an existing deployment replaces its pod with the locally rebuilt image.

## Open the application

Start port forwarding:

```sh
kubectl port-forward service/javawebcalculator 8080:80
```

Keep this command running and open <http://localhost:8080>. Press `Ctrl+C` to
stop port forwarding.

## Check the deployment

Use another terminal while port forwarding is active:

```sh
kubectl get nodes -o wide
kubectl get deployment,service -l app=javawebcalculator
kubectl get pods -l app=javawebcalculator -o wide
```

The pod's `NODE` column shows where it is running. On a single-node Docker
Desktop cluster it should show `docker-desktop`. To inspect pod details or logs:

```sh
kubectl describe pods -l app=javawebcalculator
kubectl logs -l app=javawebcalculator
```

The same resources are visible in Docker Desktop's **Kubernetes** dashboard,
usually in the `default` namespace.

## Remove the local deployment

```sh
kubectl delete -f k8s/
```

## Optional: publish an image to GitHub Container Registry

Publishing is only needed when deploying to a cluster that cannot use the local
Docker Desktop image:

```sh
mvn clean package
docker build -t ghcr.io/vijay1912/javawebcalculator:latest .
docker push ghcr.io/vijay1912/javawebcalculator:latest
kubectl apply -f k8s/
kubectl rollout status deployment/javawebcalculator
```

Ensure the cluster can pull the package. The Kubernetes Service is a `ClusterIP`,
so it is internal to the cluster; use port forwarding locally or configure an
Ingress separately for a public endpoint.
