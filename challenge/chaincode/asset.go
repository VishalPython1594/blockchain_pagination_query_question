package main

import (
	"encoding/json"
	"fmt"
	"strconv"

	"github.com/hyperledger/fabric-contract-api-go/contractapi"
)

type SmartContract struct {
	contractapi.Contract
}

type Asset struct {
	ID    string `json:"id"`
	Owner string `json:"owner"`
	Value string `json:"value"`
}

// CreateAsset
func (s *SmartContract) CreateAsset(ctx contractapi.TransactionContextInterface, id, owner, value string) error {

	// TODO:
	// 1. Create asset struct
	// 2. Store using PutState

	return nil
}

// GetAssetsWithPagination
func (s *SmartContract) GetAssetsWithPagination(ctx contractapi.TransactionContextInterface, pageSizeStr, bookmark string) (string, error) {

	// TODO:
	// 1. Convert pageSizeStr → int32
	// 2. Call GetStateByRangeWithPagination
	// 3. Iterate results
	// 4. Build JSON response:
	//    {
	//      "records": [...],
	//      "bookmark": "..."
	//    }

	return "", fmt.Errorf("not implemented")
}

func main() {
	cc, _ := contractapi.NewChaincode(new(SmartContract))
	cc.Start()
}