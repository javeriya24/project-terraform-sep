resource "aws_organizations_account" "account" {
  name  = var.name
  email = var.email == null ? "${var.name}@oryxlabs.com" : var.email
  close_on_deletion = true
  parent_id = var.parent_ou_id
}
