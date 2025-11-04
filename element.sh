#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[  $1 ]]; then
  if [[ $1 =~ ^[0-9]+$ ]]; then
    FIND_ELEMENT=$($PSQL "SELECT *
    FROM elements 
    INNER JOIN properties 
    ON elements.atomic_number = properties.atomic_number 
    WHERE elements.atomic_number = $1;")
  else
   
    FIND_ELEMENT=$($PSQL "SELECT *
    FROM elements 
    INNER JOIN properties 
    ON elements.atomic_number = properties.atomic_number 
    WHERE symbol = '$1' OR name = '$1';")
  fi
 
  if [[ $FIND_ELEMENT ]]; then
    IFS="|" read ATOMIC_NUMBER SYMBOL NAME TYPE MASS MELTING BOILING <<< "$FIND_ELEMENT"

    ATOMIC_NUMBER=$(echo "$ATOMIC_NUMBER" | xargs)
    SYMBOL=$(echo "$SYMBOL" | xargs)
    NAME=$(echo "$NAME" | xargs)
    TYPE=$(echo "$TYPE" | xargs)
    MASS=$(echo "$MASS" | xargs)
    MELTING=$(echo "$MELTING" | xargs)
    BOILING=$(echo "$BOILING" | xargs)

    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
  else
      echo "I could not find that element in the database."
  fi

else
   echo "Please provide an element as an argument."
fi