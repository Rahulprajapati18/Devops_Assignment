#!/bin/bash

user=$(who | tail -1 | awk '{print $1}')

echo "Last logged-in user: $user"

echo
echo "Files owned by $user:"
find /home -user "$user" -type f

echo
echo "Login information:"
who -u
#!/bin/bash

user=$(who | tail -1 | awk '{print $1}')

if [ -z "$user" ]; then
    user=$(whoami)
fi

echo "Last logged-in user: $user"

echo
echo "Files owned by $user:"
find /home -user "$user" -type f

echo
echo "Current login:"
whoami
