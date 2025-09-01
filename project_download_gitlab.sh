#!/bin/bash

chmod 777 -R ./

# Create directories
mkdir amx-gaming
mkdir amx-gaming/admin
mkdir amx-gaming/user



# Clone repositories
cd amx-gaming/admin
git clone git@gitlab.com:grepruby/projects/client/amx-gaming/admin/frontend.git

git clone git@gitlab.com:grepruby/projects/client/amx-gaming/admin/backend.git

cd ../user
git clone git@gitlab.com:grepruby/projects/client/amx-gaming/user/frontend.git

git clone git@gitlab.com:grepruby/projects/client/amx-gaming/user/backend.git

cd ../

git clone git@gitlab.com:grepruby/projects/client/amx-gaming/entrypoint.git

git clone git@gitlab.com:grepruby/projects/client/amx-gaming/crons/crons.git

git clone git@gitlab.com:grepruby/projects/client/amx-gaming/callbacks/callbacks.gi
