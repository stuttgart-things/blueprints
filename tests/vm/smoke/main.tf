# Creates nothing real. The machine is the container that Ansible runs in, see
# play.yaml.
terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

variable "name" {
  type = string
}

variable "token" {
  type    = string
  default = ""
}

resource "null_resource" "vm" {
  triggers = {
    name = var.name
  }
}

output "ip" {
  value = ["127.0.0.1"]
}

output "message" {
  value = "${var.name}:${nonsensitive(sha256(var.token))}"
}
