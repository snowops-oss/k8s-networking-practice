# Kubernetes networking practice

Files for practising Kubernetes networking on your own computer: a cluster whose nodes have the tools
you need, a small terminal setup, and one task sheet per lesson.

They belong to the SnowOps Learn course that prepares you for the CKNE exam. You can use them without
the course too.

## What is here

| File | What it does |
| --- | --- |
| [`Dockerfile`](Dockerfile) | A Kubernetes 1.37 node with `tcpdump`, `vim`, `less` and `sudo` added |
| [`exam-terminal.sh`](exam-terminal.sh) | `k` for `kubectl`, and `ssh <node>` to open a shell on a node |
| [`cluster.yaml`](cluster.yaml) | A three-node cluster with no network, for working without the lab |
| [`tasks/`](tasks) | The task sheets. New ones are added as lessons come out |

## Set up

You need macOS, Linux, or Windows with WSL2 (run everything inside Ubuntu), with `git` installed. Docker
should have 4 CPUs and 6 GB of memory.

### 1. Install the lab

[SnowOps Labs](https://github.com/snowops-oss/snowopslabs) is free and open source. It builds a cluster
with a problem in it, and it checks your answer. You control it with one command, `labctl`.

```bash
curl -fsSL https://labs.snowops.net/install.sh | sh
labctl --version
```

If your terminal can't find `labctl`, run the line the installer printed about your `PATH`.

### 2. Choose the cluster

Open `~/snowopslabs/.env` in an editor and set these four lines. Remove the `#` in front of a line that
has one.

```bash
PROFILE=kind
CLUSTER_NAME=ckne
CNI_PROVIDER=none
AGENTS=2
```

### 3. Check your computer

The first command installs what is missing, Docker included. The second one shows the result.

```bash
labctl setup-tools
labctl doctor
```

### 4. Get these files and build the node image

```bash
git clone https://github.com/snowops-oss/k8s-networking-practice.git
cd k8s-networking-practice
docker build -t ckne-node:1.37 .
```

### 5. Load the terminal and start

```bash
source exam-terminal.sh
labctl start
```

`labctl start` ends with an error that says the cluster has no network plugin. That is the right result
here: you are going to install one. Check it:

```bash
k get nodes          # three nodes, all NotReady
ssh ckne-worker      # you are on the node now
exit                 # and back again
```

**In every new terminal, run `source exam-terminal.sh` again**, above all before you build a cluster.
Without it, the lab builds nodes that have no `tcpdump` or `vim`. In a terminal where it is loaded, `ssh`
only reaches your practice nodes, so use another terminal for real servers.

## Change the cluster

| Cluster | `CNI_PROVIDER` in `.env` | Used for |
| --- | --- | --- |
| A, no network | `CNI_PROVIDER=none` | Installing a plugin, pod ranges, kube-proxy |
| B, kind's own network | put a `#` in front of the line | Packets, DNS, a second interface, Gateway API, Istio |
| C, Cilium | `CNI_PROVIDER=cilium` | Services, policies, encryption, BGP, two clusters |

Change the line, then rebuild. This deletes the old cluster and everything in it.

```bash
source exam-terminal.sh
labctl reset --rebuild
```

## Without the lab

`cluster.yaml` gives you cluster A with [kind](https://kind.sigs.k8s.io) alone. There is no brief and no
check. Do step 4 first, then:

```bash
source exam-terminal.sh
kind create cluster --name ckne --config cluster.yaml
```

## Clean up

```bash
labctl teardown                   # the lab's cluster
kind delete cluster --name ckne   # the cluster from cluster.yaml
```

## Something doesn't work?

Open an [issue](https://github.com/snowops-oss/k8s-networking-practice/issues) with the command you ran
and what it printed.

## About the exam

The tasks here are our own, written from the public curriculum. They are not real exam questions.
SnowOps is not affiliated with or endorsed by the CNCF or The Linux Foundation.

## License

[Apache 2.0](LICENSE)
