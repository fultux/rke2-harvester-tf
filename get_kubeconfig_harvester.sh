# Generate harvester cloud provider kubeconfig
set -x
#RANCHER_SERVER_URL="https://rancher.work.lan"
#RANCHER_ACCESS_KEY="token-4trsx"
#RANCHER_SECRET_KEY="tvvrfflw7ddd5v7rcdnqt6jv2vd79gwq68fv9wkhbh4bcqvqzcnkl7"
#HARVESTER_CLUSTER_ID="c-g8hjq"
#NAMESPACE=vms
#CLUSTER_NAME="harvester-cl5"
source ./terraform.tfvars


curl -k -X POST ${rancher_url}/k8s/clusters/${cluster_id}/v1/harvester/kubeconfig \
-H 'Content-Type: application/json' \
-u ${access_token}:${secret_key} \
-d '{"clusterRoleName": "harvesterhci.io:cloudprovider", "namespace": "'${namespace}'", "serviceAccountName": "'${cluster_name}'"}' | xargs | sed 's/\\n/\n/g' > ${cluster_name}-kubeconfig
