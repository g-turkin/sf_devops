# Создание сети и подсети
resource "yandex_vpc_network" "network" {
  name = "django-network"
}

resource "yandex_vpc_subnet" "subnet" {
  name           = "django-subnet"
  zone           = var.yc_zone
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = ["192.168.10.0/24"]
}

# Создание виртуальных машин
resource "yandex_compute_instance" "k8s_master" {
  name        = var.master_server_name
  platform_id = "standard-v2"
  zone        = var.yc_zone
  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = "fd87mvkhqjpv5a70d3n2" # Ubuntu 20.04 LTS
      size   = 50
    }
  }

  network_interface {
    subnet_id    = yandex_vpc_subnet.subnet.id
    nat_ip_address = true
  }

  metadata = {
    user-data = file("meta-data.sh")
  }
}

resource "yandex_compute_instance" "k8s_app" {
  name        = var.app_server_name
  platform_id = "standard-v2"
  zone        = var.yc_zone
  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = "fd87mvkhqjpv5a70d3n2" # Ubuntu 20.04 LTS
      size   = 50
    }
  }

  network_interface {
    subnet_id    = yandex_vpc_subnet.subnet.id
    nat_ip_address = true
  }

  metadata = {
    user-data = file("meta-data.sh")
  }
}

resource "yandex_compute_instance" "monitoring_srv" {
  name        = var.srv_server_name
  platform_id = "standard-v2"
  zone        = var.yc_zone
  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = "fd87mvkhqjpv5a70d3n2" # Ubuntu 20.04 LTS
      size   = 50
    }
  }

  network_interface {
    subnet_id    = yandex_vpc_subnet.subnet.id
    nat_ip_address = true
  }

  metadata = {
    user-data = file("meta-data.sh")
  }
}