# ============================================
# Data Source para Oracle Linux Image (Free Tier compatible)
# ============================================
data "oci_core_images" "oracle_linux" {
  compartment_id           = var.compartment_ocid
  operating_system         = "Oracle Linux"
  operating_system_version = "8"
  shape                    = var.instance_shape
  sort_by                  = "TIMECREATED"
  sort_order               = "DESC"
}

# ============================================
# VM 1 en VCN 1
# ============================================
resource "oci_core_instance" "vm_1" {
  compartment_id      = var.compartment_ocid
  availability_domain = var.availability_domain != "" ? var.availability_domain : data.oci_identity_availability_domains.ads.availability_domains[0].name
  display_name        = "vm-1-vcn-1"
  shape               = var.instance_shape

  source_details {
    source_type = "image"
    source_id   = data.oci_core_images.oracle_linux.images[0].id
  }

  create_vnic_details {
    subnet_id        = oci_core_subnet.subnet_1.id
    display_name     = "vnic-vm-1"
    assign_public_ip = true
    hostname_label   = "vm1"
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
    user_data = base64encode(<<-EOF
      #!/bin/bash
      echo "VM 1 en VCN 1 configurada correctamente" > /tmp/setup.log
      # Habilitar ping
      firewall-cmd --permanent --add-protocol=icmp
      firewall-cmd --reload
    EOF
    )
  }

  preserve_boot_volume = false
}

# ============================================
# VM 2 en VCN 2
# ============================================
resource "oci_core_instance" "vm_2" {
  compartment_id      = var.compartment_ocid
  availability_domain = var.availability_domain != "" ? var.availability_domain : data.oci_identity_availability_domains.ads.availability_domains[0].name
  display_name        = "vm-2-vcn-2"
  shape               = var.instance_shape

  source_details {
    source_type = "image"
    source_id   = data.oci_core_images.oracle_linux.images[0].id
  }

  create_vnic_details {
    subnet_id        = oci_core_subnet.subnet_2.id
    display_name     = "vnic-vm-2"
    assign_public_ip = true
    hostname_label   = "vm2"
  }

  metadata = {
    ssh_authorized_keys = var.ssh_public_key
    user_data = base64encode(<<-EOF
      #!/bin/bash
      echo "VM 2 en VCN 2 configurada correctamente" > /tmp/setup.log
      # Habilitar ping
      firewall-cmd --permanent --add-protocol=icmp
      firewall-cmd --reload
    EOF
    )
  }

  preserve_boot_volume = false
}
