today=$(date +%F)
echo "Daily report for $today"
echo "Open ports:"
ss -tln

computer=$(hostname)
echo "Computer: $computer"

for service in nginx cron systemd-resolved; do
  if systemctl is-active --quiet "$service";
then
    echo "$service: running"
  else
    echo "$service: Stopped"
  fi
done 

echo "New users:"
grep bash /etc/passwd | grep -v -x -F -f ~/scripts/known-users.txt || echo "none"

echo "Failed services:"
systemctl --failed

echo "Report finished"
