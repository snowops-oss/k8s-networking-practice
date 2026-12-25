# A Kubernetes node with the tools you need to look at its network.
FROM kindest/node:v1.37.0
RUN apt-get update \
  && apt-get install -y --no-install-recommends tcpdump vim less sudo \
  && rm -rf /var/lib/apt/lists/*
