locals { 
  vm_platform_name = "${var.vpc_develop_name}-${var.vm_web_name}-${var.default_zone}"
  vm_database_name = "${var.vpc_db_name}-${var.vm_db_name}-${var.zone_b}"
  vm_metadata = merge(
    var.vm_metadata_base, 
    {
      "ssh-keys" = "ubuntu:${var.vms_ssh_public_root_key}" 
    }
  )
}