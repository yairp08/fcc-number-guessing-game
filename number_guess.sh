#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# generates a random number from 1 to 1000
RANDOM_NUMBER=$((RANDOM%1000 + 1))

# get username
echo "Enter your username:"
read username

# get player id
player_id=$($PSQL "SELECT player_id FROM players WHERE username='$username'")
# check if player exists
if [[ -z $player_id ]]; then
  # insert player data
  insert_user=$($PSQL "INSERT INTO players(username) VALUES('$username')")
  # fetch new player id
  player_id=$($PSQL "SELECT player_id FROM players WHERE username='$username'")

  echo "Welcome, $username! It looks like this is your first time here."
else
  # fetch player stats
  games_played=$($PSQL "SELECT COUNT(*) FROM games WHERE player_id=$player_id")
  best_game=$($PSQL "SELECT MIN(number_guesses) FROM games WHERE player_id=$player_id")
  
  echo "Welcome back, $username! You have played $games_played games, and your best game took $best_game guesses."
fi

# counter
tries=1

# read player guess
echo "Guess the secret number between 1 and 1000:" 

# loop until the correct number is guessed
while read player_guess; do

  # validate that input is a positive integer
  if [[ ! $player_guess =~ ^[0-9]+$ ]]; then
    echo "That is not an integer, guess again:"

  # if guess is lower than target number
  elif [[ $player_guess -lt $RANDOM_NUMBER ]]; then
    echo "It's higher than that, guess again:"
    ((tries++))

  # if guess is higher than target number
  elif [[ $player_guess -gt $RANDOM_NUMBER ]]; then
    echo "It's lower than that, guess again:"
    ((tries++))
  
  # correct guess
  else
    # save game result in database
    insert_game=$($PSQL "INSERT INTO games(player_id, number_guesses) VALUES($player_id, $tries)")
    
    echo "You guessed it in $tries tries. The secret number was $RANDOM_NUMBER. Nice job!"
    exit 0
fi
done