#!/bin/bash

set -e

yum update -y

#install and start Docker
amazon-linux-extras install docker -y || yum install docker -y
systemctl enable docker
systemctl start docker
usermod -aG docker ec2-user

#simple static site content
mkdir -p /opt/site
cat > /opt/site/index.html <<'HTML'
<!doctype html>
<html lang="eng">
 <head><meta charset="utf-8"><title>hello from nginx on aws </title></head>

 <body style="font-family: sans-serif;margin: 40px;">
   <h1>It works...!</h1>
   <p>This page is served by Nginx running in Docker on EC2 instance.</p>
 </body>
</html>
HTML

#Run nginx in docker mounting the site content read only

docker run -d --name web \
	-p 80:80 \
	-v /opt/site:/usr/share/nginx/html:ro \
	nginx:alpine


