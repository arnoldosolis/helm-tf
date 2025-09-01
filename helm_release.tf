resource "helm_release" "nginx" {
  name       = "nginx"
  repository = "https://charts.bitnami.com/bitnami"
  chart      = "nginx"
  namespace  = "nginx2"
  wait = false
  create_namespace = "true"

  values = [
    file("${path.module}/nginx-values.yaml")
  ]
}
