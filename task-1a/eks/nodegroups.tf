data "aws_ssm_parameter" "node_ami" {
  name = "/aws/service/eks/optimized-ami/${aws_eks_cluster.cluster.version}/amazon-linux-2023/x86_64/standard/recommended/image_id"
}

module "nodegroup_system" {
  source = "./nodegroup"

  name           = "system"
  capacity_type  = "ON_DEMAND"
  instance_types = var.system_instance_types

  cluster_name                  = aws_eks_cluster.cluster.name
  cluster_endpoint              = aws_eks_cluster.cluster.endpoint
  cluster_certificate_authority = aws_eks_cluster.cluster.certificate_authority[0].data
  service_ipv4_cidr             = var.service_ipv4_cidr

  subnet_ids         = var.private_subnet_ids
  security_group_ids = [aws_security_group.nodes.id]
  ami_id             = data.aws_ssm_parameter.node_ami.value

  min_capacity     = var.system_min_size
  desired_capacity = var.system_desired_size
  max_capacity     = var.system_max_size

  labels = { "workload-type" = "system" }
  tags   = var.tags
}

module "nodegroup_spot" {
  source = "./nodegroup"

  name           = "spot"
  capacity_type  = "SPOT"
  instance_types = var.spot_instance_types

  cluster_name                  = aws_eks_cluster.cluster.name
  cluster_endpoint              = aws_eks_cluster.cluster.endpoint
  cluster_certificate_authority = aws_eks_cluster.cluster.certificate_authority[0].data
  service_ipv4_cidr             = var.service_ipv4_cidr

  subnet_ids         = var.private_subnet_ids
  security_group_ids = [aws_security_group.nodes.id]
  ami_id             = data.aws_ssm_parameter.node_ami.value

  min_capacity     = var.spot_min_size
  desired_capacity = var.spot_desired_size
  max_capacity     = var.spot_max_size

  labels = { "workload-type" = "spot" }
  taints = [{ key = "spot", value = "true", effect = "NoSchedule" }]
  tags   = var.tags
}
