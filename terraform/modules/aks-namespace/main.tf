resource "kubernetes_namespace" "team_ns" {
  metadata {
    name = var.namespace_name
    labels = {
      "app.kubernetes.io/managed-by" = "idp-terraform"
      "team"                         = var.team_name
      "environment"                  = var.environment
    }
  }
}

resource "kubernetes_resource_quota" "team_quota" {
  metadata {
    name      = "${var.namespace_name}-quota"
    namespace = kubernetes_namespace.team_ns.metadata[0].name
  }
  spec {
    hard = {
      "requests.cpu"    = var.cpu_request_limit
      "requests.memory" = var.memory_request_limit
      "limits.cpu"      = var.cpu_hard_limit
      "limits.memory"   = var.memory_hard_limit
      "pods"            = var.max_pods
    }
  }
}

resource "kubernetes_role_binding" "team_admin" {
  metadata {
    name      = "${var.team_name}-namespace-admin"
    namespace = kubernetes_namespace.team_ns.metadata[0].name
  }
  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "ClusterRole"
    name      = "edit"
  }
  subject {
    kind      = "Group"
    name      = var.entra_group_object_id
    api_group = "rbac.authorization.k8s.io"
  }
}
