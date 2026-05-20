CLASS zcl_0000_passenger_flight DEFINITION
  PUBLIC
  INHERITING FROM zcl_0000_flight
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS constructor
      IMPORTING
        i_carrier_id    TYPE /dmo/carrier_id
        i_connection_id TYPE /dmo/connection_id
        i_plane_type    TYPE /dmo/plane_type_id
      RAISING
        cx_abap_invalid_value.

  PROTECTED SECTION.
  PRIVATE SECTION.

  DATA seats_max TYPE /dmo/plane_seats_max.

ENDCLASS.



CLASS zcl_0000_passenger_flight IMPLEMENTATION.
  METHOD constructor.

    super->constructor( i_carrier_id = i_carrier_id i_connection_id = i_connection_id i_plane_type = i_plane_type ).

    SELECT SINGLE FROM zpassenger_max FIELDS MaximumSeats where PlaneTypeId = @i_plane_type
        INTO @seats_max.

    IF sy-subrc <> 0.
    RAISe EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.

  ENDMETHOD.

ENDCLASS.
