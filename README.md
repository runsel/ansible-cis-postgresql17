# Ansible CIS PostgreSQL 17
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Ansible Role](https://img.shields.io/badge/Ansible%20Role-cis__postgresql__17-blue)](https://galaxy.ansible.com/runsel/cis_postgresql_17)
![Support](https://img.shields.io/badge/Support%20OS-Ubuntu-orange)

An Ansible role to automate CIS (Center for Internet Security) benchmark hardening for PostgreSQL 17.

## Overview
This role implements security controls from the [CIS PostgreSQL 17 Benchmark v1.0.0](https://www.cisecurity.org/benchmark/postgresql/), helping system administrators, DevOps engineers, and security teams harden PostgreSQL 17 installations according to industry best practices.

## Requirements
- **Ansible**: 2.10.0+
- **Target OS**: Ubuntu >= 22.04
- **PostgreSQL**: 17.x installed on target hosts
- **Privileges**: sudo/root access on managed nodes

## Installation

### From Ansible Galaxy

```bash
ansible-galaxy role install runsel.cis_postgresql_17
```

### From Git

```bash
git clone https://github.com/runsel/ansible-cis-postgresql-17.git
```

## Role Variables

### Section Toggles

Enable or disable entire CIS sections (all enabled by default):

```yaml
cis_postgresql_17_section_1: true  # Installation and Patches
cis_postgresql_17_section_2: true  # Directory and File Permissions
cis_postgresql_17_section_3: true  # Logging and Auditing
cis_postgresql_17_section_4: true  # Authentication and Access Controls
cis_postgresql_17_section_5: true  # Connection and Login
cis_postgresql_17_section_6: true  # PostgreSQL Settings
cis_postgresql_17_section_7: true  # Replication
cis_postgresql_17_section_8: true  # Special Configuration Considerations
```

### Individual Rule Toggles

Disable specific rules by setting them to `false`:

```yaml
# Example: Disable specific rules
cis_postgresql_17_rule_1_1: false  # Disable rule 1.1
cis_postgresql_17_rule_3_1_2: false  # Disable rule 3.1.2
```

See [defaults/main.yml](defaults/main.yml) for all available rule variables.

## Usage

### Basic Playbook

```yaml
---
- hosts: db_servers
  become: true
  roles:
    - role: runsel.cis_postgresql_17
```

### Custom Configuration

```yaml
---
- hosts: db_servers
  become: true
  roles:
    - role: runsel.cis_postgresql_17
      vars:
        # Disable Section 7 (Replication) if not using replication
        cis_postgresql_17_section_7: false

        # Custom network settings
        pg_listen_addresses: "10.17.8.2"
        pg_allowed_hosts:
          - "10.0.0.0/8"

        # Custom SSL paths
        pg_ssl_cert_file: "/etc/ssl/certs/postgres.crt"
        pg_ssl_key_file: "/etc/ssl/private/postgres.key"
```

### Run Specific Sections Only

```yaml
---
- hosts: db_servers
  become: true
  roles:
    - role: runsel.cis_postgresql_17
      vars:
        # Only run logging and authentication hardening
        cis_postgresql_17_section_1: false
        cis_postgresql_17_section_2: false
        cis_postgresql_17_section_3: true
        cis_postgresql_17_section_4: true
        cis_postgresql_17_section_5: false
        cis_postgresql_17_section_6: false
        cis_postgresql_17_section_7: false
        cis_postgresql_17_section_8: false
```

## Testing
A Vagrantfile is included for local testing:

```bash
vagrant up
ansible-playbook -i inventory site.yml
```

## License
MIT - See [LICENSE](LICENSE) for details.

## Author
**Hendrik Agung:** me@runsel.id

## Contributing
Contributions and feedback are welcome! Please open an issue or submit a pull request.