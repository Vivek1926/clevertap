1. Developer creates an MR, which triggers a GitHub Actions pipeline.
2. The pipeline uses Terraform to provision temporary infrastructure such as databases, queues, caches, or Kubernetes namespaces.
3. Application code is packaged into a Docker image and pushed to Amazon Web Services ECR using the MR number and commit SHA as the image tag.
4. The pipeline updates deployment manifests in a separate GitOps repository configured in Argo CD. ArgoCD detects the Git change, compares the desired and actual cluster state, and automatically deploys the changes to Kubernetes.
5. Temporary environments are named using the MR number and Git SHA to ensure isolation, uniqueness, and traceability.
6. A cleanup stage automatically destroys the temporary infrastructure after a defined TTL or when the MR is closed, helping control cloud costs and prevent orphaned resources.


