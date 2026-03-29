#! /bin/bash

# Conexión a la base de datos
PSQL="psql --username=freecodecamp --dbname=salon --no-align --tuples-only -c"

echo -e "\n~~~~~ MY SALON ~~~~~\n"
echo -e "Welcome to My Salon, how can I help you?\n"

MAIN_MENU() {
  # Si mandamos un mensaje de error, se muestra acá
  if [[ $1 ]]
  then
    echo -e "\n$1"
  fi

  # 1. Mostrar lista de servicios
  SERVICES=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id")
  
  echo "$SERVICES" | while IFS="|" read SERVICE_ID NAME
  do
    echo "$SERVICE_ID) $NAME"
  done

  # 2. Leer SERVICE_ID_SELECTED
  read SERVICE_ID_SELECTED

  # 3. Validar si el servicio existe
  SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")

  if [[ -z $SERVICE_NAME ]]
  then
    # Si no existe, volvemos a mostrar el menú (User Story: "be shown the same list again")
    MAIN_MENU "I could not find that service. What would you like today?"
  else
    # 4. Pedir CUSTOMER_PHONE
    echo -e "\nWhat's your phone number?"
    read CUSTOMER_PHONE

    # Buscar nombre del cliente
    CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")

    # 5. Si el cliente no existe, pedir CUSTOMER_NAME e insertarlo
    if [[ -z $CUSTOMER_NAME ]]
    then
      echo -e "\nI don't have a record for that phone number, what's your name?"
      read CUSTOMER_NAME
      INSERT_CUSTOMER=$($PSQL "INSERT INTO customers(name, phone) VALUES('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")
    fi

    # 6. Pedir SERVICE_TIME
    # Usamos sed para limpiar espacios que a veces devuelve PSQL
    CLEAN_NAME=$(echo $CUSTOMER_NAME | sed -r 's/^ *| *$//g')
    CLEAN_SERVICE=$(echo $SERVICE_NAME | sed -r 's/^ *| *$//g')
    
    echo -e "\nWhat time would you like your $CLEAN_SERVICE, $CLEAN_NAME?"
    read SERVICE_TIME

    # 7. Obtener customer_id para el turno
    CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'")

    # 8. Insertar el turno en la tabla appointments
    INSERT_APP=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$SERVICE_TIME')")

    # 9. Mensaje final de éxito
    echo -e "\nI have put you down for a $CLEAN_SERVICE at $SERVICE_TIME, $CLEAN_NAME."
  fi
}

# Ejecutar la función principal
MAIN_MENU