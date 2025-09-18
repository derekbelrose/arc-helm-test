GITHUB_CONFIG_URL="https://github.com/derekbelrose-playground"
GITHUB_PAT=""

helm upgrade --install "personal-arc" \
  --namespace "arc-runners" \
  --create-namespace \
  --set githubConfigUrl="${GITHUB_CONFIG_URL}" \
  --set githubConfigSecret.github_token="${GITHUB_PAT}" \
  -f values.yml \
  oci://ghcr.io/actions/actions-runner-controller-charts/gha-runner-scale-set
