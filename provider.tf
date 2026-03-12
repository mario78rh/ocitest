terraform {
  required_version = ">= 1.0.0"

  required_providers {
    oci = {
      source  = "oracle/oci"
      version = ">= 5.0.0"
    }
  }
}

# El provider OCI lee automáticamente las credenciales de:
# 1. ~/.oci/config (archivo estándar de OCI CLI)
# 2. Variables de entorno (TF_VAR_* o OCI_*)
# 3. Instance Principal (si está en una VM de OCI)
provider "oci" {
  region           = var.region
  config_file_profile = var.oci_profile
}
