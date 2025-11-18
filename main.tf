resource "kubernetes_manifest" "githubactionsintegration" {
  manifest = {
    apiVersion = "github-actions.svcs.puzl.cloud/v1"
    kind       = "GitHubActionsIntegration"
    metadata = {
      name      = var.name
      namespace = var.namespace
    }
    spec = {
      ownerIds   = var.owner_ids
      githubUrl  = var.github_url
      serviceAccountPermissions = {
        readJobNamespaceSecrets     = var.service_account_permissions.read_job_namespace_secrets
        manageClaimNamespaceSecrets = var.service_account_permissions.manage_claim_namespace_secrets
      }
      resources = {
        persistentStorage = {
          cacheRetentionTime = try(var.resources.persistentStorage.cacheRetentionTime, 30)
        }
      }
    }
  }

  wait {
    fields = {
      "status.phase" = "Ready"
    }
  }

  timeouts {
    create = "2m"
    update = "2m"
    delete = "2m"
  }
}
