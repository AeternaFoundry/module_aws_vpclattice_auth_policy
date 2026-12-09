resource "aws_vpclattice_auth_policy" "vpclattice_auth_policies" {
  for_each = var.vpclattice_auth_policies

  policy              = each.value.policy
  resource_identifier = each.value.resource_identifier
  region              = each.value.region
  state               = each.value.state

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

