provider "kubernetes" {
  config_path = pathexpand("~/.kube/config")
}

resource "kubernetes_namespace_v1" "kiratech" {
  metadata {
    name = "kiratech-test"
  }
}
