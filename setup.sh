
#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")
for username in ${usernames[@]}
do
    sudo rm -rf "/home/$username"
    sudo userdel "$username"
    sudo useradd -m "$username"
done 
 # Script creates users for everyone
echo "Successfully created users"

   
sudo rm -rf /home/atanaka
sudo userdel atanaka
sudo useradd -m atanaka 
sudo rm -rf /home/alee
sudo userdel alee
sudo useradd -m alee
sudo rm -rf /home/rpatel
sudo userdel rpatel
sudo useradd -m rpatel 
   # Creats directories for all users 
    sudo mkdir /home/atanaka/homework
    sudo mkdir /home/atanaka/projects
    sudo mkdir /home/alee/homework
    sudo mkdir /home/alee/projects
    sudo mkdir /home/rpatel/homework
    sudo mkdir /home/rpatel/projects
   # Creates directories and all pathways for projects and homework
touch /home/atanaka/homework/homework1
# Creation of hard links
ln /home/atanaka/homework/homework1 /home/alee/homework/homework1
# Creates symbolic links
ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1
echo "MY Answers" > /home/atanaka/homework/homework1
cat /home/atanaka/homework/homework1 
cat /home/alee/homework/homework1   
cat /home/rpatel/homework/homework1 

# Prints everything into Terminal