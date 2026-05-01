#! /bin/bash
PSQL="psql -X --username=freecodecamp --dbname=salon --tuples-only -c"


MAIN_MENU (){
 AVAILABLE_SERVICE=$($PSQL "select service_id, name from  services")


#if no bikes available
if [[ -z $AVAILABLE_SERVICE ]]
then
  # send to main menu
  MAIN_MENU "Sorry, we don't have any services available right now."
else
  # display available bikes
  #echo -e "\nHere are the bikes we have available:"
  echo "$AVAILABLE_SERVICE" | while read SERVICE_ID BAR NAME
    do
      echo "$SERVICE_ID) $NAME"
    done
  fi

  echo "Select Service ID"
  read SERVICE_ID_SELECTED
  
  SELECTED_SERVICE=$($PSQL "select name from  services WHERE SERVICE_ID = $SERVICE_ID_SELECTED   ")
  #echo "Debug: Hasil query adalah '$SELECTED_SERVICE' dengan service id : $SERVICE_ID_SELECTED" # Cek apakah ada isinya atau cuma spasi

  if [[ -z $SELECTED_SERVICE ]]
  then
    # send to main menu
    MAIN_MENU "Sorry, we don't have that services available right now."
  else
    # display available bikes
    #echo -e "\nHere are the bikes we have available:"
  #  echo "$AVAILABLE_SERVICE" | while read SERVICE_ID BAR NAME
  #    do
  #      echo "$SERVICE_ID) $NAME"
  #    done
    echo "$SELECTED_SERVICE"

  echo "Input CUSTOMER_PHONE"
  read CUSTOMER_PHONE
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")
    
        #if customer doesn't exist        
        if [[ -z $CUSTOMER_NAME ]]
        then

          #get new customer name
          echo -e "\nWhat's your name?"
          read CUSTOMER_NAME

          #insert new customer
          INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO  customers(phone, name) values('$CUSTOMER_PHONE', '$CUSTOMER_NAME')")
    
        fi

        echo "Input SERVICE_TIME:"
        read SERVICE_TIME
      
  CUSTOMER_ID=$($PSQL "SELECT CUSTOMER_ID FROM customers WHERE phone = '$CUSTOMER_PHONE'")
      echo "Selected CUSTOMER_ID: $CUSTOMER_ID"

          #insert new appointment
          INSERT_APPOINTMENT_RESULT=$($PSQL "INSERT INTO  appointments(customer_id, service_id, time) values($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")
    
    echo "I have put you down for a $SELECTED_SERVICE at $SERVICE_TIME, $CUSTOMER_NAME."



  fi
}


MAIN_MENU