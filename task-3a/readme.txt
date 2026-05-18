We will maintain a separate GitOps repository that is continuously monitored by Argo CD. This repository will contain environment-specific folders such as:

gitops-repo/
    Service-1
        - ci/
        - staging/
        - production/
    Service-2
        - ci/
        - staging/
        - production/
    Service-n.....

The CI/CD pipeline will update the environment-specific deployment manifests (for example image tag, Helm values, or Kubernetes manifests) based on the target environment.

Argo CD continuously watches these folders for changes. Whenever the pipeline updates the manifests:
    - ArgoCD detects the Git change
    - compares desired state vs actual cluster state
    - automatically reconciles the changes to the target Kubernetes cluster