#!/bin/bash

# --- Color Definitions ---
PURPLE='\033[0;35m'  # Main Title/Banner
CYAN='\033[0;36m'    # Logging Text and User Prompts
YELLOW='\033[1;33m'  # Warning/Process Status / Menu Options
GREEN='\033[0;32m'   # Success/Match
RED='\033[0;31m'     # Page Banners and Critical Status
NC='\033[0m'        # No Color (used to reset but will ensure text is colored)

# --- Animation Functions ---

# Function to simulate a typing effect
typing_effect() {
    local message="$1"
    local color="$2"
    local delay=0.03
    
    echo -e -n "$color"
    for (( i=0; i<${#message}; i++ )); do
        echo -n "${message:$i:1}"
        sleep $delay
    done
    echo -e "${NC}"
    sleep 0.1
}

# Function for a loading animation (spinner) to simulate a long process
loading_spinner() {
    local duration=3  # Run the animation for 3 seconds
    local delay=0.1
    local spinstr='|/-\\'
    local message="$1"
    
    local end_time=$(( $(date +%s) + duration ))
    printf "${YELLOW}%-40s ${NC}" "$message"

    while [ $(date +%s) -lt $end_time ]; do
        local temp=${spinstr#?}
        printf " [${YELLOW}%c${NC}]\r" "$spinstr"
        local spinstr=$temp${spinstr%\"$temp\"}
        sleep $delay
    done
    printf "\r%-80s\r" "" # Clear the line
    typing_effect "$message: COMPLETE" "$GREEN"
}

# Function for a simulated progress bar (to replace brute force)
progress_simulation() {
    local message="$1"
    local final_status="$2"
    local steps=20
    local delay=0.05
    
    typing_effect "\n$message" "$YELLOW"
    
    for i in $(seq 1 $steps); do
        local percent=$(( (i * 100) / steps ))
        printf "\r${RED}ADVANCED PROTOCOL: VALIDATING HASH [${GREEN}%*s${RED}%*s${RED}] %s%%${NC}" \
               $i "" $((steps - i)) "" $percent
        sleep $delay
    done
    
    echo -e "\n"
    typing_effect "Final Hash Status: $final_status" "$GREEN"
    sleep 1
}

# --- Menu Pages ---

# Page for Options 1 and 3 (Fictional Authentication)
page_auth_protocol() {
    local title="$1"
    local final_key="$2"

    clear
    echo -e "${RED}"
    figlet "$title"
    echo -e "${NC}-----------------------------------------------------------"
    typing_effect "Target System Protocol Initiated..." "$YELLOW"
    sleep 1

    typing_effect "\n[SYSTEM PROMPT] Enter Target IP Address (e.g., 192.168.1.1):" "$CYAN"
    read -p ">> " target_ip
    typing_effect "Connecting to $target_ip..." "$YELLOW"
    sleep 1

    # Brute force simulation replaced by hash validation
    progress_simulation "Initiating Hash Validation Protocol..." "Key Found"

    if [ "$title" == "NEELI WIN PASS" ]; then
        typing_effect "Security Key Matched: $final_key" "$GREEN"
    else
        typing_effect "Validation Complete. System Status: ACTIVE" "$GREEN"
    fi
    
    echo -e "\n${GREEN}PRESS ANY KEY TO RETURN TO MAIN MENU...${NC}"
    read -n 1
}

# Page for Option 2 (Fictional System Crash)
page_system_crash() {
    clear
    echo -e "${RED}"
    figlet "CHATHAN WIN SMASHER"
    echo -e "${NC}-----------------------------------------------------------"
    typing_effect "Warning: System Disruption Protocol Engaged." "$RED"
    
    typing_effect "\n[SYSTEM PROMPT] Enter Target IP Address (e.g., 192.168.1.1):" "$CYAN"
    read -p ">> " target_ip
    typing_effect "Sending Null Payload to $target_ip..." "$RED"
    sleep 1

    # Brute force simulation replaced by system overload simulation
    progress_simulation "Overload Simulation Running..." "CRITICAL FAILURE"
    
    typing_effect "System Overload Test Completed Successfully." "$GREEN"
    typing_effect "STATUS: Target System Offline." "$GREEN"
    
    echo -e "\n${GREEN}PRESS ANY KEY TO RETURN TO MAIN MENU...${NC}"
    read -n 1
}

# Page for Option 4 (Fictional Social Media Data Extraction)
page_social_media_data() {
    clear
    echo -e "${CYAN}"
    figlet "CHANDRA SOCIAL MEDIA PASS"
    echo -e "${NC}-----------------------------------------------------------"
    typing_effect "Social Media Data Extraction Protocol v1.2" "$CYAN"
    sleep 0.5

    echo -e "\n${YELLOW}[Target Platforms]${NC}"
    echo -e "${YELLOW} 1) Instagram${NC}"
    echo -e "${YELLOW} 2) Facebook${NC}"
    echo -e "${YELLOW} 3) Google${NC}"
    echo -e "${YELLOW} 4) X (formerly Twitter)${NC}"
    
    read -p ">> Select Platform (1-4): " platform_choice
    
    case $platform_choice in
        1) platform="Instagram";;
        2) platform="Facebook";;
        3) platform="Google";;
        4) platform="X (Twitter)";;
        *) typing_effect "Invalid choice. Returning to main menu." "$RED"; sleep 1; return;;
    esac

    typing_effect "Selected Platform: $platform" "$CYAN"
    
    typing_effect "\n[SYSTEM PROMPT] Enter Target ID/Username:" "$CYAN"
    read -p ">> " target_id
    
    typing_effect "Executing Data Extraction on ID '$target_id'..." "$YELLOW"
    loading_spinner "Analyzing Public Data Streams"
    
    typing_effect "\nData Extraction Status: COMPLETE" "$GREEN"
    typing_effect "Extracted Information is saved as data.zip" "$GREEN"
    
    echo -e "\n${GREEN}PRESS ANY KEY TO RETURN TO MAIN MENU...${NC}"
    read -n 1
}

# Page for Option 5 (Fictional Social Media Report)
page_social_media_report() {
    clear
    echo -e "${RED}"
    figlet "MOOTHON SOCIAL MEDIA BANNER"
    echo -e "${NC}-----------------------------------------------------------"
    typing_effect "Social Media Compliance Report Protocol v3.0" "$RED"
    sleep 0.5
    
    echo -e "\n${YELLOW}[Target Platforms]${NC}"
    echo -e "${YELLOW} 1) Instagram${NC}"
    echo -e "${YELLOW} 2) X (formerly Twitter)${NC}"
    echo -e "${YELLOW} 3) Facebook${NC}"
    echo -e "${YELLOW} 4) Google${NC}"

    read -p ">> Select Platform (1-4): " platform_choice
    
    case $platform_choice in
        1) platform="Instagram";;
        2) platform="X (Twitter)";;
        3) platform="Facebook";;
        4) platform="Google";;
        *) typing_effect "Invalid choice. Returning to main menu." "$RED"; sleep 1; return;;
    esac

    typing_effect "Selected Platform: $platform" "$RED"
    
    typing_effect "\n[SYSTEM PROMPT] Enter Target ID/Username:" "$CYAN"
    read -p ">> " target_id

    typing_effect "Sending report to $platform for ID '$target_id'..." "$RED"
    loading_spinner "Processing Compliance Violations"
    
    typing_effect "Report Submission Status: SUCCESS" "$GREEN"
    typing_effect "Account Status Update: BANNED" "$RED"
    
    echo -e "\n${GREEN}PRESS ANY KEY TO RETURN TO MAIN MENU...${NC}"
    read -n 1
}

# --- Main Menu Loop ---

show_main_menu() {
    clear
    
    # Big write "kalliyankattu neeli"
    echo -e "${PURPLE}"
    figlet "Kalliyankattu Neeli"
    echo -e "${NC}-----------------------------------------------------------"
    
    # Small write "logging as jerry"
    typing_effect "Logging as jerry" "$CYAN"
    echo "-----------------------------------------------------------"
    
    # Displaying options with the new names and applying YELLOW color
    echo -e "${YELLOW}[ NEELI ADVANCED SYSTEM MODULES ]${NC}"
    echo -e "${YELLOW} 1) lokha${NC}"
    echo -e "${YELLOW} 2) chathan win smasher${NC}"
    echo -e "${YELLOW} 3) neeli win pass${NC}"
    echo -e "${YELLOW} 4) chandra social media password${NC}"
    echo -e "${YELLOW} 5) moothon social media account banner${NC}"
    echo -e "${YELLOW} 6) Exit Program${NC}"
    echo "-----------------------------------------------------------"
}

# Main Application Loop
while true; do
    show_main_menu
    
    read -p ">> Select an option (1-6): " choice
    
    case $choice in
        1) page_auth_protocol "LOKHA" "Status Code: 200";;
        2) page_system_crash;;
        3) page_auth_protocol "NEELI WIN PASS" "Key Found: qw08ty46";;
        4) page_social_media_data;;
        5) page_social_media_report;;
        6) clear; typing_effect "System Shutdown Initiated. Goodbye, jerry." "$CYAN"; exit 0;;
        *) typing_effect "Invalid option. Please try again." "$RED"; sleep 1;;
    esac
done
