"! Pedido de venda simples (projeto de estudo em ABAP Cloud)
CLASS zcl_pedido_venda DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

    TYPES ty_valor TYPE p LENGTH 9 DECIMALS 2.

    "! Adiciona um item. Retorna falso se os dados forem inválidos.
    METHODS adicionar_item
      IMPORTING produto       TYPE string
                quantidade    TYPE i
                preco         TYPE ty_valor
      RETURNING VALUE(aceito) TYPE abap_bool.

    METHODS subtotal
      RETURNING VALUE(resultado) TYPE ty_valor.

    "! Total com 10% de desconto a partir de 1000,00
    METHODS total
      RETURNING VALUE(resultado) TYPE ty_valor.

  PRIVATE SECTION.
    TYPES: BEGIN OF ty_item,
             produto    TYPE string,
             quantidade TYPE i,
             preco      TYPE ty_valor,
           END OF ty_item.

    DATA itens TYPE STANDARD TABLE OF ty_item WITH EMPTY KEY.
ENDCLASS.


CLASS zcl_pedido_venda IMPLEMENTATION.

  METHOD adicionar_item.
    IF produto IS INITIAL OR quantidade <= 0 OR preco <= 0.
      aceito = abap_false.
      RETURN.
    ENDIF.

    APPEND VALUE #( produto = produto quantidade = quantidade preco = preco ) TO itens.
    aceito = abap_true.
  ENDMETHOD.


  METHOD subtotal.
    LOOP AT itens INTO DATA(item).
      resultado = resultado + item-quantidade * item-preco.
    ENDLOOP.
  ENDMETHOD.


  METHOD total.
    resultado = subtotal( ).

    IF resultado >= 1000.
      resultado = resultado * '0.90'.
    ENDIF.
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
    adicionar_item( produto = `Notebook` quantidade = 1 preco = '3500.00' ).
    adicionar_item( produto = `Mouse` quantidade = 2 preco = '80.00' ).

    LOOP AT itens INTO DATA(item).
      out->write( |{ item-produto }: { item-quantidade } x { item-preco }| ).
    ENDLOOP.

    out->write( |Subtotal: { subtotal( ) }| ).
    out->write( |Total com desconto: { total( ) }| ).

    IF adicionar_item( produto = `Teclado` quantidade = 0 preco = '150.00' ) = abap_false.
      out->write( `Item recusado: quantidade ou preço inválido.` ).
    ENDIF.
  ENDMETHOD.

ENDCLASS.
