#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -t --no-align -c"



MAIN_MENU(){
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi
  echo -e "\n~~~~~ MY SALON ~~~~~\n"
  echo -e "Welcome to My Salon, how can I help you?"
  SERVICES=$($PSQL "SELECT * FROM services ORDER BY service_id")
  echo "$SERVICES" | while IFS="|" read SERVICE_ID NAME
  do
    echo "$SERVICE_ID) $NAME"
  done
  read SERVICE_ID_SELECTED
  case $SERVICE_ID_SELECTED in
  1)
    BOOK_APPOINTMENT
    ;;
  2)
    BOOK_APPOINTMENT
    ;;
  3)
    BOOK_APPOINTMENT
    ;;
  4)
    BOOK_APPOINTMENT
    ;;
  5)
    BOOK_APPOINTMENT
    ;;
  *)
    MAIN_MENU "I could not find that service. What would you like today?"
    ;;
    esac
}


BOOK_APPOINTMENT(){
  # customer phone
  echo -e "\nWhat's your phone number?'\n"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL "SELECT phone FROM customers WHERE phone='$CUSTOMER_PHONE'")
  
  # if don't have
  if [[ -z $CUSTOMER_ID ]]
  then
    # customer name
    echo -e "I don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME
    $PSQL "INSERT INTO customers(name,phone) VALUES ('$CUSTOMER_NAME','$CUSTOMER_PHONE')"
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")
  fi
  # take appointment time
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")
  echo -e "\nWhat time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
  read SERVICE_TIME
  $PSQL "INSERT INTO appointments(customer_id,service_id,time) VALUES ($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')"
  echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
}

MAIN_MENU
