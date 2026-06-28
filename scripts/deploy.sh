#!/bin/bash

echo "=================================="
echo "Project : $PROJECT_NAME"
echo "Environment : $ENVIRONMENT"
echo "Company : $COMPANY"
echo "Location : $LOCATION"
echo "=================================="

echo "Creating Resource Group..."

az group create \
    --name $RESOURCE_GROUP \
    --location "$LOCATION"

echo "Creating Storage Account..."

az storage account create \
    --name $STORAGE_ACCOUNT \
    --resource-group $RESOURCE_GROUP \
    --location "$LOCATION" \
    --sku $STORAGE_SKU

echo "Deployment Completed."
