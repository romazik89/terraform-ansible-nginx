# Используем существующую сеть и подсеть
data "yandex_vpc_subnet" "existing-subnet" {
  subnet_id = "fl8jlvb6mjmos07l5l8p"  # test-subnet-1
}

resource "yandex_compute_disk" "boot-disk" {
  for_each = var.virtual_machines
  name     = each.value["disk_name"]
  type     = "network-hdd"
  zone     = "ru-central1-d"  # Зона существующей подсети
  size     = each.value["disk"]
  image_id = each.value["template"]
}

resource "yandex_compute_instance" "virtual_machine" {
  for_each        = var.virtual_machines
  name            = each.value["vm_name"]
  zone            = "ru-central1-d"  # Зона существующей подсети
  platform_id     = "standard-v2"    # Исправлено: v2 вместо v1

  resources {
    cores  = each.value["vm_cpu"]
    memory = each.value["ram"]
  }

  boot_disk {
    disk_id = yandex_compute_disk.boot-disk[each.key].id
  }

  network_interface {
    subnet_id = data.yandex_vpc_subnet.existing-subnet.id
    nat       = false
  }

  metadata = {
    ssh-keys = "romik:${file("/root/.ssh/id_rsa.pub")}"
  }
}
