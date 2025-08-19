# DevOps Mini-Projekt — Express Edition

Dieses Projekt bündelt alle Bausteine (Bash, Python, GitHub Actions, Docker, Kubernetes, Terraform, Azure CLI, Jenkins)
in einer minimalen, aber lauffähigen App auf Basis von **Express** (`index.js`).

## Schnellstart
```bash
npm install
npm start
# → http://localhost:3000
```

## Inhalte
- `index.js` / `package.json` — deine Express-App
- `backup.sh` — zippt `./data` mit Zeitstempel nach `./backups`
- `json_sorter.py` — sortiert `data/data.json` (Default: `name`)
- `.github/workflows/test.yml` — CI bei Push auf `main`
- `Dockerfile` — Container für die App
- `kubernetes/deployment.yaml` + `service.yaml` — Deployment + Service (NodePort 30080)
- `terraform/main.tf` — Key Vault + Secret in RG `Kurs-2`
- `Jenkins.md` — Freestyle-Job (Cron alle 5 Min)
- `README.md` — diese Anleitung

## Docker
```bash
docker build -t myapp:1.0 .
docker run --rm -p 3000:3000 myapp:1.0
```

## Kubernetes (ACR-Image)
- Image-Referenz in `kubernetes/deployment.yaml` anpassen (`mytestmarcus.azurecr.io/myapp:1.0`).
- ACR-Pull-Secret erstellen und dann deployen:
```bash
ACR_NAME=mytestmarcus
USR=$(az acr credential show -n $ACR_NAME --query username -o tsv)
PWD=$(az acr credential show -n $ACR_NAME --query "passwords[0].value" -o tsv)
kubectl create secret docker-registry acr-auth   --docker-server="$ACR_NAME.azurecr.io"   --docker-username="$USR"   --docker-password="$PWD"

kubectl apply -f kubernetes/deployment.yaml
kubectl apply -f kubernetes/service.yaml
```

## Terraform
```bash
cd terraform
terraform init
terraform apply -auto-approve
```

## Azure CLI
```bash
RG="Kurs-2"; LOC="westeurope"; KZ="marcus"; KV="kv-${KZ}-devops"
az keyvault create -g "$RG" -n "$KV" -l "$LOC" --sku standard
az keyvault secret set --vault-name "$KV" --name "myPassword" --value "Geheim123"
```

Viel Erfolg! 🚀
