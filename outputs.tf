locals {
  keda_yaml = file("${path.module}/keda.yaml")
  version   = "2.21.2"
}

output "addons" {
  value = [{
    name : "keda"
    version : local.version
    content : local.keda_yaml
  }]
}
