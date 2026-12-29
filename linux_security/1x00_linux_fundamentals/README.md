# 0. Who Dis?

## Objective
Automate file transfer and remote script execution using SSH and SCP.

## Description
This task demonstrates how to create a local Bash script, transfer it to a remote Linux machine, execute it remotely, and retrieve a file using SCP.

## Implementation

### 1. Create the script
Created `0-its_me.sh` to print the effective username.

```bash
#!/bin/bash
whoami
```

### 2. Make it executable and test locally

```bash
chmod +x 0-its_me.sh
./0-its_me.sh
```

### 3. Transfer the script to the remote machine

```bash
scp -i ~/.ssh/cod_ed25519 0-its_me.sh student@TARGET_IP:/home/student/
```

### 4. Execute the script remotely

```bash
ssh -i ~/.ssh/cod_ed25519 student@TARGET_IP
./0-its_me.sh
```

The script outputs:

```text
student
```

### 5. Retrieve the flag

After obtaining the flag from the remote machine, it was saved in `0-flag.txt`.

### 6. Download the flag file

```bash
scp -i ~/.ssh/cod_ed25519 student@TARGET_IP:/home/student/0-flag.txt .
```

## Tools Used
- Bash
- SSH
- SCP
- Linux
- Kali Linux

## Key Takeaways
- Creating and executing Bash scripts.
- Managing executable permissions.
- Establishing SSH connections using private keys.
- Transferring files securely with SCP.
- Executing scripts on remote Linux systems.
