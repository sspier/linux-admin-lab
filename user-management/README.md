# User Management Module

This module captures automating user onboarding with secure defaults.  
It covers creating users, managing groups, configuring SSH keys, and granting sudo privileges.

## Objectives

- Create and manage users and groups.
- Configure SSH key authentication.
- Grant sudo privileges securely.
- Automate onboarding with a shell script.
- Document required system packages for reproducibility.

## Required Packages

```bash
apt update
apt install -y sudo openssh-client openssh-server vim
```

- sudo: privilege escalation for non-root users
- openssh-client: ssh-keygen and ssh utilities
- openssh-server: testing SSH login into the container
- vim: text editor

## Generate an SSH key pair

```bash
ssh-keygen -t rsa -b 4096 -f /tmp/testkey -N ""
```

## Run script

```bash
./onboard_user.sh devuser developers "$(cat /tmp/testkey.pub)" true
```

## Switch to the new user

```bash
su - devuser
```

## Test sudo access

```bash
sudo whoami
```
