#!/bin/bash
# PKI/config are produced by the vpn-server-via-vpn-client-init bootstrap service into
# the conf/ volume before this container starts; here we only load them and run OpenVPN.
set -eu

cd conf
cp ./easy-rsa/pki /etc/openvpn/pki -r
cp ./server.conf /etc/openvpn/server.conf
cd ..

exec openvpn --config "/etc/openvpn/server.conf" --script-security 2 --up "./up.sh" --down "./down.sh"
