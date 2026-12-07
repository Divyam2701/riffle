-- Database roles per service, granted after the migrations. Users must match the service
-- accounts with database = true in infra/terraform/envs/platform/09-identity.tf.

GRANT riffle_app TO "riffle-staging-scorer@mlops-511200.iam";
GRANT riffle_app TO "riffle-staging-app-github@mlops-511200.iam";
GRANT riffle_app TO "riffle-staging-app-dashboard@mlops-511200.iam";
GRANT riffle_app TO "riffle-staging-outcome-labeler@mlops-511200.iam";
GRANT riffle_app TO "riffle-staging-tenant-workflow@mlops-511200.iam";
GRANT riffle_app TO "riffle-staging-scorelog-writer@mlops-511200.iam";
GRANT riffle_app TO "riffle-staging-pr-miner@mlops-511200.iam";  -- enrichment opt-in and tenant_secrets
GRANT riffle_app TO "riffle-staging-retrain@mlops-511200.iam";
GRANT riffle_app TO "riffle-staging-trainer@mlops-511200.iam";
GRANT riffle_lifecycle TO "riffle-staging-retrain@mlops-511200.iam";
GRANT riffle_lifecycle TO "riffle-staging-trainer@mlops-511200.iam";
GRANT riffle_lifecycle TO "riffle-staging-tenant-workflow@mlops-511200.iam";
GRANT riffle_retrain_worker TO "riffle-staging-trainer@mlops-511200.iam";
-- These users may not exist yet.
DO $$
BEGIN
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'riffle-staging-explainer@mlops-511200.iam') THEN
    GRANT riffle_app TO "riffle-staging-explainer@mlops-511200.iam";
  END IF;
  -- The purge's user (a newer service account) has riffle_tenant_purge only: no riffle_app, so no tenant's data
  -- beyond what that role's policies allow.
  IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'riffle-staging-tenant-purge@mlops-511200.iam') THEN
    GRANT riffle_tenant_purge TO "riffle-staging-tenant-purge@mlops-511200.iam";
  END IF;
END
$$;

\connect mlflow
GRANT ALL ON DATABASE mlflow TO "riffle-staging-mlflow@mlops-511200.iam";
GRANT ALL ON SCHEMA public TO "riffle-staging-mlflow@mlops-511200.iam";
