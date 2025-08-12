docker build -t kea-admin -f Dockerfile.admin .
docker run -it --rm kea-admin kea-admin db-init pgsql -u youruser -p yourpassword -n postgres -h 192.168.2.89

docker run -it --rm kea-admin bash


curl -sS -X POST -H "Content-Type: application/json" \
  -d '{"command":"list-commands","service":["dhcp4"]}' \
  http://localhost:8000/ | jq .


#running
  docker exec -it kea-ctrl-agent ls -l /var/run/kea


fixing permissions for mount
  docker run --rm -it -v kea-socket:/mnt busybox sh -c \
  "chown -R 0:101 /mnt && chmod 0750 /mnt"


  https://gitlab.isc.org/isc-projects/stork/-/issues/1937