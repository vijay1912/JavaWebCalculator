# Deploy the calculator from WSL to Docker Desktop Kubernetes

This guide covers setting up Ubuntu on WSL, connecting it to Docker Desktop,
checking out the calculator feature branch, building the app, and deploying it
to Docker Desktop's local Kubernetes cluster.

## 1. Open Ubuntu (WSL), not PowerShell

You can open **Ubuntu** from the Windows Start menu. Alternatively, in
PowerShell run:

```powershell
wsl
```

Continue only after the prompt changes from `PS C:\...>` to a Linux prompt such
as `vijaykumar@LAPTOP:...$`. Commands using `sudo`, `apt`, `/mnt/c/...`, `env`,
and `unset` below are Linux commands and must be run in Ubuntu.

To see installed WSL distributions from PowerShell:

```powershell
wsl --list --verbose
```

## 2. Enable Docker Desktop integration for Ubuntu

In Docker Desktop:

1. Open **Settings → General** and enable **Use the WSL 2 based engine**.
2. Open **Settings → Resources → WSL Integration** and enable integration for
   the Ubuntu distribution you will use.
3. Open **Settings → Kubernetes**, enable Kubernetes, and apply the settings.
   A single-node `kubeadm` cluster is enough for this calculator.
4. Wait for Docker Desktop to report Kubernetes as running.

After changing WSL settings, restart WSL from PowerShell:

```powershell
wsl --shutdown
```

Reopen Ubuntu from the Start menu or run `wsl` again in PowerShell. Verify the
Docker client and server are both available from Ubuntu:

```sh
docker version
docker info
```

`docker version` should report a Linux client (for example, `linux/amd64`), and
`docker info` should include Server details. If Docker works in PowerShell but
not in Ubuntu, check that integration is enabled for the exact Ubuntu
distribution. Do not use `chmod` on `/var/run/docker.sock`; it is not the right
fix for Docker Desktop WSL integration.

## 3. Check GitHub access and proxy settings

If Git commands cannot reach GitHub, inspect proxy variables in Ubuntu:

```sh
env | grep -i proxy
```

Proxy settings can contain credentials; inspect the output locally and do not
paste it into public chats or issues. If it contains a stale proxy such as
`proxy.company.com` and you do not need a company proxy, temporarily clear proxy
variables in the current Ubuntu terminal and test GitHub:

```sh
unset HTTP_PROXY HTTPS_PROXY ALL_PROXY http_proxy https_proxy all_proxy
git ls-remote https://github.com/vijay1912/JavaWebCalculator.git
```

These `unset` commands affect only the current terminal session. If your network
requires a company proxy, ask your IT team for the correct proxy settings rather
than guessing. If Docker image pulls use a stale proxy, update Docker Desktop's
**Proxies** settings and apply/restart Docker Desktop too.

## 4. Install Git and Maven

Install these packages in Ubuntu if they are not already present:

```sh
sudo apt update
sudo apt install -y git maven
```

Docker Desktop supplies Docker integration; do not install a separate Docker
daemon inside WSL for this workflow. Confirm required commands are available:

```sh
git --version
mvn --version
docker version
kubectl version --client
```

## 5. Clone or update the feature branch

For a fresh checkout, clone the feature branch:

```sh
git clone --branch feature/interest-calculator --single-branch \
  https://github.com/vijay1912/JavaWebCalculator.git
cd JavaWebCalculator
```

For an existing checkout, first go to the repository root. For example, if it is
under `C:\Windows\System32\JavaWebCalculator`, its WSL path is:

```sh
cd /mnt/c/Windows/System32/JavaWebCalculator
```

Then update the feature branch:

```sh
git switch feature/interest-calculator
git pull origin feature/interest-calculator
```

If the branch does not exist in the local checkout yet:

```sh
git fetch origin
git switch --track -c feature/interest-calculator origin/feature/interest-calculator
```

Confirm the current branch before building:

```sh
git status --short --branch
```

The output should show `feature/interest-calculator`.

## 6. Verify the local Kubernetes cluster

Run these commands in Ubuntu:

```sh
kubectl config get-contexts
kubectl config use-context docker-desktop
kubectl get nodes
```

The context should include `docker-desktop`, and the node should show `Ready`.
If Kubernetes API requests fail at `localhost:8080`, the cluster context is
missing or not selected; do not use `kubectl apply --validate=false` to bypass
that issue. Enable/start Kubernetes in Docker Desktop and select its context.

## 7. Build and deploy the calculator

Run from the repository root:

```sh
mvn clean verify
docker build -t ghcr.io/vijay1912/javawebcalculator:latest .
kubectl apply -f k8s/
kubectl rollout restart deployment/javawebcalculator
kubectl rollout status deployment/javawebcalculator
```

Maven verifies the project; Docker also builds the WAR as part of the image
build, so a pre-existing `target/` directory is not required. The image tag must
match `image:` in `k8s/deployment.yml`. Restarting the deployment makes an
existing deployment use the rebuilt image.

## 8. Open the calculator

Start port forwarding:

```sh
kubectl port-forward service/javawebcalculator 8080:8080
```

Leave that terminal running and open <http://localhost:8080> in a browser. Stop
port forwarding with `Ctrl+C`.

## 9. Check the pod and node

Open a second Ubuntu terminal while port forwarding is active:

```sh
kubectl get nodes -o wide
kubectl get deployment,service -l app=javawebcalculator
kubectl get pods -l app=javawebcalculator -o wide
```

The `NODE` column on the pod shows which node runs the app. With the recommended
single-node local cluster, it should show `docker-desktop`. For pod details and
application logs:

```sh
kubectl describe pods -l app=javawebcalculator
kubectl logs -l app=javawebcalculator
```

You can also inspect the resources in Docker Desktop's **Kubernetes** dashboard,
usually in the `default` namespace.

## Troubleshooting deployment

- **Docker says permission denied:** verify WSL Integration is enabled for this
  Ubuntu distro, then run `wsl --shutdown` in PowerShell and reopen Ubuntu.
- **Kubernetes context is missing or API connection is refused:** make sure
  Kubernetes is enabled and running in Docker Desktop, then check
  `kubectl config get-contexts`.
- **Rollout does not complete:** inspect `kubectl get pods -l
  app=javawebcalculator -o wide`, then `kubectl describe pods -l
  app=javawebcalculator` and `kubectl logs -l app=javawebcalculator`.
- **Git or image pulls fail due to a proxy:** check the current Ubuntu proxy
  environment and Docker Desktop's proxy configuration. Use the actual proxy
  details from IT if a proxy is required.

## Remove the Kubernetes deployment

```sh
kubectl delete -f k8s/
```

## Run with Docker only (optional)

To run the image directly in Docker instead of Kubernetes:

```sh
docker run --rm -p 8080:8080 ghcr.io/vijay1912/javawebcalculator:latest
```

Open <http://localhost:8080>. Do not run this and Kubernetes port forwarding at
the same time if both need host port 8080.
