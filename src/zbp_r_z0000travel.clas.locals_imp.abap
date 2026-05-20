CLASS LHC_ZR_Z0000TRAVEL DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZrZ0000travel
        RESULT result,
      setInitialStatus FOR DETERMINE ON SAVE
            IMPORTING keys FOR ZrZ0000travel~setInitialStatus.
ENDCLASS.

CLASS LHC_ZR_Z0000TRAVEL IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
  METHOD setInitialStatus.

  DATA travels_upd TYPE TABLE FOR UPDATE zr_z0000travel.

  READ ENTITIES OF zr_z0000travel IN LOCAL MODE
  ENTITY zrz0000travel FIELDS ( Status )
     with CORRESPONDING #( keys )
     RESULT DATA(travels).

  LOOP AT travels ASSIGNING FIELD-SYMBOL(<travel>).
     <travel>-Status = 'N'.
  ENDLOOP.

  travels_upd = CORRESPONDING #( travels ).

  MODIFY ENTITIES OF zr_z0000travel IN LOCAL MODE
  ENTITY zrz0000travel UPDATE FIELDS ( Status )
  with travels_upd REPORTED DATA(reported_records).
  reported-zrz0000travel = CORRESPONDING #( reported_records-zrz0000travel ).

*** 2 Variante

*   READ ENTITIES OF zr_z0000travel IN LOCAL MODE
*     ENTITY zrz0000travel FIELDS ( Status )
*      with CORRESPONDING #( keys )
*      RESULT DATA(travels).
*
*    LOOP AT travels INTO DATA(travel).
*
*    MODIFY ENTITIES OF zr_z0000travel IN LOCAL MODE
*       ENTITY ZrZ0000travel
*       UPDATE FIELDS ( Status )
*       WITH VALUE #( (
*                 %tky = travel-%tky
*                 status = 'N' ) ).
*
*     ENDLOOP.

  ENDMETHOD.

ENDCLASS.
