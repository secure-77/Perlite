#!/bin/bash

# Update dependencies. Can be called from any folder.

set -euo pipefail
cd "$(dirname "$0")"

# update JS/CSS libraries (npm, see package.json / assets.sh)
bash assets.sh

# update Parsedown dependency (composer)
cd ..
composer update -v --ignore-platform-req=ext-mbstring


# remove old container and images
# docker container rm perlite;
# docker container rm perlite_web;
# docker container rm perlite_web_dev;
# docker image rm sec77/perlite_web:stable;
# docker image rm sec77/perlite;
# docker image rm php;

# # rebuild and start
# cd perlite
# docker build -t sec77/perlite:latest . --network host;
# cd ..;
# docker-compose --file docker-compose.yml up
