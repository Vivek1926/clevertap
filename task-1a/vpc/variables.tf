variable "name" {
  description = "VPC Name"
  type        = string
}

variable "cidr_block" {
  description = "CIDR for VPC"
  type        = string
}

variable "tags" {
  description = "Tags to be applied to the resources"
  type        = map(string)
  default     = {}
}

variable "enable_firewall" {
  type    = bool
  default = true
}

variable "firewall_subnet_ids" {
  type    = list(string)
  default = []
}

variable "vpc_flow_logs_retention_days" {
  description = "Number of days to retain VPC flow logs in S3 before automatic deletion"
  type        = number
  default     = 90
}