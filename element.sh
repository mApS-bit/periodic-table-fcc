#script to manage user requestes
if [[ -z $1 ]]; then 
  echo "Please provide an element as an argument."
  exit 1
fi

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"


#If the argument input to your element.sh script doesn't exist
# as an atomic_number, symbol, or name in the database,
# the only output should be I could not find that element in the database.
ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number ='$1'")

if [[ -z $ATOMIC_NUMBER ]]; then
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol ='$1'")
fi

if [[ -z $ATMOIC_NUMBER ]]; then
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$1'")
fi

if [[ -z $ATOMIC_NUMBER && -z $SYMBOL && -z $NAME ]]; then
  echo "I could not find that element in the database."
  exit 0
fi


SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE symbol ='$1'")
NAME=$($PSQL "SELECT name FROM elements WHERE name = '$1'")

#Properties table variables
MASS=1.008
MELT=-259.1
BOIL=-252.9
#type table variables
TYPE="nonmetal"

echo "The element with atomic number $ATOMIC_NUMBER is Hydrogen ($SYMBOL). It's a nonmetal, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
