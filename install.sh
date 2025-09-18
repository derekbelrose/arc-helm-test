#!/usr/bin/env bash

NAMESPACE="arc-system"
helm upgrade --install arc \
  --namespace $NAMESPACE \
  --create-namespace \
  oci://ghcr.io/actions/actions-runner-controller-charts/gha-runner-scale-set-controller \
  -f values.yml
