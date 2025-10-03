
data "rancher2_cluster_v2" "harvester" {
  name = "${var.cluster_id}"
}

# Create a new Cloud Credential for an imported Harvester cluster
resource "rancher2_cloud_credential" "harvester" {
  name = "${var.cluster_name}"
  harvester_credential_config {
    cluster_id = data.rancher2_cluster_v2.harvester.cluster_v1_id
    cluster_type = "imported"
    kubeconfig_content = data.rancher2_cluster_v2.harvester.kube_config
  }
}

resource "rancher2_machine_config_v2" "controlplane" {
  generate_name = "${var.controlplane_pool_name}"
  harvester_config {
    vm_namespace = "${var.namespace}"
    cpu_count = "${var.ctrl_cpu}"
    memory_size = "${var.ctrl_mem}"
    disk_info = <<EOF
    {
        "disks": [{
            "imageName": "${var.namespace}/${var.image}",
            "size": ${var.disk_size},
            "bootOrder": 1
        }]
    }
    EOF
    network_info = <<EOF
    {
        "interfaces": [{
            "networkName": "${var.namespace}/${var.network_name}"
        }]
    }
    EOF
    ssh_user = "${var.ssh_user}"
    user_data = <<EOF
    users:
    - default
    - name: ${var.ssh_user}
      ssh_authorized_keys:
         - ${var.ssh_key}
      password: ${var.password}
      chpasswd:
         expire: false
      ssh_pwauth: true
      sudo: "ALL=(ALL) NOPASSWD:ALL"
    package_update: true
    packages:
      - qemu-guest-agent
      - iptables
    runcmd:
      - - systemctl
        - enable
        - '--now'
        - qemu-guest-agent.service
    EOF
  }
}

resource "rancher2_machine_config_v2" "worker" {
  generate_name = "${var.worker_pool_name}"
  harvester_config {
    vm_namespace = "${var.namespace}"
    cpu_count = "${var.worker_cpu}"
    memory_size = "${var.worker_mem}"
    disk_info = <<EOF
    {
        "disks": [{
            "imageName": "${var.namespace}/${var.image}",
            "size": ${var.disk_size},
            "bootOrder": 1
        }]
    }
    EOF
    network_info = <<EOF
    {
        "interfaces": [{
            "networkName": "${var.namespace}/${var.network_name}"
        }]
    }
    EOF
    ssh_user = "${var.ssh_user}"
    user_data = <<EOF
    users:
    - default
    - name: ${var.ssh_user}
      ssh_authorized_keys:
         - ${var.ssh_key}
      password: ${var.password}
      chpasswd:
         expire: false
      ssh_pwauth: true
      sudo: "ALL=(ALL) NOPASSWD:ALL"
    package_update: true
    packages:
      - qemu-guest-agent
      - iptables
    runcmd:
      - - systemctl
        - enable
        - '--now'
        - qemu-guest-agent.service
    EOF
  }
}



# Create a new cluster with harvester as the cloud provider
resource "rancher2_cluster_v2" "cluster" {
  name = "${var.cluster_name}"
  kubernetes_version = "${var.rke2_version}"
  rke_config {

    machine_pools {
      name = "controlplane"
      cloud_credential_secret_name = rancher2_cloud_credential.harvester.id
      control_plane_role = true
      etcd_role = true
      worker_role = false
      quantity = "${var.number_controlplane}"
      machine_config {
        kind = rancher2_machine_config_v2.controlplane.kind
        name = rancher2_machine_config_v2.controlplane.name
      }
    }
    machine_pools {
      name = "worker"
      cloud_credential_secret_name = rancher2_cloud_credential.harvester.id
      control_plane_role = false
      etcd_role = false
      worker_role = true
      quantity = "${var.number_worker}"
      machine_config {
        kind = rancher2_machine_config_v2.worker.kind
        name = rancher2_machine_config_v2.worker.name
      }
    }





    machine_selector_config {
      config = <<EOF
        cloud-provider-config: ${jsonencode(file("${path.module}/${var.cluster_name}-kubeconfig"))}
        cloud-provider-name: "harvester"
      EOF
    }

    machine_global_config = <<EOF
cni: "${var.cni}"
disable-kube-proxy: false
etcd-expose-metrics: false
EOF
    upgrade_strategy {
      control_plane_concurrency = "10%"
      worker_concurrency = "10%"
    }
    etcd {
      snapshot_schedule_cron = "0 */5 * * *"
      snapshot_retention = 5
    }
    chart_values = <<EOF
harvester-cloud-provider:
  clusterName: ${var.cluster_name}
  cloudConfigPath: /var/lib/rancher/rke2/etc/config-files/cloud-provider-config
EOF
  }
}
