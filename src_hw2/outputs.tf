output "vm_connection_info" {
  description = "Информация для подключения и идентификации виртуальных машин"
  value = {    
    "${yandex_compute_instance.platform.name}" = {
      instance_name = yandex_compute_instance.platform.name
      external_ip   = yandex_compute_instance.platform.network_interface[0].nat_ip_address
      internal_ip   = yandex_compute_instance.platform.network_interface[0].ip_address
      fqdn          = yandex_compute_instance.platform.fqdn
      ssh_command   = "ssh ubuntu@${yandex_compute_instance.platform.network_interface[0].nat_ip_address}"
    }    
    "${yandex_compute_instance.database.name}" = {
      instance_name = yandex_compute_instance.database.name
      external_ip   = yandex_compute_instance.database.network_interface[0].nat_ip_address
      internal_ip   = yandex_compute_instance.database.network_interface[0].ip_address
      fqdn          = yandex_compute_instance.database.fqdn
      ssh_command   = "ssh ubuntu@${yandex_compute_instance.database.network_interface[0].nat_ip_address}"
    }    
  }
}

