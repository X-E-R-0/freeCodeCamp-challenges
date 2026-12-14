#! /bin/bash

PSQL="psql -U freecodecamp --dbname=salon -t --no-align -c"

echo -e "\n\n~~~~~ Welcome to Chaman Salon ~~~~~\n\n"

MAIN_MENU() {
  if [[ $1 ]]
  then
    echo -e "\n$1\n"
  fi
  echo -e "Our Services:"
  echo "$($PSQL "SELECT * FROM services")" | while IFS='|' read SERVICE_ID NAME PRICE
  do
    echo "$SERVICE_ID) $NAME: \$$PRICE"
  done

  echo -e "\nq) Exit"

  echo -e "\nMay I know your choice:"
  read SERVICE_ID_SELECTED
  if [[ ! $SERVICE_ID_SELECTED =~ ^[0-9]+$ ]]
  then
    if [[ $SERVICE_ID_SELECTED = q ]]
    then
      echo -e "\nVist us again :)"
    else
      MAIN_MENU "Please enter a valid choice!"
    fi
  else
    SERVICE="$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")"
    if [[ -z $SERVICE ]]
    then
      MAIN_MENU "No service available of your choice. Please choose again!"
    else
      echo -e "\nPlease enter your phone number to book an appointment:"
      read CUSTOMER_PHONE
      CUSTOMER_NAME="$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")"
      if [[ -z $CUSTOMER_NAME ]]
      then
        echo -e "\nWe don't have a record for that phone number, what's your name:"
        read CUSTOMER_NAME
        INSERT_NEW_CUSTOMER="$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")"
      fi
      CUSTOMER_ID="$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")"
      echo -e "\nYour preffered time slot for your $SERVICE, $CUSTOMER_NAME:"
      read SERVICE_TIME
      BOOK_APOPOINTMENT="$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")"
      echo -e "\nI have put you down for a $SERVICE at $SERVICE_TIME, $CUSTOMER_NAME."
    fi
  fi
}

MAIN_MENU