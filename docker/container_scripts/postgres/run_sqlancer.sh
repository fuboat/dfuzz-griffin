#!/bin/bash

chown postgres    /root/
rm -rf /root/out
sudo -E -u postgres mkdir /dev/shm/out
sudo -E -u postgres ln -s /dev/shm/out /root/out
