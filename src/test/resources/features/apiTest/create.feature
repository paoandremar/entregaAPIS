@Creacion
Feature:Prueba creacion de TC Visa y Master

  Scenario Outline: Crear TC Persona Natural con logo ciclo
    Given crear TC con <logo> desde el canal "<canal>", tipo de dcto "<typeId>", numero documento <participantId>, Primer nombre "<name>", Apellido "<lastOne>", franquicia "<productId>", PCT "<pctCode>", ciclo de facturacion <cycle>, monto tarjeta <amount>, NombreCRM "<crmName>"
    When Ingresar datos en el  servicio addInstantCCRequest
    Then se visualiza el StatusDesc con la descripcion "<statusDesc>"
    And Valido que la respuesta del servicio obtenga <statusServer>

    Examples:
      | canal | typeId | participantId | name     | lastOne   | productId | pctCode | cycle | amount     | crmName          | logo | statusDesc                                 | statusServer |
      | PB    | 01     | 3651884       | YECID    | GUTIERREZ | V1        | C07     | 5     | 39000000   | YECID GUTIERREZ  | 400  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 1012786522    | MARINA   | MARTINEZ  | VS        | S01     | 31    | 100000000  | MARINA MARTINEZ  | 407  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 1012786543    | LUCIA    | WILCHES   | VJ        | I01     | 5     | 100000000  | LUCIA WILCHES    | 414  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 1018789065    | TATIANA  | MARTINEZ  | V1        | B01     | 15    | 12000000   | TATIANA MARTINEZ | 415  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52739076      | ANDREA   | ARDILA    | V2        | GL0     | 25    | 60000000   | ANDREA ARDILA    | 430  | Transacción Exitosa                        | 200          |
#      | PB    | 02     | 9617207       | ANDREA   | ARDILA    | VP        | P03     | 5     | 200000000  | ANDREA ARDILA    | 450  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 1012786542    | PETRONIA | MENDEZ    | VP        | P33     | 15    | 19999999   | PETRONIA MENDEZ  | 451  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 1012786501    | SARA     | GUZMAN    | V2        | SA1     | 18    | 9999999    | SARA GUZMAN      | 483  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 1012496320    | MANUEL   | RUBIO     | VP        | PL1     | 25    | 24999999   | MANUEL RUBIO     | 490  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 1024369520    | RODRIGO  | PEREZ     | V2        | GL0     | 31    | 14999999   | RODRIGO PEREZ    | 491  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 79365410      | CAMILO   | MESA      | VS        | SL1     | 5     | 50000000   | CAMILO MESA      | 492  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 72630148      | GABRIEL  | MARTINEZ  | M1        | C07     | 18    | 50000000   | GABRIEL MARTINEZ | 602  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 76390148      | FELIPE   | RUBIO     | M1        | JO1     | 31    | 4000000    | FELIPE RUBIO     | 604  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 53489621      | MARTIN   | CACERES   | M1        | MV3     | 5     | 5000000    | MARTIN CACERES   | 605  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52149621      | JOSE     | FLOREZ    | M1        | M03     | 15    | 5000000    | JOSE FLOREZ      | 606  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 7993015       | ANTONIO  | FLOREZ    | M1        | B02     | 18    | 8000000    | ANTONIO FLOREZ   | 607  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 1018369521    | ANTONIO  | LOPEZ     | M2        | G17     | 25    | 78000000   | ANTONIO LOPEZ    | 630  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 28964512      | MARIA    | CORREDOR  | M2        | MV2     | 31    | 12000000   | MARIA CORREDOR   | 631  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52753440      | FERNANDA | RIAÑO     | MM        | P07     | 18    | 80000000   | FERNANDA RIAÑO   | 650  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52753441      | WALTER   | MONTAÑA   | MM        | M10     | 25    | 21000000   | WALTER MONTAÑA   | 651  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52753442      | JHON     | CARDENAS  | UQ        | S01     | 31    | 100000000  | JHON CARDENAS    | 710  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52753443      | FREDY    | CARDENAS  | UQ        | S10     | 18    | 100000000  | FREDY CARDENAS   | 711  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52753444      | AURA     | MENESES   | M1        | C26     | 25    | 3499999    | AURA MENESES     | 616  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52753445      | FELIPE   | MENESES   | M2        | G14     | 31    | 10000000   | FELIPE MENESES   | 617  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 52753446      | ANDREY   | LOPEZ     | V2        | GL0     | 25    | 60000000   | ANDREY LOPEZ     | 430  | Transacción Exitosa                        | 200          |
#      | PB    | 01     | 3651884       | YECID    | GUTIERREZ | VA        | V03     | 05    | 850000000  | YECID GUTIERREZ  | 503  | Logo no corresponde a un producto personal | 200          |
#      | PB    | 01     | 3651884       | YECID    | GUTIERREZ | VA        | V03     | 05    | 850000000  | YECID GUTIERREZ  | 780  | Datos de Entrada Invalidos                 | 200          |
#      | PB    | 01     | 3651884       | YECID    | GUTIERREZ | VP        | 999     | 05    | 1950000000 | YECID GUTIERREZ  | 490  | PCT ENTRY DOES NOT EXIST                   | 200          |
#      | SMP   | 01     | 3651884       | YECID    | GUTIERREZ | VA        | V03     | 05    | 850000000  | YECID GUTIERREZ  | 503  | Logo no corresponde a un producto personal | 200          |
#      | SMP   | 01     | 3651884       | YECID    | GUTIERREZ | VA        | V03     | 05    | 850000000  | YECID GUTIERREZ  | 780  | Datos de Entrada Invalidos                 | 200          |
#      | SMP   | 01     | 3651884       | YECID    | GUTIERREZ | VP        | 999     | 05    | 1950000000 | YECID GUTIERREZ  | 490  | PCT ENTRY DOES NOT EXIST                   | 200          |