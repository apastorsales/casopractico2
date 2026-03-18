output "vm_public_ip" {
  description = "IP pública asignada a la máquina virtual Linux."
  value       = azurerm_public_ip.vm.ip_address
}

output "acr_login_server" {
  description = "URL del servidor de inicio de sesión del Azure Container Registry."
  value       = azurerm_container_registry.main.login_server
}

output "acr_admin_username" {
  description = "Nombre de usuario administrador del Azure Container Registry."
  value       = azurerm_container_registry.main.admin_username
  sensitive   = true
}

output "acr_admin_password" {
  description = "Contraseña administradora del Azure Container Registry."
  value       = azurerm_container_registry.main.admin_password
  sensitive   = true
}

output "aks_name" {
  description = "Nombre del clúster de Azure Kubernetes Service."
  value       = azurerm_kubernetes_cluster.main.name
}

output "ssh_private_key_pem" {
  description = "Clave privada SSH generada por Terraform para la máquina virtual Linux."
  value       = tls_private_key.vm_ssh.private_key_pem
  sensitive   = true
}

output "kubeconfig_raw" {
  description = "Contenido raw del kubeconfig del clúster AKS."
  value       = azurerm_kubernetes_cluster.main.kube_config_raw
  sensitive   = true
}