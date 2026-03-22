#!/bin/bash

cd ~/challenge/test-network
source ./scripts/setOrgPeerContext.sh 1

echo "Creating assets..."

peer chaincode invoke -C mychannel -n assetcc \
-c '{"Args":["CreateAsset","asset1","Alice","100"]}' >/dev/null 2>&1

peer chaincode invoke -C mychannel -n assetcc \
-c '{"Args":["CreateAsset","asset2","Bob","200"]}' >/dev/null 2>&1

peer chaincode invoke -C mychannel -n assetcc \
-c '{"Args":["CreateAsset","asset3","Charlie","300"]}' >/dev/null 2>&1

peer chaincode invoke -C mychannel -n assetcc \
-c '{"Args":["CreateAsset","asset4","David","400"]}' >/dev/null 2>&1

sleep 3

echo "Testing pagination..."

RESULT=$(peer chaincode query -C mychannel -n assetcc \
-c '{"Args":["GetAssetsWithPagination","2",""]}')

echo $RESULT

if [[ $RESULT == *"asset1"* && $RESULT == *"asset2"* ]]; then
  echo "Test Passed"
  exit 0
else
  echo "Test Failed"
  exit 1
fi