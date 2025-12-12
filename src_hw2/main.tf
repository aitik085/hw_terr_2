resource "yandex_vpc_network" "develop" {
  name = var.vpc_develop_name
}
resource "yandex_vpc_subnet" "develop" {
  name           = var.vpc_develop_name
  zone           = var.default_zone
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.cidr_develop
}

resource "yandex_vpc_network" "db" {
  name = var.vpc_db_name
}
resource "yandex_vpc_subnet" "db" {
  name           = var.vpc_db_name
  zone           = var.zone_b
  network_id     = yandex_vpc_network.db.id
  v4_cidr_blocks = var.cidr_db
}


data "yandex_compute_image" "ubuntu" {
  family = var.vm_web_image_family
}

