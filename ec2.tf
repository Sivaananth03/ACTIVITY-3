resource "aws_instance" "monitored_ec2" {

  ami                         = "ami-0c02fb55956c7d316"

  instance_type               = "t2.micro"

  associate_public_ip_address = true

  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]



  user_data = <<-EOF

              #!/bin/bash

              yum update -y

              yum install stress -y

              EOF



  tags = {

    Name = "CPU-Monitor-EC2"

  }

}


