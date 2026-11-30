#!/bin/bash

randomNumber=$(( RANDOM % 1000 +1 ))
echo $randomNumber

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -q -c"


echo -e "\nEnter your username:"
read USERNAME

CUSTOMER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME'")
#if username exists
if [[ -z $CUSTOMER_ID ]]
then
  #if username doesnt exist
  echo -e "\nWelcome, $USERNAME! It looks like this is your first time here."
  $PSQL "INSERT INTO users(username, games_played) VALUES ('$USERNAME', 0)"
   #get username, games played, and best game from database with scripst 
else
  GAME_INFO=$($PSQL "SELECT username, games_played, best_game FROM users WHERE username = '$USERNAME'")
  IFS="|" read -r username games_played best_game <<< "$GAME_INFO"
 echo "Welcome back, $username! You have played $games_played games, and your best game took $best_game guesses."
fi

echo -e "\nGuess the secret number between 1 and 1000:"

NUMBER_OF_GUESSES=0
read GUESS


while [[ $GUESS != $randomNumber ]]
  do
    if [[ ! $GUESS =~ ^[0-9]+$ ]]
      then
        echo "That is not an integer, guess again:"
        read GUESS
        continue
    fi
    ((NUMBER_OF_GUESSES++))

    if [[ $GUESS -gt $randomNumber ]]
     then 
      echo -e "\nIt's lower than that, guess again:"
    fi
  
    if [[ $GUESS -lt $randomNumber ]]
    then
      echo -e "\nIt's higher than that, guess again:"
    fi
  
  read GUESS
  
done
((NUMBER_OF_GUESSES++)) 

if [[ $GUESS = $randomNumber ]]
then
  echo "You guessed it in $NUMBER_OF_GUESSES tries. The secret number was $randomNumber. Nice job!"
fi
#update totals

$PSQL "UPDATE users SET games_played = games_played + 1 WHERE username = '$USERNAME'"

if [[ -z $best_game ]]
then 
  $PSQL "UPDATE users SET best_game = $NUMBER_OF_GUESSES WHERE username = '$USERNAME'"
elif [[ $NUMBER_OF_GUESSES -lt $best_game ]]
then
  $PSQL "UPDATE users SET best_game = $NUMBER_OF_GUESSES WHERE username = '$USERNAME'"
fi