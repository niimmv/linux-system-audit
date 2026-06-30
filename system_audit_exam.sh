#!/bin/bash

# Home Work: HW_L1_01_Linux - System Audit Script
#Nima Nikooafrooz


mkdir -p ~/exam_results/audit/
touch ~/exam_results/audit/notes.txt  
pwd > ~/exam_results/audit/cwd.txt


cut -d: -f1 /etc/passwd > ~/exam_results/audit/users.txt
grep "/bin/bash" /etc/passwd | cut -d: -f1 > ~/exam_results/audit/bash_users.txt
echo "# Shell Preview" > ~/exam_results/audit/shell_preview.txt
sed 's|/bin/bash|/usr/bin/zsh|g' /etc/passwd | head -n 5 >> ~/exam_results/audit/shell_preview.txt

uname -r > ~/exam_results/audit/sysinfo.txt
arch >> ~/exam_results/audit/sysinfo.txt
head -n 3 /etc/group > ~/exam_results/audit/group_summary.txt
tail -n 2 /etc/group >> ~/exam_results/audit/group_summary.txt
find /etc -name "*.conf" > ~/exam_results/audit/conf_files.txt

find /var/log -type f -exec du -h {} + 2>/dev/null | \
sort -hr | head -n 10 > ~/exam_results/audit/top_logs.txt
cp /etc/hosts ~/exam_results/audit/hosts.bak
chmod 600 ~/exam_results/audit/hosts.bak
ls -l ~/exam_results/audit/hosts.bak > ~/exam_results/audit/hosts_perm.txt
find ~/exam_results/audit/ -maxdepth 1 -type f -name "*.txt" ! -name "notes.txt" ! -name "hosts_perm.txt" -delete

