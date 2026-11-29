output "vm_name_uppercase" {
  description = "Virtual machine name in uppercase"

  value = upper(azurerm_virtual_machine.main[0].name)
}

output "joined_tag_values" {
  description = "All tag values joined into a single string"

  value = join(", ", values(azurerm_virtual_machine.main[0].tags))
}

output "virtual_machine_ids" {
  description = "IDs of all virtual machines"

  value = [
    for vm in azurerm_virtual_machine.main : vm.id
  ]
}