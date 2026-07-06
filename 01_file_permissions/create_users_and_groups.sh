#!/usr/bin/env bash

# Script to create the users, groups to observe the permission system for
# files and directories


groupadd restricted
groupadd boyz 
groupadd girlz 
groupadd resourceX
groupadd resourceY
groupadd resourceZ

useradd -m -u 1001 -U -G boyz,girlz,resourceX,resourceY,resourceZ -s /usr/bin/bash userA
echo "userA:secret" | chpasswd
useradd -m -u 1002 -U -G boyz,girlz -s /usr/bin/bash userB
echo "userB:secret" | chpasswd
useradd -m -u 1003 -U -G resourceX,resourceY,resourceZ -s /usr/bin/bash userC
echo "userC:secret" | chpasswd

chmod 777 /opt

# boyz and girlz
mkdir -p /opt/{cars,dolls,resources,forbidden}
# boyz own the carz
chgrp boyz /opt/cars
chmod 750  /opt/cars  

# girlz own the dolls
chgrp girlz /opt/dolls
chmod 750   /opt/dolls


chgrp resourceX /opt/resources
chmod 750       /opt/resources

# root owns the forbidden things
chgrp restricted /opt/forbidden
chmod 700        /opt/forbidden
