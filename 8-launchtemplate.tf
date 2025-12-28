resource "aws_launch_template" "app1_LT" {
  name_prefix   = "app1_LT"
  image_id      = "ami-00e428798e77d38d9" # us-east-2
  instance_type = "t3.micro"

  
  vpc_security_group_ids = [aws_security_group.kyle-sg.id]

  user_data = base64encode(<<-EOF
#!/bin/bash
# Use this for your user data (script from top to bottom)
# install httpd (Linux 2 version)
yum update -y
yum install -y httpd
systemctl start httpd
systemctl enable httpd

# Get the IMDSv2 token
TOKEN=$(curl -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 21600")

# Background the curl requests
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/local-ipv4 &> /tmp/local_ipv4 &
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/placement/availability-zone &> /tmp/az &
curl -H "X-aws-ec2-metadata-token: $TOKEN" -s http://169.254.169.254/latest/meta-data/network/interfaces/macs/ &> /tmp/macid &
wait

macid=$(cat /tmp/macid)
local_ipv4=$(cat /tmp/local_ipv4)
az=$(cat /tmp/az)

echo "
<!doctype html>
<html lang=\"en\" class=\"h-100\">
<head>
<title>ASG-LB</title>
</head>
<body>
<h1>AWS SAA: Krypto K</h1>
<h1>CHEDDAH</h1>

<br>
# insert an image or GIF
<img src="https://i.pinimg.com/564x/a7/2b/74/a72b7470899ad80f5fd545886b4fe0f4.jpg?raw=true">
<br>

<p><b>Instance Name:</b> $(hostname -f) </p>
</div>
</body>
</html>
" > /var/www/html/index.html

# Clean up the temp files
<div>
rm -f /tmp/local_ipv4 /tmp/az /tmp/macid
 EOF
  )

   tag_specifications {
    resource_type = "instance"
    tags = {
      Name    = "LB_Main"
      Service = "application1"
    Owner   = "Chewbacca"
    Planet   = "Mustafar"
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}