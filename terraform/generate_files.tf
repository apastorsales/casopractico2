# Template-driven inventory generation for Ansible.
resource "local_file" "ansible_hosts" {
  filename = "${path.module}/../ansible/generated/hosts.ini"
  content = templatefile("${path.module}/templates/hosts.tmpl", {
    vm_ip            = azurerm_public_ip.vm.ip_address
    admin_username   = var.admin_username
    private_key_path = abspath("${path.module}/../ansible/generated/private_key.pem")
    acr_name         = azurerm_container_registry.main.name
  })
}

# Variables consumed by the Ansible playbook and roles.
resource "local_sensitive_file" "ansible_vars" {
  filename        = "${path.module}/../ansible/generated/terraform-vars.yml"
  file_permission = "0600"
  content = templatefile("${path.module}/templates/terraform-vars.tmpl", {
    acr_name         = azurerm_container_registry.main.name
    acr_login_server = azurerm_container_registry.main.login_server
    acr_username     = azurerm_container_registry.main.admin_username
    acr_password     = azurerm_container_registry.main.admin_password
    vm_public_ip     = azurerm_public_ip.vm.ip_address
    kubeconfig_path  = abspath("${path.module}/../ansible/generated/kubeconfig")
    image_tag        = "casopractico2"
  })
}

# The generated private key is stored locally so Ansible can connect to the VM.
resource "local_sensitive_file" "ssh_private_key" {
  filename        = "${path.module}/../ansible/generated/private_key.pem"
  file_permission = "0600"
  content         = tls_private_key.vm_ssh.private_key_pem
}

# The kubeconfig is stored locally for kubernetes.core.k8s.
resource "local_sensitive_file" "kubeconfig" {
  filename        = "${path.module}/../ansible/generated/kubeconfig"
  file_permission = "0600"
  content         = azurerm_kubernetes_cluster.main.kube_config_raw
}
