locals {
  integration_name     = "github-team-integration"
  root_namespace       = "root-cysexkwsk57xtlabdkyn3zpybzslt2l7frtwj5arfodtz"
}

module "integration" {
  source     = "puzl-cloud/githubactionsintegration/puzl"
  
  name       = local.integration_name
  namespace  = local.root_namespace
  owner_ids  = [] # Empty list means serve all orgs where app is installed
  
  service_account_permissions = {
    read_job_namespace_secrets     = true
    manage_claim_namespace_secrets = false
  }
  
  resources = {
    persistentStorage = {
      cacheRetentionTime = 30
    }
  }
}