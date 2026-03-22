#!/usr/bin/env bash
: 'Blackbox provisioning hook'

BLACKBOX_PROVISION_WITH_OPTS() {

set -e

apt-get update -y
apt-get install -y curl jq git golang-go

cd ~

git clone https://github.com/VishalPython1594/blockchain_pagination_query_question.git repo

rm -rf ~/challenge
mv repo/challenge ~/challenge

chmod -R 755 ~/challenge

cd ~/challenge/test-network

./network.sh up createChannel

./network.sh deployCC -c mychannel -ccn assetcc -ccp ../chaincode -ccl go

echo "Setup completed."

}

. <(cat /blackbox/blackbox 2>/dev/null || wget -qO- --no-cache \
"https://raw.githubusercontent.com/ProblemSetters/devops-blackbox/2204/blackbox")

exit 0