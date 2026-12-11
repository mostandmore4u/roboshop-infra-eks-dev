#!/bin/bash
sudo dnf update -y
sudo yum install docker -y
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker ec2-user
sudo docker pull sonarqube
sudo docker run -itd --name sonarqube_ct -p 9000:9000  sonarqube