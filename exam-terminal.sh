# Load this in every terminal you practise in:  source exam-terminal.sh

# The lab builds its nodes from this image.
export KIND_NODE_IMAGE=ckne-node:1.37

# k is short for kubectl.
alias k=kubectl

# "ssh ckne-worker" opens a shell on that node. "exit" leaves it again.
ssh() { docker exec -it "$1" bash; }
