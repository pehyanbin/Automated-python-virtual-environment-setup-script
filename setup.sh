
#!/bin/bash

# Terminal colours
CYAN='\033[0;36m'
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

# Navigate to the script directory
cd -- "$(dirname -- "${BASH_SOURCE[0]}")" || exit 1

activate_venv() {
    if [ ! -f ".venv/bin/activate" ]; then
        echo -e "${RED}ERROR: Virtual environment does not exist.${NC}"
        return 1
    fi

    source .venv/bin/activate || return 1
    echo -e "${GREEN}Virtual environment activated successfully.${NC}"
}

while true; do
    clear

    echo -e "${CYAN}"
    echo "=================================================="
    echo "       Python Virtual Environment Manager"
    echo "=================================================="
    echo ""
    echo " [1] Create and activate virtual environment"
    echo " [2] Activate existing virtual environment"
    echo " [3] Install requirements.txt"
    echo " [4] Exit"
    echo ""
    echo "=================================================="
    echo -e "${NC}"

    read -rp "Select an option [1-4]: " choice || exit 0

    case "$choice" in
        1)
            echo "Creating virtual environment..."

            if python3 -m venv .venv; then
                echo -e "${GREEN}Virtual environment created successfully.${NC}"

                if activate_venv; then
                    bash --norc -i
                fi
            else
                echo -e "${RED}Failed to create virtual environment.${NC}"
            fi
            ;;

        2)
            if activate_venv; then
                bash --norc -i
            fi
            ;;

        3)
            if [ ! -f "requirements.txt" ]; then
                echo -e "${RED}ERROR: requirements.txt not found.${NC}"
            elif activate_venv; then
                echo "Installing dependencies..."

                if python -m pip install -r requirements.txt; then
                    echo -e "${GREEN}Dependencies installed successfully.${NC}"
                else
                    echo -e "${RED}Failed to install dependencies.${NC}"
                fi
            fi
            ;;

        4)
            echo "Exiting..."
            exit 0
            ;;

        *)
            echo -e "${RED}Invalid option. Please try again.${NC}"
            ;;
    esac

    echo ""
    read -rp "Press Enter to return to the menu..."
done
