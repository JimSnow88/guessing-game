#!/usr/bin/env bash
#This program will continuously ask the user to guess the number of files in the current directory,
#until they guess the correct number. The user will be informed if their guess is too high or too low.
#Once the user guesses the correct number of files in the current directory they should be congratulated.
num_files=$(find . -maxdepth 1 -type f  | wc -l)
function validator {
    while [[ ! $guess =~ ^[0-9]+$ ]];
    do
        read -p "Please enter a valid number: " guess
    done
}
function isit_right {
    while [[ $guess -ne $num_files ]];
    do
        if (( $guess > $num_files)); then
            echo "That is too high."
        elif (( $guess < $num_files)); then
            echo "That is too low."
        fi
        read -p "Please guess again: " guess
        validator
    done
}
read -p "How many files are in the current directory? Enter guess: " guess
validator
isit_right
if (( $guess == $num_files )); then
    echo "Congratulations! That is correct."
fi
