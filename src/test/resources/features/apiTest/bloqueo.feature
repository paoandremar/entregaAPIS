@Bloqueo
Feature:Prueba bloqueo TC personal y Comercial

  Scenario Outline: Realizar bloqueo temporal a TC Personal
    Given bloquear TC con <logo> desde el canal "<canal>" producto "<product>", tipo de dcto "<typeId>", numeroDcto <participantId>, numero TC "<productId>", BIN <bin>, ultimos cuatro TC <fourtc>, descripcion del bloqueo "<descrip>", bloqueo "<bloqueo>"
    When Ingresar datos en el  servicio CreditCardBlockPreventiveManagement operacion modCCBlockPreventiveBank
    Then se visualiza el siguiente StatusDesc con la descripcion "<statusDesc>"
    And verificar el status del servicio "<statusCode>"
    And Valido que la respuesta del servicio tenga <statusServer>

    Examples:
      | canal | product  | logo | typeId | participantId | productId        | bin    | fourtc | descrip            | bloqueo | statusDesc                                                               | statusCode | statusServer |
      | smp   | personal | 440  | 01     | 19801115      | 4010960009035630 | 401096 | 5630   | PREVENTIVO BANCO   | U       | Fallas Tecnicas nos impiden procesar la Transaccion                      | 100        | 500          |
      | SMP   | personal | 474  | 04     | 9905110142    | 4864120063213196 | 486412 | 3196   | PREVENTIVO BANCO   | U       | CLIENTE O CUENTA O TARJETA NO EXISTE, VALIDE DATOS                       | 1050       | 200          |
      | SMP   | personal | 451  | 01     | 807940088     | 4037220001935256 | 403722 | 5256   | PREVENTIVO BANCO   | U       | LA SOLICITUD NO PUEDE SER PORCESADA, LA TARJETA DE CREDITO ESTA INACTIVA | 13         | 200          |
      | SMP   | personal | 980  | 01     | 2000371       | 8506680000059774 | 850668 | 9774   | PREVENTIVO OFICINA | P       | Numero de tarjeta / cuenta no se encuentra                               | VPL5SCI05S | 200          |
      | SMP   | personal | 400  | 01     | 3651884       | 4506686804980925 | 450668 | 0925   | PREVENTIVO BANCO   | F       | Numero de tarjeta / cuenta no se encuentra                               | VPL5SCI05S | 200          |
#      | SMP   | personal | 400  | 02     | 324014        | 4506680000059774 | 450668 | 9774   | CASTIGADA              | Z       | Tiempo de espera para la respuesta superado                              | 300        | 500          |
#      | SMP   | personal | 607  | 02     | 202101        | 5438620482009343 | 543862 | 9343   | CANCELATORIOS PRODUCTO | Y       | Tiempo de espera para la respuesta superado                              | 300        | 500          |
#      | SMP   | personal | 400  | 01     | 45474         | 4010960009963914 | 401096 | 3914   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 442  | 03     | 8604672169    | 4506689483618113 | 450668 | 8113   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 405  | 01     | 80785611      | 4506689465139112 | 450668 | 9112   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 406  | 01     | 1200000056    | 4260459469697796 | 426045 | 7796   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 407  | 02     | 202983        | 4657700003775171 | 465770 | 5171   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 453  | 03     | 8604641221    | 4037220010032335 | 403722 | 2335   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 474  | 03     | 8604653870    | 4864120044651589 | 486412 | 1589   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 486  | 03     | 9200018165    | 4302740019370533 | 430274 | 0533   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 491  | 01     | 63354827      | 4595050007900937 | 459505 | 0937   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 491  | 01     | 52713566      | 4595050580923587 | 459505 | 3587   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 430  | 05     | 2003963       | 4599187080066925 | 459918 | 6925   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 430  | 05     | 303312        | 4599180018702174 | 459918 | 2174   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 430  | 02     | 152994        | 4599180002201456 | 459918 | 1456   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 617  | 02     | 204939        | 5201370035416976 | 520137 | 6976   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 617  | 01     | 289733        | 5201370037478248 | 520137 | 8248   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 620  | 01     | 80788971      | 5203540010021359 | 520135 | 1359   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 600  | 01     | 80802165      | 5128048498855902 | 512804 | 5902   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 751  | 01     | 80802165      | 5528650825180353 | 552865 | 0353   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 751  | 05     | 300159        | 5528650044975880 | 552865 | 5880   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 472  | 05     | 3025500       | 4865140001791565 | 486514 | 1565   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 476  | 05     | 2003016       | 4864120109832645 | 486514 | 2645   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 482  | 05     | 2003611       | 4931100010885386 | 439110 | 5386   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 490  | 01     | 1011458791    | 4595040269951694 | 459504 | 1694   | PREVENTIVO OFICINA     | P       | Transaccion Exitosa                                                      | 0          | 200          |
#      | SMP   | personal | 482  | 01     | 32789166      | 4931100019978034 | 493110 | 8034   | PREVENTIVO BANCO       | U       | Transaccion Exitosa                                                      | 0          | 200          |