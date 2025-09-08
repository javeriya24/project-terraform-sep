variable "ebs_volume_sz" {
}

variable "ebs_volume_type" {
  default = "gp3"
}

variable "root_volume_sz" {
  default = 40
}

variable "name" {
}

variable "ami_id" {
}

variable "instance_type" {
}

variable "instance_count" {
  default = "1"
}

variable "region" {
  default = "us-east1"
}

variable "max_az" {
  default = 3
}

variable "key_pair_name" {
  default = null
}

variable "security_group" {
}

variable "user_data" {
}

variable "public_ip" {
  default = false
}

variable "tags" {
  description = "A mapping of tags to assign to the resource"
  type        = map(string)
  default     = {}
}

variable "dns_zone" {
}

variable "dns_name" {
}

variable "subnets_azs" {
}

variable "additional_iam_policy_arn" {
  default = ""
}

variable "additional_iam_policy" {
  default = false
}

variable "iam_instance_profile" {
  default = null
}
