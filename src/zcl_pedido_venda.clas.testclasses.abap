CLASS ltc_pedido_venda DEFINITION FINAL FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    DATA pedido TYPE REF TO zcl_pedido_venda.

    METHODS setup.
    METHODS sem_desconto FOR TESTING.
    METHODS com_desconto FOR TESTING.
    METHODS recusa_quantidade_zero FOR TESTING.
ENDCLASS.


CLASS ltc_pedido_venda IMPLEMENTATION.

  METHOD setup.
    pedido = NEW #( ).
  ENDMETHOD.


  METHOD sem_desconto.
    pedido->adicionar_item( produto = `Mouse` quantidade = 2 preco = '80.00' ).

    cl_abap_unit_assert=>assert_equals(
      exp = CONV zcl_pedido_venda=>ty_valor( '160.00' )
      act = pedido->total( ) ).
  ENDMETHOD.


  METHOD com_desconto.
    pedido->adicionar_item( produto = `Monitor` quantidade = 1 preco = '1000.00' ).

    cl_abap_unit_assert=>assert_equals(
      exp = CONV zcl_pedido_venda=>ty_valor( '900.00' )
      act = pedido->total( ) ).
  ENDMETHOD.


  METHOD recusa_quantidade_zero.
    DATA(aceito) = pedido->adicionar_item( produto = `Teclado` quantidade = 0 preco = '150.00' ).

    cl_abap_unit_assert=>assert_false( aceito ).
  ENDMETHOD.

ENDCLASS.
