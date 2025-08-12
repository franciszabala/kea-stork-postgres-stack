docker build -t stork-server -f Dockerfile.stork-server .
docker run -it --rm stork-server stork-tool 

stork-tool db-create   --db-host 192.168.2.89   --db-port 5432   --db-user youruser   --db-password yourpassword  --db-name stork --db-name storkdb --db-maintenance-user youruser

stork-tool db-init --db-host 192.168.2.89   --db-port 5432   --db-user youruser   --db-password yourpassword  --db-name storkdb