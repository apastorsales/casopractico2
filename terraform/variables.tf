# ID de la suscripción de Azure que utilizará el provider.
variable "subscription_id" {
  description = "Identificador de la suscripción de Azure utilizado por el provider."
  type        = string
}

# Nombre del grupo de recursos principal para el caso práctico.
variable "resource_group_name" {
  description = "Grupo de recursos que contendrá todo el despliegue del caso práctico."
  type        = string
  default     = "rg-casopractico2"
}

# Región de Azure. West Europe es un valor por defecto razonable para estudiantes ubicados en Europa.
variable "location" {
  description = "Región de Azure donde se crearán los recursos."
  type        = string
  default     = "spaincentral"
}

# Esta etiqueta exacta es la que solicita la guía.
variable "environment" {
  description = "Etiqueta de entorno requerida por la práctica."
  type        = string
  default     = "casopractico2"
}

# Cuenta de administrador creada dentro de la máquina virtual Linux.
variable "admin_username" {
  description = "Nombre de usuario administrador para el acceso SSH a la máquina virtual Linux."
  type        = string
  default     = "azureuser"
}

# Tamaño usado para la máquina virtual Linux que alojará Podman.
variable "vm_size" {
  description = "Tamaño de máquina virtual de Azure utilizado para el host de Podman."
  type        = string
  default     = "Standard_B2s_v2"
}

# Tamaño usado por el único nodo worker en AKS.
variable "aks_node_size" {
  description = "Tamaño de máquina virtual de Azure utilizado por el node pool por defecto de AKS."
  type        = string
  default     = "Standard_B2s_v2"
}

# Versión opcional. Si es null, Azure elegirá una versión compatible por defecto.
variable "aks_kubernetes_version" {
  description = "Versión opcional de Kubernetes para AKS."
  type        = string
  default     = null
}

# Los nombres de ACR deben ser globalmente únicos y solo pueden contener caracteres alfanuméricos.
variable "acr_name" {
  description = "Nombre globalmente único del Azure Container Registry."
  type        = string
}

# Nombre del clúster AKS.
variable "aks_name" {
  description = "Nombre del clúster de Azure Kubernetes Service."
  type        = string
  default     = "aks-casopractico2"
}

# Nombre de la máquina virtual Linux.
variable "vm_name" {
  description = "Nombre de la máquina virtual Linux que ejecutará Podman."
  type        = string
  default     = "vm-casopractico2"
}

# Prefijo DNS público utilizado por AKS.
variable "dns_prefix" {
  description = "Prefijo DNS utilizado por el endpoint público de la API de AKS."
  type        = string
  default     = "casopractico2aks"
}

# El caso práctico solo requiere un único nodo worker.
variable "node_count" {
  description = "Número de nodos worker en el node pool por defecto de AKS."
  type        = number
  default     = 1
}

# Se expone como variable porque algunas suscripciones de estudiante pueden preferir Free.
variable "aks_sku_tier" {
  description = "Nivel SKU de AKS. Usa Standard si tu suscripción lo permite, o Free si es necesario."
  type        = string
  default     = "Standard"
}
