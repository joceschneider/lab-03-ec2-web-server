variable "region" {
  description = "Regiao AWS do laboratorio"
  type        = string
  default     = "us-west-2"
}

variable "ami_id" {
  description = "AMI Amazon Linux 2023 x86_64"
  type        = string
}

variable "subnet_id" {
  description = "Subnet publica existente na VPC do laboratorio"
  type        = string
}

variable "instance_name" {
  description = "Nome da instancia EC2"
  type        = string
  default     = "Web Server"
}

variable "instance_type" {
  description = "Tipo da instancia EC2"
  type        = string
  default     = "t3.micro"

  validation {
    condition = contains(
      ["t3.micro", "t3.small"],
      var.instance_type
    )
    error_message = "Utilize t3.micro ou t3.small."
  }
}

variable "volume_size" {
  description = "Tamanho do volume EBS em GiB"
  type        = number
  default     = 8

  validation {
    condition     = contains([8, 10], var.volume_size)
    error_message = "Utilize 8 ou 10 GiB."
  }
}

variable "enable_http" {
  description = "Permitir acesso HTTP ao servidor web"
  type        = bool
  default     = false
}

variable "http_cidr" {
  description = "Origem permitida para HTTP"
  type        = string
  default     = "0.0.0.0/0"

  validation {
    condition     = can(cidrnetmask(var.http_cidr))
    error_message = "Informe um CIDR IPv4 valido."
  }
}

variable "termination_protection" {
  description = "Protecao contra encerramento da EC2"
  type        = bool
  default     = true
}
