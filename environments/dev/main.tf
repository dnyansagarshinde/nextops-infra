module "resource_group" {
	source = "../../modules/azurerm_resource_group"

	resource_groups = var.resource_groups
}

module "virtual_network" {
    depends_on = [module.resource_group]
	source = "../../modules/azurerm_virtual_network"

	virtual_networks = var.virtual_networks

}

module "subnet" {
	depends_on = [
		module.resource_group,
		module.virtual_network
	]
	source = "../../modules/azurerm_subnet"

	subnets = var.subnets
}

module "linux_virtual_machine" {
	depends_on = [
		module.resource_group,
		module.virtual_network,
		module.subnet
	]
	source = "../../modules/azurerm_linux_virtual_machine"

	linux_virtual_machines = var.linux_virtual_machines
	admin_password         = var.admin_password
}
