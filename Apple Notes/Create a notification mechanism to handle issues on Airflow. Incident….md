- Implement “Update IP subnets for BNG” function as DAG in Airflow
- Unit tests run in Gitlab pipeline
- Subnet allocation independent of Nautobot (low prio)
	- Kalle, Diderik
- View CPE subnets and allocated fixed IP in OTIS and/or CRS
- Make required HW/Software platforms for lease registration available (test + prod):
	- ClickHouse DB installation
	- VM for store CGNAT records API (separate VM for performance and future scale out)
	- VM for store lease records API, store provisioning information API and query lease/CGNAT registration API
	- Request required network connectivity and firewall ACLs
- Lease registration: Store Lease Records
- Lease registration: Store provisioning information
- CGNAT registration: Store CGNAT records
- Query Lease/CGNAT registration via API
- OTIS and CRS query new DHCP Manager API for customer IP and CGNAT information via IMTA service
- Load connections from file and provision in bulk
- Generate CIOT report



FluentD