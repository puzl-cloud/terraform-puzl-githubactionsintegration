output "claim_namespace_ref" {
  value = try(kubernetes_manifest.githubactionsintegration.object.spec.claimNamespaceRef, null)
  description = "Reference to the namespace where the GitHubRunnerClaim resources will be created."
}

output "serviceaccount_ref" {
    value = {
    name      = try(kubernetes_manifest.githubactionsintegration.object.spec.serviceAccountRef.name, null)
    namespace = try(kubernetes_manifest.githubactionsintegration.object.spec.serviceAccountRef.namespace, null)
  }
  description = "Reference to a ServiceAccount that has been granted with the limited permissions for managing the claim namespace only."
}
