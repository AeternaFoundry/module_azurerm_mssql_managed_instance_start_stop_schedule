resource "azurerm_mssql_managed_instance_start_stop_schedule" "mssql_managed_instance_start_stop_schedules" {
  for_each = var.mssql_managed_instance_start_stop_schedules

  managed_instance_id = each.value.managed_instance_id
  description         = each.value.description
  timezone_id         = each.value.timezone_id

  dynamic "schedule" {
    for_each = each.value.schedule
    content {
      start_day  = schedule.value.start_day
      start_time = schedule.value.start_time
      stop_day   = schedule.value.stop_day
      stop_time  = schedule.value.stop_time
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

