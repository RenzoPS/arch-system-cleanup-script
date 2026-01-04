#!/bin/bash

# ===== Colors =====
RED="\e[31m"
GREEN="\e[32m"
YELLOW="\e[33m"
BLUE="\e[34m"
CYAN="\e[36m"
BOLD="\e[1m"
RESET="\e[0m"
# ==================

echo -e "${CYAN}Running orphan safety check...${RESET}"
echo

orphans=$(pacman -Qdtq)
unsafe=0
unsafe_pkgs=()

if [[ -z "$orphans" ]]; then
  echo -e "${YELLOW}Orphan packages not found. Skipping operations${RESET}"
else
  for pkg in $orphans; do
    info=$(pacman -Qi "$pkg")

    required_by=$(echo "$info" | sed -n 's/^Required By *: //p')
    install_reason=$(echo "$info" | sed -n 's/^Install Reason *: //p')

    if [[ "$required_by" != "None" || "$install_reason" != "Installed as a dependency" ]]; then
      echo -e "${RED}${BOLD}UNSAFE PACKAGE DETECTED:${RESET} $pkg"
      echo "Required By: $required_by"
      echo "Install Reason: $install_reason"
      echo
      unsafe=1
      unsafe_pkgs+=("$pkg")
    fi
  done
fi

if [[ $unsafe -eq 1 ]]; then
  echo -e "${RED}${BOLD}CLEANUP ABORTED: Unsafe orphan packages detected!${RESET}"
  echo
  echo -e "${YELLOW}Affected packages:${RESET}"
  echo "${unsafe_pkgs[*]}"
  echo
  echo -e "${CYAN}If you want to REVIEW a package:${RESET}"
  echo "  pacman -Qi <package-name>"
  echo
  echo -e "${CYAN}If you want to KEEP a package and stop it from being marked as orphan:${RESET}"
  echo "  sudo pacman -D --asexplicit <package-name>"
  echo
  echo -e "${CYAN}If you are sure a package can be REMOVED:${RESET}"
  echo "  sudo pacman -Rns <package-name>"
  echo
  echo -e "${GREEN}No changes were made to your system.${RESET}"
  exit 1
fi

if [[ -n "$orphans" ]]; then
  echo -e "${GREEN}All orphan packages are safe!${RESET}"
  echo
  echo -e "${BLUE}Removing orphan packages...${RESET}"
  sudo pacman -Rns "$orphans"
fi

echo
echo -e "${BLUE}Cleaning pacman cache...${RESET}"
sudo paccache -r

echo
echo -e "${CYAN}Verifying AUR helper installation (Yay or Paru)...${RESET}"

AUR_HELPER=""
if command -v yay &> /dev/null; then
  AUR_HELPER="yay"
elif command -v paru &> /dev/null; then
    AUR_HELPER="paru"
fi

if [[ -n "$AUR_HELPER" ]]; then
  echo
  echo -e "${BLUE}$AUR_HELPER found. Cleaning cache...${RESET}"
  rm -rf ~/.cache/$AUR_HELPER/*
else
  echo -e "${YELLOW}AUR helper not found. Skipping operations${RESET}"
fi

echo
echo -e "${BLUE}Cleaning system logs...${RESET}"
sudo journalctl --vacuum-time=7d

echo
echo -e "${YELLOW}${BOLD}WARNING: This will remove ALL user cache.${RESET}"
echo -e "${YELLOW}${BOLD}Be sure you haven't got apps running.${RESET}"
read -p "Continue? [y/N]: " confirm

confirm=${confirm:-n}

if [[ $confirm == "y" ]]; then
  echo
  echo -e "${BLUE}Cleaning all user cache...${RESET}"
  rm -rf ~/.cache/*
else
  echo
  echo -e "${BLUE}Cleaning safe user cache...${RESET}"
  rm -rf ~/.cache/thumbnails/*
fi

echo
echo -e "${GREEN}${BOLD}System cleanup completed successfully.${RESET}"
