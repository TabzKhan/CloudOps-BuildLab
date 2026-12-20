# Day 10 – Advanced Ansible & Configuration Management

## Overview

Day 10 focused on advanced Ansible concepts used to automate Linux server configuration and application deployment.

The objective was to make playbooks more reusable, flexible, secure, and easier to maintain.

## Topics Practiced

### 1. Ansible Variables and Facts
- Created custom variables for application configuration.
- Used Ansible facts to retrieve server information.
- Displayed hostname, operating system, IP address, CPU cores, and memory.
- Verified the server information through playbook execution.

### 2. Conditionals
- Used Ansible conditional statements to control task execution.
- Checked operating system and CPU requirements.
- Tested memory-related conditions.
- Observed tasks being skipped when conditions were not satisfied.

### 3. Loops
- Used loops to create multiple directories.
- Created the following directory structure:

```text
/opt/cloudops/
├── app/
├── logs/
├── backup/
├── config/
└── scripts/
```

- Used loops to process multiple package names, including curl, wget, and vim.

### 4. Jinja2 Templates
- Created a Jinja2 template for application configuration.
- Used variables to generate a configuration file.
- Generated `/opt/cloudops/config/app.conf`.

The generated configuration included:
- Application name
- Environment
- Application port
- Admin user
- Server hostname

### 5. Ansible Tags
- Practiced assigning tags to Ansible tasks.
- Used tags to run selected tasks instead of executing the entire playbook.
- Tested tag listing and tag-based execution.

### 6. Ansible Vault
- Practiced protecting sensitive variables using Ansible Vault.
- Worked with encrypted database and API credential variables.
- Executed a playbook that loaded encrypted variables successfully.

**Security:** Never commit Vault passwords, decrypted secrets, or plaintext credential files to a public repository.

### 7. Ansible Roles
- Practiced organizing automation using an Ansible role.
- Created application configuration and log files through role tasks.
- Verified the generated files under:

```text
/opt/cloudops/role-demo/
```

## Validation Results

The submitted terminal evidence shows successful playbook execution for the demonstrated labs, including:

- Variables and facts: successful.
- Conditional checks: successful, with an expected skipped task.
- Directory and package loops: successful.
- Jinja2 template generation: successful.
- Tag demonstration: successful.
- Vault variable loading: successful in the demonstrated playbook.
- Role deployment: successful.

## Key Learnings

- Variables make playbooks reusable.
- Facts provide information about managed hosts.
- Conditionals allow decisions during automation.
- Loops reduce repetitive tasks.
- Jinja2 templates generate configuration files dynamically.
- Tags help execute selected tasks.
- Ansible Vault protects sensitive data.
- Roles organize automation into reusable components.

## Project Environment

- Operating System: CentOS Stream 10
- Hostname: linux-server-01
- Automation Tool: Ansible
- Connection: Localhost
- Working Directory: `~/ansible-lab/day10-advanced`

## Day 10 Outcome

Completed practical exercises covering advanced Ansible automation, configuration generation, task control, secret management, and role-based deployment.