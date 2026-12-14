#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"

echo -e "\n~~~Welcome customer~~~\n"

MAIN_MENU() {
 echo "Which type of service, do you wanna get:"
 echo -e "\n1) car\n2) bike\n3) Oil"
 read SERVICE_ID_SELECTED

 case $SERVICE_ID_SELECTED in
   1) WASH_CAR ;;
   2) WASH_BIKE ;;
   3) OIL_CHANGE ;;
   4) EXIT ;;
   *) MAIN_MENU "That's not a option" ;;
  esac
}

WASH_CAR() {
  echo -e "\nWhat's your phone number?"
  read CUSTOMER_PHONE

  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE';" | xargs)

  if [[ -z $CUSTOMER_ID ]]
  then
    echo -e "\nWhat's your name?"
    read CUSTOMER_NAME

    $PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE');" > /dev/null
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE';" | xargs)
  else
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE';" | xargs)
  fi

  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED;" | xargs)

  echo -e "\nWhat time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
  read SERVICE_TIME

  $PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME');" > /dev/null

  echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."

}
WASH_BIKE() {
 echo "What's your phone number?"
  read CUSTOMER_PHONE
  CUSTOMER_ID=$($PSQL"select customer_id from customers where phone = ('$CUSTOMER_PHONE')")
  if [[ -z $CUSTOMER_ID ]]
  then
    echo "What's your name?"
    read CUSTOMER_NAME
    INSERT_NAME=$($PSQL"INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE');")
    echo -e "Hello $CUSTOMER_NAME"
    CUSTOMER_ID=$($PSQL"select customer_id from customers where phone = ('$CUSTOMER_PHONE')")
    else
    CUSTOMER_NAME_SELECT=$($PSQL "SELECT name from customers where phone = ('$CUSTOMER_PHONE')")
    echo -e "Hello $CUSTOMER_NAME_SELECT"
  fi
  echo "in wich time do you want wash your bike? HH:MM"
  read SERVICE_TIME
  if [[ $SERVICE_TIME =~ ^([01][0-9]|2[0-3]):[0-5][0-9]$  ]]; then
  INSERT_SERVICE=$($PSQL "INSERT into appointments(service_id, customer_id, time) VALUES($SERVICE_ID_SELECTED,$CUSTOMER_ID,'$SERVICE_TIME')")
  echo "I have put you down for a bike at $SERVICE_TIME, $CUSTOMER_NAME_SELECT."
  else
  echo "Usa el formato HH/MM"
  fi
}

OIL_CHANGE() {
 echo "2"
}

EXIT(){
  echo '3'
}

MAIN_MENU
