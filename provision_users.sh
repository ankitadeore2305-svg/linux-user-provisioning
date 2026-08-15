#!/bin/bash

while IFS=',' read -r name dept role
do
    echo "Processing user: $name"

    # Create department group if it does not exist
    groupadd -f "$dept"

    # Check if user already exists
    if id "$name" &>/dev/null
    then
        echo "User $name already exists"
    else
        # Create Linux user
        useradd -m -g "$dept" -c "$role" "$name"

        # Set temporary password
        echo "$name:Welcome@123" | chpasswd

        # Force password change on first login
        chage -d 0 "$name"

        echo "User $name created successfully"
    fi

    echo "-----------------------------"

done < users.csv
