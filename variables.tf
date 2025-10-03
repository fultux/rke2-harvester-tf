variable "cluster_id" {
  type = string
  description = "Harvester cluster Id"
}

variable "cluster_name" {
  type = string
  description = "Name of the cluster you want to create"
  }

variable "controlplane_pool_name" {
  type = string
  description = "Controlplane machine pool name"
  }

variable "namespace" {
    type = string
    description = "Namespace where the cluster is located"

  }

variable "ctrl_cpu" {
  type = number
  description = "Number of CPU per controlplane"
  }

variable "ctrl_mem" {
    type = number
    description = "Amount of memory per controlplane"
    }

variable "image" {
  type = string
  description = "Name of the image used to build the nodes"
    }

variable "disk_size" {
  type = number
  description = "Size of the disk"
}

variable "network_name" {
  type = string
  description = "Name of the Network wher the VM will reside"
}

variable "ssh_user" {
  type = string
  description = "ssh user"
}

variable "ssh_key" {
  type = string
  description = "SSH key"
}


variable "password" {
  type = string
  description = "Password for the SSH user"
}

variable "worker_pool_name" {
  type = string
  description = "Controlplane machine pool name"
  }

variable "worker_cpu" {
  type = number
  description = "Number of CPU per worker"
  }

variable "worker_mem" {
    type = number
    description = "Amount of memory per worker"
    }

variable "rke2_version" {
  type = string
  description = "Version of the Rke2 engine"
}

variable "cni" {
  type = string
  description = "CNI to be deployed on the Kubernetes cluster"

}

variable "rancher_url" {
  type = string
  description = "Rancher API URL"
}

variable "access_token" {
  type = string
  description = "Rancher API access token"

}


variable "secret_key" {
  type = string
  description = "Rancher API secret key"

}

variable "number_controlplane" {
  type = number
  description = "Number of controlplane nodes"

}

variable "number_worker" {
  type = number
  description = "Number of worker nodes"

}
