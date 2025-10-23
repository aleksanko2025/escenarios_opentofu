##############################################
# escenario.tf — Definición del escenario
##############################################

locals {

  ##############################################
  # Redes a crear
  ##############################################

  networks = {
    nat-dhcp = {
      name      = "nat-dhcp"
      mode      = "nat"
      domain    = "example.com"
      addresses = ["192.168.110.0/24"]
      bridge    = "virbr10"
      dhcp      = true
      dns       = true
      autostart = true
    }

#    muy-aislada = {
#      name      = "muy-aislada"
#      mode      = "none" # sin conectividad
#      bridge    = "virbr14"
#      autostart = true
#    }

#    new-nat = {
#      name      = "new-nat"
#      mode      = "nat"
#      domain    = "example.com"
#      addresses = ["192.168.120.0/24"]
#      bridge    = "virbr11"
#      dhcp      = true
#      dns       = true
#      autostart = true
#    }

  }

  ##############################################
  # Máquinas virtuales a crear
  ##############################################

  servers = {
    servidorOracle = {
      name       = "servidorOracle"
      memory     = 1024
      vcpu       = 2
      base_image = "debian13-base.qcow2"

      networks = [
        { network_name = "nat-dhcp", wait_for_lease = true }
      ]

      disks = [
        { name = "data", size = 5 * 1024 * 1024 * 1024 }
      ]

      user_data      = "${path.module}/cloud-init/servidor/user-data.yaml"
      network_config = "${path.module}/cloud-init/servidor/network-config.yaml"
    }

    clienteOracle = {
      name       = "clienteOracle"
      memory     = 1024
      vcpu       = 2
      base_image = "debian13-base.qcow2"

      networks = [
        { network_name = "nat-dhcp", wait_for_lease = true }
      ]

      disks = [
        { name = "data", size = 5 * 1024 * 1024 * 1024 }
      ]

      user_data      = "${path.module}/cloud-init/cliente/user-data.yaml"
      network_config = "${path.module}/cloud-init/cliente/network-config.yaml"
    }

  }
}

