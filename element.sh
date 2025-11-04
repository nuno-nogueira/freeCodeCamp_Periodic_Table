#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check if there is an argument
if [[ $1 ]]; then

  # Check if the argument is an int
  if [[ $1 =~ ^[0-9]+$ ]]; then
    QUERY="SELECT e.atomic_number, e.symbol, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
           FROM elements e
           JOIN properties p ON e.atomic_number = p.atomic_number
           JOIN types t ON p.type_id = t.type_id
           WHERE e.atomic_number = $1;"

  # If not, its considered a string
  else
    QUERY="SELECT e.atomic_number, e.symbol, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
           FROM elements e
           JOIN properties p ON e.atomic_number = p.atomic_number
           JOIN types t ON p.type_id = t.type_id
           WHERE e.symbol = '$1' OR e.name = '$1';"
  fi


  RESULT=$($PSQL "$QUERY")

  # If there is a result
  if [[ -z $RESULT ]]; then
    echo "I could not find that element in the database."
    exit
  fi

  # Format variable names based on the result of the SELECT query
  IFS="|" read ATOMIC_NUMBER SYMBOL NAME TYPE MASS MELTING BOILING <<< "$RESULT"

  # Remove spaces from each variable
  ATOMIC_NUMBER=$(echo $ATOMIC_NUMBER)
  SYMBOL=$(echo $SYMBOL)
  NAME=$(echo $NAME)
  TYPE=$(echo $TYPE)
  MASS=$(echo $MASS)
  MELTING=$(echo $MELTING)
  BOILING=$(echo $BOILING)

  # Final output
  echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
else
  echo "Please provide an element as an argument."
fi
