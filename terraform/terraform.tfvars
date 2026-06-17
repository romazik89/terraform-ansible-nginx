virtual_machines = {
    "web-1" = {
      vm_name      = "web-1"
      vm_desc      = "Web server 1 (отдающий Nginx)"
      vm_cpu       = 2
      ram          = 2
      disk         = 15
      disk_name    = "web-1-disk"
      template     = "fd85bll745cg76f707mq"
    },
    "web-2" = {
      vm_name      = "web-2"
      vm_desc      = "Web server 2 (отдающий Nginx)"
      vm_cpu       = 2
      ram          = 2
      disk         = 15
      disk_name    = "web-2-disk"
      template     = "fd85bll745cg76f707mq"
    },
    "proxy" = {
      vm_name      = "proxy"
      vm_desc      = "Proxy server (порт 3000 -> web-1:80)"
      vm_cpu       = 2
      ram          = 2
      disk         = 15
      disk_name    = "proxy-disk"
      template     = "fd85bll745cg76f707mq"
    }
}
