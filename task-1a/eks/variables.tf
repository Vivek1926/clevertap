variable "name" {
  type = string
}

variable "version" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "service_ipv4_cidr" {
  type    = string
  default = "172.20.0.0/16"
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "admin_role_arn" {
  type    = string
  default = ""
}

variable "vpc_cni_version" {
  type    = string
  default = "v1.19.5-eksbuild.3"
}

variable "coredns_version" {
  type    = string
  default = "v1.12.1-eksbuild.2"
}

variable "kube_proxy_version" {
  type    = string
  default = "v1.33.3-eksbuild.6"
}

variable "system_instance_types" {
  type    = list(string)
  default = ["m6i.large", "m5.large"]
}

variable "system_min_size" {
  type    = number
  default = 2
}

variable "system_desired_size" {
  type    = number
  default = 2
}

variable "system_max_size" {
  type    = number
  default = 4
}

variable "spot_instance_types" {
  type    = list(string)
  default = ["m6i.large", "m5.large", "m5a.large", "m6a.large"]
}

variable "spot_min_size" {
  type    = number
  default = 0
}

variable "spot_desired_size" {
  type    = number
  default = 2
}

variable "spot_max_size" {
  type    = number
  default = 10
}
