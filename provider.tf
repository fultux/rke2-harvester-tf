terraform {
required_providers {
    rancher2 = {
        source  = "rancher/rancher2"
        version = "8.1.0"
        }
}
}
# Configure the Rancher2 provider to admin
provider "rancher2" {
  api_url    = "${var.rancher_url}" # API Endpoint on Account & API Keys page
    access_key = "${var.access_token}"
    secret_key = "${var.secret_key}"
    insecure   = true # Set to true if the Rancher server uses a self-signed certificate
  }
