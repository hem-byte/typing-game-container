#!/bin/bash

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Global variables
CORRECT=0
TOTAL=0
DIFFICULTY=1
START_TIME=0
TOTAL_CHARS=0

# Function to draw border
draw_border() {
    local width=60
    echo -e "${CYAN}╔$(printf '═%.0s' $(seq 1 $width))╗${NC}"
}

draw_bottom_border() {
    local width=60
    echo -e "${CYAN}╚$(printf '═%.0s' $(seq 1 $width))╝${NC}"
}

# Function to center text
center_text() {
    local text="$1"
    local width=60
    local len=${#text}
    local padding=$(( (width - len) / 2 ))
    printf "${CYAN}║${NC}%*s%s%*s${CYAN}║${NC}\n" $padding "" "$text" $((width - padding - len)) ""
}

# Welcome screen
show_welcome() {
    clear
    draw_border
    center_text ""
    center_text "╔════════════════════════════════════════╗"
    center_text "║     🎮 TYPING SPEED GAME 🎮           ║"
    center_text "╚════════════════════════════════════════╝"
    center_text ""
    draw_bottom_border
    echo ""
    sleep 2
}

# Mode selection menu
select_difficulty() {
    clear
    echo -e "${YELLOW}═══════════════════════════════════════${NC}"
    echo -e "${YELLOW}        Select Difficulty Level        ${NC}"
    echo -e "${YELLOW}═══════════════════════════════════════${NC}"
    echo ""
    echo -e "${GREEN}1)${NC} Easy   (5 sentences, short)"
    echo -e "${GREEN}2)${NC} Medium (8 sentences, medium length)"
    echo -e "${GREEN}3)${NC} Hard   (10 sentences, longer)"
    echo ""
    read -p "Enter your choice (1-3): " DIFFICULTY
    
    case $DIFFICULTY in
        1) ROUNDS=5; DIFF_LEVEL="EASY" ;;
        2) ROUNDS=8; DIFF_LEVEL="MEDIUM" ;;
        3) ROUNDS=10; DIFF_LEVEL="HARD" ;;
        *) ROUNDS=5; DIFF_LEVEL="EASY"; DIFFICULTY=1 ;;
    esac
}

# Category selection menu
select_category() {
    clear
    echo -e "${YELLOW}═══════════════════════════════════════${NC}"
    echo -e "${YELLOW}      Select Typing Category          ${NC}"
    echo -e "${YELLOW}═══════════════════════════════════════${NC}"
    echo ""
    echo -e "${GREEN}1)${NC} Programming (code and tech terms)"
    echo -e "${GREEN}2)${NC} Linux Commands (shell commands)"
    echo -e "${GREEN}3)${NC} Quotes (inspirational quotes)"
    echo -e "${GREEN}4)${NC} General (everyday sentences)"
    echo ""
    read -p "Enter your choice (1-4): " CATEGORY
}

# Generate sentence based on category and difficulty
generate_sentence() {
    local diff=$1
    
    case $CATEGORY in
        1) # Programming
            case $diff in
                "EASY")
                    sentences=(
                        "print hello world"
                        "def main function"
                        "return true"
                        "import sys os"
                        "class MyClass"
                        "for i in range"
                        "if x equals y"
                        "while loop true"
                        "try except block"
                        "list append item"
                    )
                    ;;
                "MEDIUM")
                    sentences=(
                        "docker run -it ubuntu bash"
                        "git commit -m initial commit"
                        "pip install numpy pandas"
                        "function getData() returns array"
                        "const express require express"
                        "sudo apt-get update upgrade"
                        "npm install react redux"
                        "import pandas as pd"
                        "kubectl get pods all namespaces"
                        "terraform apply auto approve"
                    )
                    ;;
                "HARD")
                    sentences=(
                        "podman run --name mycontainer -v /data:/mnt ubuntu:latest"
                        "git rebase -i HEAD~3 && git push origin main --force"
                        "docker-compose up -d --build --scale web=3"
                        "const result = await fetch(url).then(res => res.json())"
                        "SELECT users.name FROM users JOIN orders ON users.id = orders.user_id"
                        "kubectl apply -f deployment.yaml --namespace production"
                        "find . -type f -name '*.log' -mtime +7 -delete"
                        "awk '{sum+=\$1} END {print sum/NR}' data.txt"
                        "sed -i 's/old-text/new-text/g' *.conf"
                        "tar -czf backup-$(date +%Y%m%d).tar.gz /home/user"
                    )
                    ;;
            esac
            ;;
        2) # Linux Commands
            case $diff in
                "EASY")
                    sentences=(
                        "ls -la"
                        "cd /home"
                        "mkdir new_folder"
                        "pwd"
                        "cat file.txt"
                        "cp file dest"
                        "mv old new"
                        "rm file.txt"
                        "chmod +x script"
                        "echo hello world"
                    )
                    ;;
                "MEDIUM")
                    sentences=(
                        "grep -r pattern ."
                        "find . -name *.txt"
                        "ps aux | grep process"
                        "tar -xzf archive.tar.gz"
                        "curl -X GET https://api.example.com"
                        "ssh user@hostname"
                        "scp file.txt user@server:/path"
                        "df -h"
                        "du -sh *"
                        "top -n 1"
                    )
                    ;;
                "HARD")
                    sentences=(
                        "rsync -avz --progress /source/ user@remote:/destination/"
                        "iptables -A INPUT -p tcp --dport 80 -j ACCEPT"
                        "for file in *.txt; do sed -i 's/old/new/g' \$file; done"
                        "netstat -tulpn | grep LISTEN"
                        "journalctl -u nginx.service --since today"
                        "lsof -i :8080 | awk 'NR!=1 {print \$2}' | xargs kill -9"
                        "strace -p \$(pgrep -f process_name) -o output.log"
                        "watch -n 5 'docker ps --format \"table {{.Names}}\\t{{.Status}}\"'"
                        "systemctl list-units --type=service --state=running"
                        "mount -t nfs server:/export /mnt/nfs -o nolock"
                    )
                    ;;
            esac
            ;;
        3) # Quotes
            case $diff in
                "EASY")
                    sentences=(
                        "Practice makes perfect."
                        "Time is precious."
                        "Knowledge is power."
                        "Dream big and dare."
                        "Never give up trying."
                        "Be kind to others."
                        "Learn something new daily."
                        "Stay positive always."
                        "Work hard play hard."
                        "Believe in yourself."
                    )
                    ;;
                "MEDIUM")
                    sentences=(
                        "The only way to do great work is to love what you do."
                        "Success is not final failure is not fatal."
                        "Innovation distinguishes between a leader and a follower."
                        "Your time is limited so don't waste it living someone else's life."
                        "The best time to plant a tree was twenty years ago."
                        "Code is like humor. When you have to explain it, it's bad."
                        "First solve the problem. Then write the code."
                        "Any fool can write code that a computer can understand."
                        "Simplicity is the soul of efficiency."
                        "Make it work make it right make it fast."
                    )
                    ;;
                "HARD")
                    sentences=(
                        "The function of good software is to make the complex appear to be simple."
                        "Programming isn't about what you know it's about what you can figure out."
                        "The most disastrous thing that you can ever learn is your first programming language."
                        "Debugging is twice as hard as writing the code in the first place."
                        "Any sufficiently advanced technology is indistinguishable from magic."
                        "The best error message is the one that never shows up."
                        "If you optimize everything you will always be unhappy."
                        "Premature optimization is the root of all evil in programming."
                        "Walking on water and developing software from a specification are easy if both are frozen."
                        "There are only two hard things in Computer Science cache invalidation and naming things."
                    )
                    ;;
            esac
            ;;
        4) # General
            case $diff in
                "EASY")
                    sentences=(
                        "The sun is shining."
                        "Coffee tastes great."
                        "Music makes me happy."
                        "I love learning."
                        "Books are wonderful."
                        "Exercise is healthy."
                        "Friends are important."
                        "Travel broadens minds."
                        "Nature is beautiful."
                        "Kindness matters most."
                    )
                    ;;
                "MEDIUM")
                    sentences=(
                        "The quick brown fox jumps over the lazy dog."
                        "A journey of a thousand miles begins with a single step."
                        "Technology is best when it brings people together."
                        "Reading is to the mind what exercise is to the body."
                        "The only impossible journey is the one you never begin."
                        "Life is what happens when you're busy making other plans."
                        "The future belongs to those who believe in their dreams."
                        "Every accomplishment starts with the decision to try."
                        "Success is the sum of small efforts repeated daily."
                        "Change your thoughts and you change your world."
                    )
                    ;;
                "HARD")
                    sentences=(
                        "In the midst of chaos there is also opportunity to learn and grow stronger."
                        "The difference between ordinary and extraordinary is that little extra effort you put in."
                        "Twenty years from now you will be more disappointed by the things you didn't do."
                        "Education is the most powerful weapon which you can use to change the world completely."
                        "The greatest glory in living lies not in never falling but in rising every time we fall."
                        "Your work is going to fill a large part of your life and the only way to be truly satisfied."
                        "If you set your goals ridiculously high and it's a failure you will fail above everyone else's success."
                        "The way to get started is to quit talking and begin doing what needs to be done right now."
                        "Don't watch the clock do what it does keep going and never stop until you reach your goal."
                        "Believe you can and you're halfway there to achieving everything you've ever dreamed about."
                    )
                    ;;
            esac
            ;;
    esac
    
    # Return random sentence from array
    echo "${sentences[$((RANDOM % ${#sentences[@]}))]}"
}

# Calculate WPM (Words Per Minute)
calculate_wpm() {
    local chars=$1
    local seconds=$2
    
    if [ $seconds -eq 0 ]; then
        echo "0"
    else
        local words=$(echo "scale=2; $chars / 5" | bc)
        local minutes=$(echo "scale=2; $seconds / 60" | bc)
        local wpm=$(echo "scale=0; $words / $minutes" | bc)
        echo $wpm
    fi
}

# Main game loop
play_game() {
    clear
    echo -e "${MAGENTA}═══════════════════════════════════════${NC}"
    echo -e "${MAGENTA}         Game Starting in 3...         ${NC}"
    echo -e "${MAGENTA}═══════════════════════════════════════${NC}"
    sleep 1
    clear
    echo -e "${MAGENTA}═══════════════════════════════════════${NC}"
    echo -e "${MAGENTA}         Game Starting in 2...         ${NC}"
    echo -e "${MAGENTA}═══════════════════════════════════════${NC}"
    sleep 1
    clear
    echo -e "${MAGENTA}═══════════════════════════════════════${NC}"
    echo -e "${MAGENTA}         Game Starting in 1...         ${NC}"
    echo -e "${MAGENTA}═══════════════════════════════════════${NC}"
    sleep 1
    
    START_TIME=$(date +%s)
    
    for ((i=1; i<=ROUNDS; i++)); do
        clear
        TARGET=$(generate_sentence "$DIFF_LEVEL")
        TARGET_LEN=${#TARGET}
        TOTAL_CHARS=$((TOTAL_CHARS + TARGET_LEN))
        
        echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
        echo -e "${CYAN}Progress: [$i/$ROUNDS] | Accuracy: $((TOTAL == 0 ? 0 : CORRECT * 100 / TOTAL))%${NC}"
        echo -e "${CYAN}═══════════════════════════════════════════════════════════════${NC}"
        echo ""
        echo -e "${YELLOW}Type this sentence:${NC}"
        echo -e "${RED}$TARGET${NC}"
        echo ""
        echo -e "${BLUE}Your input:${NC}"
        
        read USER_INPUT
        TOTAL=$((TOTAL + 1))
        
        if [ "$USER_INPUT" = "$TARGET" ]; then
            CORRECT=$((CORRECT + 1))
            echo ""
            echo -e "${GREEN}✓ Perfect! Exactly correct!${NC}"
        else
            echo ""
            echo -e "${RED}✗ Not quite right!${NC}"
            echo -e "${YELLOW}Expected: ${NC}$TARGET"
            echo -e "${YELLOW}You typed: ${NC}$USER_INPUT"
        fi
        sleep 2
    done
    
    show_results
}

# Show final results
show_results() {
    clear
    END_TIME=$(date +%s)
    ELAPSED=$((END_TIME - START_TIME))
    ACCURACY=$((TOTAL == 0 ? 0 : CORRECT * 100 / TOTAL))
    WPM=$(calculate_wpm $TOTAL_CHARS $ELAPSED)
    
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo -e "${CYAN}              GAME OVER - RESULTS                      ${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo ""
    echo -e "${GREEN}📊 Statistics:${NC}"
    echo -e "   Total Sentences: $TOTAL"
    echo -e "   Correct: $CORRECT"
    echo -e "   Wrong: $((TOTAL - CORRECT))"
    echo -e "   Accuracy: ${YELLOW}$ACCURACY%${NC}"
    echo ""
    echo -e "${BLUE}⚡ Speed:${NC}"
    echo -e "   Total Characters: $TOTAL_CHARS"
    echo -e "   Time Taken: ${ELAPSED}s"
    echo -e "   Speed (WPM): ${YELLOW}$WPM${NC} words per minute"
    echo ""
    
    if [ $ACCURACY -eq 100 ]; then
        echo -e "${GREEN}🏆 PERFECT SCORE! You're a typing legend!${NC}"
    elif [ $ACCURACY -ge 80 ]; then
        echo -e "${GREEN}🌟 Excellent! You're doing great!${NC}"
    elif [ $ACCURACY -ge 60 ]; then
        echo -e "${YELLOW}👍 Good job! Keep practicing!${NC}"
    else
        echo -e "${RED}💪 Keep practicing! You'll improve!${NC}"
    fi
    
    # WPM feedback
    if [ $WPM -ge 60 ]; then
        echo -e "${GREEN}🚀 Amazing speed! You type faster than average!${NC}"
    elif [ $WPM -ge 40 ]; then
        echo -e "${YELLOW}⚡ Good speed! Above average typist!${NC}"
    elif [ $WPM -ge 20 ]; then
        echo -e "${YELLOW}📈 Decent speed! Room for improvement!${NC}"
    else
        echo -e "${BLUE}🎯 Focus on accuracy first, speed will come!${NC}"
    fi
    
    echo ""
    echo -e "${CYAN}═══════════════════════════════════════════════════════${NC}"
    echo ""
    read -p "Play again? (y/n): " AGAIN
    
    if [ "$AGAIN" = "y" ] || [ "$AGAIN" = "Y" ]; then
        CORRECT=0
        TOTAL=0
        TOTAL_CHARS=0
        main
    else
        echo -e "${GREEN}Thanks for playing! Keep typing!${NC}"
        exit 0
    fi
}

# Signal handler for graceful exit
trap 'echo -e "\n${RED}Game interrupted. Thanks for playing!${NC}"; exit 0' SIGINT SIGTERM

# Main function
main() {
    show_welcome
    select_difficulty
    select_category
    play_game
}

# Start the game
main

