terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
}

provider "yandex" {
  service_account_key_file = "key.json"
  cloud_id  = "b1gbkdd920en4jkag03u"
  folder_id = "b1ggr6msm718tb98cp95"
  zone      = "ru-central1-d"
}
