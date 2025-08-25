#!/bin/bash
#script to manage user requestes
if [[ -z $1 ]]; then 
  echo "Please provide an element as an argument."
  exit 0
fi

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"


#If the argument input to your element.sh script doesn't exist
# as an atomic_number, symbol, or name in the database,
# the only output should be I could not find that element in the database.
ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number =$1")

if [[ -z $ATOMIC_NUMBER ]]; then
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol ='$1'")
fi

if [[ -z $ATOMIC_NUMBER ]]; then
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$1'")
fi

#echo "Here is $ATOMIC_NUMBER"

if [[ -z $ATOMIC_NUMBER  ]]; then
  echo "I could not find that element in the database."
  exit 0
fi


INFO=$($PSQL "
  SELECT e.atomic_number, e.symbol, e.name, p.atomic_mass, t.type, p.melting_point_celsius, p.boiling_point_celsius
  FROM elements e
  INNER JOIN properties p USING(atomic_number)
  INNER JOIN types t USING(type_id)
  WHERE e.atomic_number=$ATOMIC_NUMBER
")

# Separar resultados en variables (IFS = separador)
IFS="|" read ATOMIC_NUMBER SYMBOL NAME MASS TYPE MELT BOIL <<< "$INFO"

echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a nonmetal, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
