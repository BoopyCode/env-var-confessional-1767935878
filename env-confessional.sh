#!/bin/bash
# .env Confessional Booth - Where your environment variables come to confess their sins
# Usage: ./env-confessional.sh [.env_file]

# The priest is in, let the confessions begin
PRIEST="\033[1;33m[PRIEST]\033[0m"
SINNER="\033[1;31m[SINNER]\033[0m"

# Check if we have a specific .env file or use default
ENV_FILE="${1:-.env}"

# The opening prayer
printf "${PRIEST} Bless me, Father, for I have sinned...\n"
printf "${PRIEST} Let us examine the state of your soul (${ENV_FILE})\n\n"

# Check if the confessional exists
if [[ ! -f "$ENV_FILE" ]]; then
    printf "${SINNER} ERROR: The confessional is empty! No .env file found.\n"
    printf "${PRIEST} Go forth and create one, my child.\n"
    exit 1
fi

# Count the sins (lines)
SIN_COUNT=$(wc -l < "$ENV_FILE")
printf "${PRIEST} I see ${SIN_COUNT} potential sins to confess...\n\n"

# The examination of conscience
EMPTY_VARS=()
COMMENTED_VARS=()
MALFORMED_VARS=()

while IFS= read -r line; do
    # Skip empty lines (even sins need substance)
    [[ -z "$line" ]] && continue
    
    # Check for comments (sins of omission)
    if [[ "$line" =~ ^# ]]; then
        COMMENTED_VARS+=("$line")
        continue
    fi
    
    # Check for malformed confessions (no '=')
    if [[ ! "$line" =~ = ]]; then
        MALFORMED_VARS+=("$line")
        continue
    fi
    
    # Split into key and value
    KEY="${line%%=*}"
    VALUE="${line#*=}"
    
    # Check for empty confessions
    if [[ -z "$VALUE" ]]; then
        EMPTY_VARS+=("$KEY")
        printf "${SINNER} '${KEY}' confessed to being EMPTY (like my soul)\n"
    elif [[ "$VALUE" =~ ^[[:space:]]*$ ]]; then
        EMPTY_VARS+=("$KEY")
        printf "${SINNER} '${KEY}' is all whitespace (spiritual emptiness)\n"
    else
        printf "${PRIEST} '${KEY}' seems contrite and has value\n"
    fi
done < "$ENV_FILE"

# The penance
printf "\n${PRIEST} For your penance:\n"

if [[ ${#EMPTY_VARS[@]} -gt 0 ]]; then
    printf "  • Say 3 Hail Marys for ${#EMPTY_VARS[@]} empty variables\n"
fi

if [[ ${#COMMENTED_VARS[@]} -gt 0 ]]; then
    printf "  • ${#COMMENTED_VARS[@]} variables are commented out (cowards!)\n"
fi

if [[ ${#MALFORMED_VARS[@]} -gt 0 ]]; then
    printf "  • ${#MALFORMED_VARS[@]} malformed lines need fixing\n"
fi

# The absolution
printf "\n${PRIEST} Go in peace, your .env is absolved.\n"
printf "${PRIEST} (But seriously, check those empty variables)\n"
