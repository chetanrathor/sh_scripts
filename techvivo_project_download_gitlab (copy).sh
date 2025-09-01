#!/bin/bash

chmod 777 -R ./

# Create directories
cd 
mkdir /home/gs/Desktop/TechVivo
mkdir /home/gs/Desktop/TechVivo/admin
mkdir /home/gs/Desktop/TechVivo/user



# Clone repositories
cd /home/gs/Desktop/TechVivo/admin
git clone git@gitlab.com:grepruby/projects/client/techvivo/sportsbook/admin/backend.git
git checkout dev

git clone git@gitlab.com:grepruby/projects/client/techvivo/sportsbook/admin/frontend.git
git checkout dev

cd /home/gs/Desktop/TechVivo/user
git clone git@gitlab.com:grepruby/projects/client/techvivo/sportsbook/user/backend.git
git checkout dev

git clone git@gitlab.com:grepruby/projects/client/techvivo/sportsbook/user/frontend.git
git checkout dev

cd /home/gs/Desktop/TechVivo

git clone git@gitlab.com:grepruby/projects/client/techvivo/sportsbook/entrypoint.git
git checkout dev

git clone git@gitlab.com:grepruby/projects/client/techvivo/sportsbook/callbacks.git
git checkout dev

git clone git@gitlab.com:grepruby/projects/client/techvivo/sportsbook/queue-worker.git
git checkout dev


