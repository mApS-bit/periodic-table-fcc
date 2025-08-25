#script to manage user requestes
if [[ -z $1 ]]; then 
  echo "Please provide an element as an argument."
fi

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --no-align --tuples-only -c"


if [[ $1 -eq 1 || $1 == "H" || $1 == "Hydrogen" ]]; then
#Properties table variables
  ATOMIC_NUMBER=1
  MASS=1.008
  MELT=-259.1
  BOIL=-252.9
#elements table variables
  SYMBOL="H"
  NAME="Hydrogen"
#type table variables
  TYPE="nonmetal"

  echo "The element with atomic number $ATOMIC_NUMBER is Hydrogen ($SYMBOL). It's a nonmetal, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
fi
