# ============================================
# OCI Provider Variables
# ============================================
variable "oci_profile" {
  description = "Nombre del perfil en ~/.oci/config"
  type        = string
  default     = "DEFAULT"
}

variable "region" {
  description = "Región de OCI"
  type        = string
  default     = "eu-madrid-1"
}

variable "compartment_ocid" {
  description = "OCID del compartment donde crear los recursos"
  type        = string
}

# ============================================
# Network Variables
# ============================================
variable "vcn_1_cidr" {
  description = "CIDR block para VCN 1"
  type        = string
  default     = "10.0.0.0/16"
}

variable "vcn_2_cidr" {
  description = "CIDR block para VCN 2"
  type        = string
  default     = "10.1.0.0/16"
}

variable "subnet_1_cidr" {
  description = "CIDR block para subnet en VCN 1"
  type        = string
  default     = "10.0.1.0/24"
}

variable "subnet_2_cidr" {
  description = "CIDR block para subnet en VCN 2"
  type        = string
  default     = "10.1.1.0/24"
}

# ============================================
# Compute Variables
# ============================================
variable "ssh_public_key" {
  description = "Clave SSH pública para acceder a las instancias"
  type        = string
}

variable "instance_shape" {
  description = "Shape de la instancia (Free Tier: VM.Standard.E2.1.Micro o VM.Standard.A1.Flex)"
  type        = string
  default     = "VM.Standard.E2.1.Micro"
}

variable "availability_domain" {
  description = "Availability Domain (dejar vacío para usar el primero disponible)"
  type        = string
  default     = ""
}
