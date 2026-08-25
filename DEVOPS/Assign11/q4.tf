resource "aws_instance" "provisioner_web" {
  ami           = "ami-0eb87ec7ecb669408"
  instance_type = "t3.micro"
  key_name = "webserverkp"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.provisioner_sg.id]
  associate_public_ip_address = true

  tags = {
    Name = "Terraform-Provisioner-Web"
  }

  provisioner "file" {
    source      = "provisioners.sh"
    destination = "/tmp/provisioners.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/provisioners.sh",
      "sudo /tmp/provisioners.sh"
    ]
  }

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("/home/rahul/webserverkp.pem")
    host        = self.public_ip
  }
}
