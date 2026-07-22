
 #!/bin/bash

while true
do
    echo "===== Process Monitor ====="
    echo "1. View Running Processes"
    echo "2. View Live Processes"
    echo "3. Search Process"
    echo "4. Kill Process"
    echo "5. Exit"
    echo -n "Enter your choice: "
    read choice

    case $choice in
        1)
            echo "Running Processes:"
            ps -ef
            ;;

        2)
            echo "Live Processes (Press q to exit):"
            top
            ;;

        3)
            echo -n "Enter process name: "
            read pname
            ps -ef | grep "$pname" | grep -v grep
            ;;

        4)
            echo -n "Enter Process ID (PID): "
            read pid
            kill "$pid"
            if [ $? -eq 0 ]; then
                echo "Process terminated successfully."
            else
                echo "Invalid PID or permission denied."
            fi
            ;;

        5)
            echo "Exiting Process Monitor..."
            break
            ;;

        *)
            echo "Invalid choice. Please try again."
            ;;
    esac

    echo
done
