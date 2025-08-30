#!bin/bash
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg && \
sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg

# Add the GitHub CLI repository to your system's apt sources list.
# This command adds a new entry to the `/etc/apt/sources.list.d/` directory.
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null

# Update the package index
# This fetches the latest list of available packages, including the new GitHub CLI package.
sudo apt update

# Install the `gh` CLI package without confirmation
# The `-y` flag automatically answers 'yes' to any prompts from apt.
sudo apt install gh -y
npm install -g claude-flow@alpha && npm install -g @anthropic-ai/claude-code