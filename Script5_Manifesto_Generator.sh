#!/bin/bash
# ============================================================
# Script 5: The Open Source Manifesto Generator
# Author: [Your Name] | Roll: [Your Roll Number]
# Course: Open Source Software | Chosen Software: Git
# Description: Interactively collects three answers from the
#              user, generates a personalised FOSS philosophy
#              statement, and saves it to a .txt file.
# ============================================================

# --- Alias demonstration ---
# In shell scripting, aliases can make repeated commands more readable.
# (Aliases defined inside scripts don't persist after exit, but serve as documentation)
# alias today='date "+%d %B %Y"'
# alias greet='echo "Welcome to the Open Source Manifesto Generator"'

# --- Get current date for the manifesto header ---
DATE=$(date '+%d %B %Y')

# --- Determine the output file name based on current username ---
OUTPUT="manifesto_$(whoami).txt"

echo "================================================================"
echo "     THE OPEN SOURCE MANIFESTO GENERATOR"
echo "================================================================"
echo "  Answer three questions and your personal FOSS philosophy"
echo "  statement will be generated and saved to: $OUTPUT"
echo "================================================================"
echo ""

# --- Interactive input using 'read' ---
# Read the user's daily open-source tool
read -p "  1. Name one open-source tool you use every day: " TOOL

# Read what 'freedom' means to them in one word
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM

# Read what they would build and share freely
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""
echo "  Generating your manifesto..."
echo ""

# --- String concatenation to build the manifesto paragraph ---
# We use multiple echo statements with >> to append lines to the output file

# Overwrite or create the output file with >
echo "================================================================" > "$OUTPUT"
echo "   MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "   Generated on: $DATE" >> "$OUTPUT"
echo "   By: $(whoami)" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# --- Compose the personalised paragraph using the user's answers ---
echo "Every day, I rely on $TOOL — a piece of software built by people" >> "$OUTPUT"
echo "who chose to share their work with the world rather than lock it away." >> "$OUTPUT"
echo "To me, that is the purest expression of $FREEDOM." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "Open source is not merely a development model. It is a philosophy" >> "$OUTPUT"
echo "that says: the tools we create together should remain accessible" >> "$OUTPUT"
echo "to everyone — not just those who can afford them, not just those" >> "$OUTPUT"
echo "who know the right people, but everyone." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "I believe that knowledge compounds when it is shared. The developers" >> "$OUTPUT"
echo "who built $TOOL did not do so in isolation — they stood on the" >> "$OUTPUT"
echo "shoulders of thousands of others who came before them and shared" >> "$OUTPUT"
echo "their work just as freely." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "That is why, if I were to build $BUILD, I would release it as" >> "$OUTPUT"
echo "open source. Not because I am obligated to, but because I understand" >> "$OUTPUT"
echo "that what makes software truly powerful is not secrecy — it is the" >> "$OUTPUT"
echo "collective intelligence that flourishes when source code is open," >> "$OUTPUT"
echo "auditable, and free to improve." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "In a world where code governs everything — our banks, our hospitals," >> "$OUTPUT"
echo "our communications — $FREEDOM is not just a nice idea. It is" >> "$OUTPUT"
echo "a necessity." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo "  'Given enough eyeballs, all bugs are shallow.' — Linus's Law" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"

# --- Confirm save and display the manifesto ---
echo "  Manifesto saved to: $OUTPUT"
echo ""
echo "----------------------------------------------------------------"

# Display the saved manifesto using cat
cat "$OUTPUT"

echo ""
echo "================================================================"