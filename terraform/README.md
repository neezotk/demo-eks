
# Demo EKS + OIDC GitHub + ECR (tout-en-un) — corrigé + .gitignore

## 0) Configurez `terraform.tfvars`
Créez `terraform/terraform.tfvars` :
```hcl
github_owner = "YOUR_ORG"
github_repo  = "YOUR_REPO"
# project_name = "demo-eks"
# region       = "eu-west-3"
```
> La trust policy OIDC est permissive pour tests (`ref:*`). On resserrera ensuite.

## 1) Provisionnez
```bash
cd terraform
terraform init
terraform apply -auto-approve
$(terraform output -raw how_to_kubectl)
kubectl get nodes
```

## 2) Secrets GitHub
- `AWS_ROLE_ARN` = output `github_actions_role_arn`
- `ECR_REPO`     = output `ecr_repo_url`

## 3) CI/CD
Push sur `main` → build/push → déploiement (namespace `demo`).

## Nettoyage
```bash
terraform destroy
```
