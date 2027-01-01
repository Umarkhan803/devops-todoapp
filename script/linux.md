sudo lsof -i :3000
sudo ss -tulpn | grep :3000
 

<!-- argocd  commaned -->
# port forward to argocd dshboard


kubectl port-forward svc/argocd-server -n argocd 8081:443 --address 0.0.0.0
# get the password
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath="{.data.password}" | base64 -d



  cd ~/devops-todoapp

kubectl kustomize kubernetes/overlays/qa > /tmp/qa.yaml

kubectl kustomize kubernetes/overlays/prod > /tmp/prod.yaml