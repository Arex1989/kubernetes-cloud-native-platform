terraform {
  backend "azurerm" {
    container_name   = "project4-tfstate"
    key              = "aks/terraform.tfstate"
    use_azuread_auth = true
  }
}
