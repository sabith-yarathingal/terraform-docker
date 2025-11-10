
output "site_url" {
  description    = "open this in your browser"
  value          = "http://${aws_instance.web.public_ip}"
}

output  "ssh_command" {
  description    = "copy-paste to ssh"
  value          = "ssh -i ~/.ssh/${var.key_name}ec2-user@${aws_instance.web.public_ip}"
}




