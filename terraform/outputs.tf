output "instance_id" {
  description = "Identificador da instancia EC2"
  value       = aws_instance.web.id
}

output "instance_type" {
  description = "Tipo da instancia"
  value       = aws_instance.web.instance_type
}

output "availability_zone" {
  description = "Zona de disponibilidade"
  value       = aws_instance.web.availability_zone
}

output "public_ip" {
  description = "Endereco IPv4 publico"
  value       = aws_instance.web.public_ip
}

output "private_ip" {
  description = "Endereco IPv4 privado"
  value       = aws_instance.web.private_ip
}

output "website_url" {
  description = "URL HTTP quando o acesso estiver habilitado"
  value       = var.enable_http ? "http://${aws_instance.web.public_ip}/" : null
}

output "security_group_id" {
  description = "Identificador do Security Group"
  value       = aws_security_group.web.id
}

output "root_volume_size" {
  description = "Tamanho do volume raiz EBS em GiB"
  value       = var.volume_size
}
