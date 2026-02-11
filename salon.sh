#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=salon --tuples-only -c"
#$PSQL "TRUNCATE appointments, customers RESTART IDENTITY"
MAIN_MENU() {
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi
  #get service_id
  services=$($PSQL  "SELECT service_id, name FROM services")
  echo "$services" | while IFS='|' read service_id name
  do
  service_id=$(echo "$service_id" | xargs)
  name=$(echo "$name" | xargs)
  echo "${service_id}) ${name}"
  done
}
  while true
  do
  MAIN_MENU
  echo -e "Please Enter a service_id"
  read SERVICE_ID_SELECTED
  if 
  [[ ! $SERVICE_ID_SELECTED =~ ^[0-9]+$ ]]
  then 
  echo -e "Please Enter A Number"
  continue
  fi
  SERVICE_NAME=$($PSQL  "SELECT name from services WHERE service_id = $SERVICE_ID_SELECTED")
  SERVICE_NAME=$(echo "$SERVICE_NAME" | xargs)
  if [[ -z $SERVICE_NAME ]]
  then
  echo hi
  continue
  fi
      SERVICE_SELECTION=$SERVICE_ID_SELECTED
      SERVICE_NAME_SELECTED=$SERVICE_NAME
      break
  
done
echo -e "\nPlease Enter A Phone Number"
read CUSTOMER_PHONE
#get the customer name if phone already in db
CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
#if customer doesn't exist
if [[ -z $CUSTOMER_NAME ]]
then 
echo -e "\nPlease Enter Your Name"
read CUSTOMER_NAME
INSERT_CUSTOMER_INFO=$($PSQL "INSERT INTO customers(phone,name) VALUES ('$CUSTOMER_PHONE','$CUSTOMER_NAME')")
fi 

echo -e "\nPlease Enter a time"
read SERVICE_TIME
#INSERT INFO INTO APPOINMENTS
#get_customer_id
CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")
echo $SERVICE_SELECTION, $CUSTOMER_ID
INSERT_APPOINTMENT_INFO=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_SELECTION, '$SERVICE_TIME')")
if [[ $INSERT_APPOINTMENT_INFO == 'INSERT 0 1' ]]
then
echo INSERTED CUSTOMER_ID: $CUSTOMER_ID, SERVICE_ID: $SERVICE_SELECTION, TIME: $SERVICE_TIME 
echo I have put you down for a $SERVICE_NAME_SELECTED at $SERVICE_TIME, $CUSTOMER_NAME.
fi