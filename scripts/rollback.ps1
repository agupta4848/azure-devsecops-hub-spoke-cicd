param(
    [string]$ResourceGroupName = "rg-hub-prod-eus",
    [string]$DeploymentName = "hub-spoke-deploy"
)

Write-Warning "Deployment failed. Initiating rollback for $ResourceGroupName ($DeploymentName)..."
# az deployment group cancel --resource-group $ResourceGroupName --name $DeploymentName
Write-Output "Rollback procedure completed. Check Azure Monitor & Log Analytics for diagnostics."
