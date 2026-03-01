#!/bin/bash

yum update -y
yum install -y httpd

systemctl start httpd
systemctl enable httpd

echo "AWS Auto Scaling Instance Running" > /var/www/html/index.html
