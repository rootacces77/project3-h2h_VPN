This project demonstrates how to set up a host-to-host VPN connection between your local machine and an AWS EC2 instance using Libreswan.
The VPN uses IPSec encryption, allowing you to securely browse the web through your EC2 instance. Your traffic is encrypted, and websites will see the EC2 instance’s IP address.
Additionally, this project merges in functionality from my previous project (Project 2), which creates an isolated container environment to host the client configuration file.
The EC2 instance is secured with a firewall that only allows access from your IP address.


Features :

  - Secure host-to-host IPSec VPN with Libreswan
  - Automated provisioning with Ansible + CloudFormation
  - Client configuration file hosted on the EC2 instance
  - Encrypted traffic with IP change when browsing the web
  - Firewall rules restricting access to only your IP


Step 1.
Create python environment and install ansible-navigator and ansible-builder.
Create an execution environment image from ansible-ee folder.
Generate AWS credentials and use them to populate ansible-navigator.yaml.
Install Libreswan on host machine and generate a key ( ipsec newhostkey ) -> copy the public key.
Edit playbooks/vars/main.yaml file and modify 'client_libreswan_pkey' and also edit client public and private ip with your public and private ip.
You can find your private ip using 'ip' command and public ip on websites like whatsmyip.


Step 2.
Open AWS Console generate a RSA key and put private key into projects directory(replace aws-key.pem).
Create ClodFormation stack and submit aws-IaC/main.yaml.This will create environment in which EC2 instance will be running.


Step 3.
cd into project dir and run 'ansible-navigator run plabooks/main.yaml'.This will set up your EC2 instance.
After ansible finishes its job open a browser and type http://<your-instance-public-ip>:8080.This will give you ipsec configuration file.
Copy that file into /etc/ipsec.d/ and run 'systemctl start ipsec.service' and 'ipsec auto --up h2h'.This will create a vpn connection between you and EC2 instace.If you search the web you will be using ip address of an instance.
I've noticed that DNS will stop working and you will have to edit /etc/systemd/resolved.conf and manually edit dns servers.


Step 4. - Clean up
On host run 'ipsec auto --down h2h' and 'systemctl stop ipsec.service' to stop the VPN connection.
To delete all resources on AWS environment just delete the CloudFormation stack you created.


Sshd is not fully working for some reason.Im working on fixing it.

![Alt text](images/stack.png)

![Alt text](images/ansible.png)

![Alt text](images/config.png)

![Alt text](images/vpn.png)

![Alt text](images/ip.png)
