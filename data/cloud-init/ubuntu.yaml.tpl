#cloud-config
hostname: ${hostname}
fqdn: ${fqdn}
manage_etc_hosts: true

timezone: Europe/Moscow

runcmd:
  - useradd -m -s /sbin/nologin forward
  - usermod -p '${forward_password_hash}' forward
  - echo 'forward ALL=(ALL) NOPASSWD:ALL' > /etc/sudoers.d/forward
  - chmod 440 /etc/sudoers.d/forward
  - mkdir -p /home/forward/.ssh
  - echo 'ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCBV45bQCIHvoLOlqmJCnh8VM0bGtw8CMUbhbWsQ8cBf+fn0KkM3XqA1B4JmgsHiEf4fZQbHT817DTVW5sxcjeYvnSvtS8E619COkMo8ystDauDMT8kMhEP7M0bj7vh4gFUklbujtx+8B1kopcvsakBCPEowLiLMHb4/sTMn/LnKZdubFQxTJrzjLK7OUCjAR6HkqMYJI6aGDzsTM6BPpHOpClD+aacdqOR/A22qYdmsxJV2R3vmgK3HMgD8/RHVWlSSldAMckVSoTfocak/HBhMHjk0CsI8F5/F2LVKwA0K6EpD9Y1VpoULiSzHSt8OYsKRxb7L5DLQ49pAQxbo2ZT sorokin' >> /home/forward/.ssh/authorized_keys
  - chmod 700 /home/forward/.ssh
  - chmod 600 /home/forward/.ssh/authorized_keys
  - chown -R forward:forward /home/forward/.ssh
