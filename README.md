# OCI Free Tier - 2 VMs con VCN Peering

Este proyecto de Terraform crea:
- 2 VCNs (Virtual Cloud Networks) con CIDRs diferentes
- 1 Local Peering Gateway (LPG) entre ambas VCNs
- 2 VMs Free Tier (VM.Standard.E2.1.Micro), una en cada VCN
- Security Lists configuradas para permitir comunicación entre VCNs

## Arquitectura

```
┌─────────────────────────────────────────────────────────────────┐
│                         OCI Tenancy                              │
│  ┌─────────────────────────┐     ┌─────────────────────────┐    │
│  │      VCN 1              │     │      VCN 2              │    │
│  │   10.0.0.0/16           │     │   10.1.0.0/16           │    │
│  │  ┌─────────────────┐    │     │  ┌─────────────────┐    │    │
│  │  │  Subnet 1       │    │     │  │  Subnet 2       │    │    │
│  │  │  10.0.1.0/24    │    │     │  │  10.1.1.0/24    │    │    │
│  │  │  ┌───────────┐  │    │     │  │  ┌───────────┐  │    │    │
│  │  │  │   VM 1    │  │    │     │  │  │   VM 2    │  │    │    │
│  │  │  └───────────┘  │    │     │  │  └───────────┘  │    │    │
│  │  └─────────────────┘    │     │  └─────────────────┘    │    │
│  │          │              │     │          │              │    │
│  │       [LPG 1]◄─────────────────────►[LPG 2]             │    │
│  │          │              │     │          │              │    │
│  │       [IGW 1]           │     │       [IGW 2]           │    │
│  └──────────┼──────────────┘     └──────────┼──────────────┘    │
│             │                               │                    │
└─────────────┼───────────────────────────────┼────────────────────┘
              │                               │
           Internet                        Internet
```

## Requisitos

- Terraform >= 1.0.0
- Cuenta de OCI con Free Tier activo
- API Key configurada en OCI

## Configuración

1. Copia el archivo de variables de ejemplo:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edita `terraform.tfvars` con tus valores:
   - `tenancy_ocid`: OCID de tu tenancy
   - `user_ocid`: OCID de tu usuario
   - `fingerprint`: Fingerprint de tu API key
   - `private_key_path`: Ruta a tu clave privada
   - `compartment_ocid`: OCID del compartment
   - `ssh_public_key`: Tu clave SSH pública

## Despliegue

```bash
# Inicializar Terraform
terraform init

# Ver el plan de ejecución
terraform plan

# Aplicar los cambios
terraform apply
```

## Probar el Peering

Una vez desplegado, conecta a VM1 y haz ping a la IP privada de VM2:

```bash
# Conectar a VM1
ssh opc@<vm1_public_ip>

# Desde VM1, hacer ping a VM2 por IP privada
ping <vm2_private_ip>
```

## Free Tier Shapes Disponibles

| Shape | OCPU | RAM | Notas |
|-------|------|-----|-------|
| VM.Standard.E2.1.Micro | 1 | 1 GB | AMD, 2 instancias gratis |
| VM.Standard.A1.Flex | 1-4 | 6-24 GB | ARM, recursos compartidos |

## Limpiar Recursos

```bash
terraform destroy
```

## Notas

- Las VMs usan Oracle Linux 8
- SSH habilitado en puerto 22
- ICMP habilitado para ping entre VCNs
- Las IPs públicas permiten acceso desde Internet
