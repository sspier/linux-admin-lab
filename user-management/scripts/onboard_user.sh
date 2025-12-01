#!/bin/bash
# onboard_user.sh - automate user onboarding with SSH and sudo

USERNAME=$1
GROUP=$2
SSH_PUBLIC_KEY=$3
GRANT_SUDO=$4

if [ -z "$USERNAME" ] || [ -z "$GROUP" ] || [ -z "$SSH_PUBLIC_KEY" ]; then
	echo "Usage: $0 <username> <group> <ssh-public-key> [grant-sudo:true|false]"
	exit 1
fi

# Create group if it doesn't exist
if ! getent group "$GROUP" >/dev/null; then
	groupadd "$GROUP"
fi

# Create user with home directory
useradd -m -s /bin/bash -g "$GROUP" "$USERNAME"

# Setup SSH directory
USER_HOME="/home/$USERNAME"
mkdir -p "$USER_HOME/.ssh"
echo "$SSH_PUBLIC_KEY" >"$USER_HOME/.ssh/authorized_keys"
chown -R "$USERNAME:$GROUP" "$USER_HOME/.ssh"
chmod 700 "$USER_HOME/.ssh"
chmod 600 "$USER_HOME/.ssh/authorized_keys"

# Grant sudo if requested
if [ "$GRANT_SUDO" = "true" ]; then
	usermod -aG sudo "$USERNAME"
fi

echo "User $USERNAME onboarded successfully."
