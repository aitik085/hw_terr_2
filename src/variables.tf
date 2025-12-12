###cloud vars


variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "default_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "zone_b" {
  type        = string
  default     = "ru-central1-b"
  description = "https://cloud.yandex.ru/docs/overview/concepts/geo-scope"
}

variable "cidr_develop" {
  type        = list(string)
  default     = ["10.0.1.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "cidr_db" {
  type        = list(string)
  default     = ["10.0.2.0/24"]
  description = "https://cloud.yandex.ru/docs/vpc/operations/subnet-create"
}

variable "vpc_develop_name" {
  type        = string
  default     = "develop"
  description = "VPC network & subnet name"
}

variable "vpc_db_name" {
  type        = string
  default     = "db"
  description = "VPC network & subnet name"
}

###ssh vars
variable "vms_ssh_public_root_key" {
  type        = string
  sensitive   = true
  default     = "<your_ssh_ed25519_key>"
  description = "ssh-keygen -t ed25519"
}

### yandex_compute_image vars netology-develop-platform-web
variable "vm_web_image_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "Семейство образа для ВМ."
}

### yandex_compute_instance vars vm_web
variable "vm_web_name" {
  type        = string
  default     = "netology-develop-platform-web"
  description = "Имя виртуальной машины."
}

variable "vm_web_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "Платформа для ВМ."
}

/*
variable "vm_web_cores" {
  type        = number
  default     = 2
  description = "Количество ядер процессора ВМ."
}

variable "vm_web_memory" {
  type        = number
  default     = 1
  description = "Объем оперативной памяти ВМ в ГБ."
}

variable "vm_web_core_fraction" {
  type        = number
  default     = 20
  description = "Доля ядра CPU в %."
}
*/

variable "vm_web_preemptible" {
  type        = bool
  default     = true
  description = "Признак прерываемой ВМ."
}

### yandex_compute_image vars vm_db
variable "vm_db_image_family" {
  type        = string
  default     = "ubuntu-2004-lts"
  description = "Семейство образа для ВМ."
}

### yandex_compute_instance vars vm_db
variable "vm_db_name" {
  type        = string
  default     = "netology-develop-platform-db"
  description = "Имя виртуальной машины."
}

variable "vm_db_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "Платформа для ВМ."
}

/*
variable "vm_db_cores" {
  type        = number
  default     = 2
  description = "Количество ядер процессора ВМ."
}

variable "vm_db_memory" {
  type        = number
  default     = 2
  description = "Объем оперативной памяти ВМ в ГБ."
}

variable "vm_db_core_fraction" {
  type        = number
  default     = 20
  description = "Доля ядра CPU в %."
}
*/

variable "vm_db_preemptible" {
  type        = bool
  default     = true
  description = "Признак прерываемой ВМ."  
}

variable "vms_resources" {
  description = "Конфигурация ресурсов (CPU, RAM, Core Fraction) для ВМ."
  type = map(object({
    cores         = number
    memory        = number
    core_fraction = number
}))
  default = {
    platform = { # Используем 'platform' как ключ для ВМ 'platform'
      cores         = 2
      memory        = 1
      core_fraction = 20
    }
    database = { # Используем 'database' как ключ для ВМ 'database'
      cores         = 2
      memory        = 2
      core_fraction = 20
    }
  }
}

variable "vm_metadata_base" {
  description = "Базовые статические метаданные для ВМ."
  type        = map(string)
  default = {
    "serial-port-enable" = "1"
  }
}