## How To
- Connect to Rancher and generate API keys
- Create a terraform.tfvars file based on the example file terraform.tvars.example file present in the repository and edit the variables to your needs.
- make the script get_kubeconfig_harvester.sh executable
```
chmod +x get_kubeconfig_harvester.sh
```
- Run the script to generate the cloud-provider configuration for your clusters
```
./get_kubeconfig_harvester.sh
```
- Run terraform init
```
terraform init
```
- Plan and apply
```
terraform plan
terraform run
```

- to remove a cluster
```
terraform destroy
```
