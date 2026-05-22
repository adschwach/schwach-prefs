#!/bin/bash

# Display all ports in use
    # -n - Do not convert port numbers to port names.
    # -p - Do not resolve hostnames, show numerical addresses.
    # -iTCP -sTCP:LISTEN - Show only network files with TCP state LISTEN.
sudo lsof -nP -iTCP -sTCP:LISTEN
