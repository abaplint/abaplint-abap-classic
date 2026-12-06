* TS: src/abap/1_lexer/lexer_stream.ts:4:1 LexerStream
CLASS zcl_lnt_lexer_stream DEFINITION PUBLIC CREATE PUBLIC.
  PUBLIC SECTION.
    DATA zlnt_record_delet_0597644d88b4 TYPE HASHED TABLE OF string WITH UNIQUE KEY table_line.
    DATA raw TYPE string.
    DATA offset TYPE i.
    DATA row TYPE f.
    DATA col TYPE f.
    METHODS constructor IMPORTING i_raw TYPE string.
    METHODS advance RETURNING VALUE(result) TYPE abap_bool.
    METHODS get_col RETURNING VALUE(result) TYPE f.
    METHODS get_row RETURNING VALUE(result) TYPE f.
    METHODS prev_char RETURNING VALUE(result) TYPE f.
    METHODS prev_prev_char RETURNING VALUE(result) TYPE f.
    METHODS current_char RETURNING VALUE(result) TYPE f.
    METHODS next_char RETURNING VALUE(result) TYPE f.
    METHODS next_next_char RETURNING VALUE(result) TYPE f.
    METHODS char_code_at IMPORTING i_o TYPE f RETURNING VALUE(result) TYPE f.
    METHODS get_raw RETURNING VALUE(result) TYPE string.
    METHODS get_offset RETURNING VALUE(result) TYPE f.
    INTERFACES zlnt_runtime_desc_e5fe811e0f42.
    METHODS zlnt_builtin_clas_3f891b097658 RETURNING VALUE(result) TYPE REF TO zlnt_runtime_clas_a39833db3295.
    METHODS zlnt_builtin_nati_72359f490bf2 RETURNING VALUE(result) TYPE REF TO zlnt_runtime_clas_a39833db3295.
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-DATA zlnt_builtin_code_bed0e68a96ec TYPE REF TO cl_abap_conv_out_ce.
ENDCLASS.
CLASS zcl_lnt_lexer_stream IMPLEMENTATION.
  METHOD constructor.
    DATA(t1) = i_raw.
    me->offset = -1.
    DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `offset`.
    me->raw = t1.
    DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `raw`.
    me->row = 0.
    DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `row`.
    me->col = 0.
    DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `col`.
  ENDMETHOD.

  METHOD advance.
    DATA(t2) = VALUE i( ).
    DATA(t3) = VALUE f( ).
    IF xsdbool( me->offset < 0 ) = abap_true.
      DATA t7 TYPE f.
      t7 = zcl_lnt_lexer_stream_module=>nl.
      t3 = t7.
    ELSE.
      DATA(t9) = VALUE f( ).
      IF xsdbool( me->offset >= strlen( me->raw ) ) = abap_true.
        DATA t15 TYPE f.
        t15 = zcl_lnt_lexer_stream_module=>eof.
        t9 = t15.
      ELSE.
        DATA(t17) = VALUE f( ).
        DATA(t18) = VALUE i( ).
        DATA(t19) = me->raw.
        DATA(t20) = me->offset.
        DATA(t21) = strlen( t19 ).
        IF t20 < 0 OR t20 >= t21.
          RAISE EXCEPTION TYPE cx_sy_range_out_of_bounds.
        ENDIF.
        DATA(t22) = CONV string( t19+t20(1) ).
        DATA t23 TYPE c LENGTH 1.
        DATA(t24) = VALUE xstring( ).
        DATA t25 TYPE x LENGTH 1.
        DATA t26 TYPE x LENGTH 1.
        DATA(t27) = VALUE i( ).
        t23 = t22.
        t18 = cl_abap_conv_out_ce=>uccpi( t23 ).
        IF t18 >= 255.
          IF zlnt_builtin_code_bed0e68a96ec IS NOT BOUND.
            zlnt_builtin_code_bed0e68a96ec = cl_abap_conv_out_ce=>create( encoding = '4103' ).
          ENDIF.
          zlnt_builtin_code_bed0e68a96ec->convert( EXPORTING data = t22 IMPORTING buffer = t24 ).
          t25 = t24(1).
          t26 = t24+1(1).
          t18 = t25.
          t27 = t26.
          t18 = t18 + t27 * 256.
        ENDIF.
        t17 = t18.
        t9 = t17.
      ENDIF.
      t3 = t9.
    ENDIF.
    t2 = t3.
    DATA(t28) = zcl_lnt_lexer_stream_module=>nl.
    IF xsdbool( t2 = t28 ) = abap_true.
      me->col = 1.
      DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `col`.
      DATA(t32) = CONV f( 1 ).
      me->row = me->row + t32.
      DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `row`.
    ENDIF.
    IF xsdbool( me->offset = strlen( me->raw ) ) = abap_true.
      DATA(t40) = CONV f( 1 ).
      me->col = me->col - t40.
      DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `col`.
      result = abap_false.
      RETURN.
    ENDIF.
    DATA(t44) = CONV f( 1 ).
    me->col = me->col + t44.
    DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `col`.
    DATA(t47) = 1.
    me->offset = me->offset + t47.
    DELETE me->zlnt_record_delet_0597644d88b4 WHERE table_line = `offset`.
    result = abap_true.

  ENDMETHOD.

  METHOD get_col.
    result = me->col.

  ENDMETHOD.

  METHOD get_row.
    result = me->row.

  ENDMETHOD.

  METHOD prev_char.
    DATA t1 TYPE i.
    DATA(t4) = 1.
    t1 = me->offset - t4.
    IF xsdbool( t1 < 0 ) = abap_true.
      DATA t8 TYPE f.
      t8 = zcl_lnt_lexer_stream_module=>eof.
      result = t8.
      RETURN.
    ENDIF.
    DATA(t10) = VALUE f( ).
    DATA(t11) = VALUE i( ).
    DATA(t12) = me->raw.
    DATA(t14) = strlen( t12 ).
    IF t1 < 0 OR t1 >= t14.
      RAISE EXCEPTION TYPE cx_sy_range_out_of_bounds.
    ENDIF.
    DATA(t15) = CONV string( t12+t1(1) ).
    DATA t16 TYPE c LENGTH 1.
    DATA(t17) = VALUE xstring( ).
    DATA t18 TYPE x LENGTH 1.
    DATA t19 TYPE x LENGTH 1.
    DATA(t20) = VALUE i( ).
    t16 = t15.
    t11 = cl_abap_conv_out_ce=>uccpi( t16 ).
    IF t11 >= 255.
      IF zlnt_builtin_code_bed0e68a96ec IS NOT BOUND.
        zlnt_builtin_code_bed0e68a96ec = cl_abap_conv_out_ce=>create( encoding = '4103' ).
      ENDIF.
      zlnt_builtin_code_bed0e68a96ec->convert( EXPORTING data = t15 IMPORTING buffer = t17 ).
      t18 = t17(1).
      t19 = t17+1(1).
      t11 = t18.
      t20 = t19.
      t11 = t11 + t20 * 256.
    ENDIF.
    t10 = t11.
    result = t10.

  ENDMETHOD.

  METHOD prev_prev_char.
    DATA t1 TYPE i.
    DATA(t4) = 2.
    t1 = me->offset - t4.
    IF xsdbool( t1 < 0 ) = abap_true.
      DATA t8 TYPE f.
      t8 = zcl_lnt_lexer_stream_module=>eof.
      result = t8.
      RETURN.
    ENDIF.
    DATA(t10) = VALUE f( ).
    DATA(t11) = VALUE i( ).
    DATA(t12) = me->raw.
    DATA(t14) = strlen( t12 ).
    IF t1 < 0 OR t1 >= t14.
      RAISE EXCEPTION TYPE cx_sy_range_out_of_bounds.
    ENDIF.
    DATA(t15) = CONV string( t12+t1(1) ).
    DATA t16 TYPE c LENGTH 1.
    DATA(t17) = VALUE xstring( ).
    DATA t18 TYPE x LENGTH 1.
    DATA t19 TYPE x LENGTH 1.
    DATA(t20) = VALUE i( ).
    t16 = t15.
    t11 = cl_abap_conv_out_ce=>uccpi( t16 ).
    IF t11 >= 255.
      IF zlnt_builtin_code_bed0e68a96ec IS NOT BOUND.
        zlnt_builtin_code_bed0e68a96ec = cl_abap_conv_out_ce=>create( encoding = '4103' ).
      ENDIF.
      zlnt_builtin_code_bed0e68a96ec->convert( EXPORTING data = t15 IMPORTING buffer = t17 ).
      t18 = t17(1).
      t19 = t17+1(1).
      t11 = t18.
      t20 = t19.
      t11 = t11 + t20 * 256.
    ENDIF.
    t10 = t11.
    result = t10.

  ENDMETHOD.

  METHOD current_char.
    IF xsdbool( me->offset < 0 ) = abap_true.
      DATA t4 TYPE f.
      t4 = zcl_lnt_lexer_stream_module=>nl.
      result = t4.
      RETURN.
    ENDIF.
    IF xsdbool( me->offset >= strlen( me->raw ) ) = abap_true.
      DATA t11 TYPE f.
      t11 = zcl_lnt_lexer_stream_module=>eof.
      result = t11.
      RETURN.
    ENDIF.

    DATA(t13) = VALUE f( ).
    DATA(t14) = VALUE i( ).
    DATA(t15) = me->raw.
    DATA(t16) = me->offset.
    DATA(t17) = strlen( t15 ).
    IF t16 < 0 OR t16 >= t17.
      RAISE EXCEPTION TYPE cx_sy_range_out_of_bounds.
    ENDIF.
    DATA(t18) = CONV string( t15+t16(1) ).
    DATA t19 TYPE c LENGTH 1.
    DATA(t20) = VALUE xstring( ).
    DATA t21 TYPE x LENGTH 1.
    DATA t22 TYPE x LENGTH 1.
    DATA(t23) = VALUE i( ).
    t19 = t18.
    t14 = cl_abap_conv_out_ce=>uccpi( t19 ).
    IF t14 >= 255.
      IF zlnt_builtin_code_bed0e68a96ec IS NOT BOUND.
        zlnt_builtin_code_bed0e68a96ec = cl_abap_conv_out_ce=>create( encoding = '4103' ).
      ENDIF.
      zlnt_builtin_code_bed0e68a96ec->convert( EXPORTING data = t18 IMPORTING buffer = t20 ).
      t21 = t20(1).
      t22 = t20+1(1).
      t14 = t21.
      t23 = t22.
      t14 = t14 + t23 * 256.
    ENDIF.
    t13 = t14.
    result = t13.

  ENDMETHOD.

  METHOD next_char.
    DATA t1 TYPE int8.
    DATA t3 TYPE int8.
    t3 = me->offset.
    DATA(t5) = CONV int8( 1 ).
    t1 = t3 + t5.
    DATA t8 TYPE int8.
    t8 = strlen( me->raw ).
    IF xsdbool( t1 >= t8 ) = abap_true.
      DATA t12 TYPE f.
      t12 = zcl_lnt_lexer_stream_module=>eof.
      result = t12.
      RETURN.
    ENDIF.
    DATA(t14) = VALUE f( ).
    DATA(t15) = VALUE i( ).
    DATA(t16) = me->raw.
    DATA t17 TYPE i.
    t17 = t1.
    DATA(t19) = strlen( t16 ).
    IF t17 < 0 OR t17 >= t19.
      RAISE EXCEPTION TYPE cx_sy_range_out_of_bounds.
    ENDIF.
    DATA(t20) = CONV string( t16+t17(1) ).
    DATA t21 TYPE c LENGTH 1.
    DATA(t22) = VALUE xstring( ).
    DATA t23 TYPE x LENGTH 1.
    DATA t24 TYPE x LENGTH 1.
    DATA(t25) = VALUE i( ).
    t21 = t20.
    t15 = cl_abap_conv_out_ce=>uccpi( t21 ).
    IF t15 >= 255.
      IF zlnt_builtin_code_bed0e68a96ec IS NOT BOUND.
        zlnt_builtin_code_bed0e68a96ec = cl_abap_conv_out_ce=>create( encoding = '4103' ).
      ENDIF.
      zlnt_builtin_code_bed0e68a96ec->convert( EXPORTING data = t20 IMPORTING buffer = t22 ).
      t23 = t22(1).
      t24 = t22+1(1).
      t15 = t23.
      t25 = t24.
      t15 = t15 + t25 * 256.
    ENDIF.
    t14 = t15.
    result = t14.

  ENDMETHOD.

  METHOD next_next_char.
    DATA t1 TYPE int8.
    DATA t3 TYPE int8.
    t3 = me->offset.
    DATA(t5) = CONV int8( 2 ).
    t1 = t3 + t5.
    DATA t8 TYPE int8.
    t8 = strlen( me->raw ).
    IF xsdbool( t1 >= t8 ) = abap_true.
      DATA t12 TYPE f.
      t12 = zcl_lnt_lexer_stream_module=>eof.
      result = t12.
      RETURN.
    ENDIF.
    DATA(t14) = VALUE f( ).
    DATA(t15) = VALUE i( ).
    DATA(t16) = me->raw.
    DATA t17 TYPE i.
    t17 = t1.
    DATA(t19) = strlen( t16 ).
    IF t17 < 0 OR t17 >= t19.
      RAISE EXCEPTION TYPE cx_sy_range_out_of_bounds.
    ENDIF.
    DATA(t20) = CONV string( t16+t17(1) ).
    DATA t21 TYPE c LENGTH 1.
    DATA(t22) = VALUE xstring( ).
    DATA t23 TYPE x LENGTH 1.
    DATA t24 TYPE x LENGTH 1.
    DATA(t25) = VALUE i( ).
    t21 = t20.
    t15 = cl_abap_conv_out_ce=>uccpi( t21 ).
    IF t15 >= 255.
      IF zlnt_builtin_code_bed0e68a96ec IS NOT BOUND.
        zlnt_builtin_code_bed0e68a96ec = cl_abap_conv_out_ce=>create( encoding = '4103' ).
      ENDIF.
      zlnt_builtin_code_bed0e68a96ec->convert( EXPORTING data = t20 IMPORTING buffer = t22 ).
      t23 = t22(1).
      t24 = t22+1(1).
      t15 = t23.
      t25 = t24.
      t15 = t15 + t25 * 256.
    ENDIF.
    t14 = t15.
    result = t14.

  ENDMETHOD.

  METHOD char_code_at.
    CONSTANTS range_i32_lower TYPE f VALUE '-2147483648'.
    CONSTANTS range_i32_upper TYPE f VALUE '2147483647'.
    DATA(t1) = i_o.
    DATA t2 TYPE abap_bool.
    DATA t3 TYPE abap_bool.
    t3 = xsdbool( t1 < CONV f( 0 ) ).
    t2 = t3.
    IF t3 = abap_false.
      DATA t8 TYPE f.
      t8 = strlen( me->raw ).
      t2 = xsdbool( t1 >= t8 ).
    ENDIF.
    IF t2 = abap_true.
      DATA t12 TYPE f.
      t12 = zcl_lnt_lexer_stream_module=>eof.
      result = t12.
      RETURN.
    ENDIF.
    DATA(t14) = VALUE f( ).
    DATA(t15) = VALUE i( ).
    DATA(t16) = me->raw.
    DATA(t17) = VALUE i( ).
    IF t1 > range_i32_upper.
      t17 = range_i32_upper.
    ELSEIF t1 < range_i32_lower.
      t17 = range_i32_lower.
    ELSE.
      t17 = trunc( t1 ).
    ENDIF.
    DATA(t19) = strlen( t16 ).
    IF t17 < 0 OR t17 >= t19.
      RAISE EXCEPTION TYPE cx_sy_range_out_of_bounds.
    ENDIF.
    DATA(t20) = CONV string( t16+t17(1) ).
    DATA t21 TYPE c LENGTH 1.
    DATA(t22) = VALUE xstring( ).
    DATA t23 TYPE x LENGTH 1.
    DATA t24 TYPE x LENGTH 1.
    DATA(t25) = VALUE i( ).
    t21 = t20.
    t15 = cl_abap_conv_out_ce=>uccpi( t21 ).
    IF t15 >= 255.
      IF zlnt_builtin_code_bed0e68a96ec IS NOT BOUND.
        zlnt_builtin_code_bed0e68a96ec = cl_abap_conv_out_ce=>create( encoding = '4103' ).
      ENDIF.
      zlnt_builtin_code_bed0e68a96ec->convert( EXPORTING data = t20 IMPORTING buffer = t22 ).
      t23 = t22(1).
      t24 = t22+1(1).
      t15 = t23.
      t25 = t24.
      t15 = t15 + t25 * 256.
    ENDIF.
    t14 = t15.
    result = t14.

  ENDMETHOD.

  METHOD get_raw.
    result = me->raw.

  ENDMETHOD.

  METHOD get_offset.
    DATA t1 TYPE f.
    t1 = me->offset.
    result = t1.

  ENDMETHOD.

  METHOD zlnt_runtime_desc_e5fe811e0f42~zlnt_builtin_clas_3f891b097658.
    result = me->zlnt_builtin_clas_3f891b097658( ).
  ENDMETHOD.

  METHOD zlnt_runtime_desc_e5fe811e0f42~zlnt_builtin_nati_72359f490bf2.
    result = me->zlnt_builtin_nati_72359f490bf2( ).
  ENDMETHOD.

  METHOD zlnt_builtin_nati_72359f490bf2.
    result = me->zlnt_builtin_clas_3f891b097658( ).
    IF result IS NOT BOUND.
      RAISE EXCEPTION TYPE zlnt_class_refusa_99eac77bbe39.
    ENDIF.
  ENDMETHOD.

  METHOD zlnt_builtin_clas_3f891b097658.
    result = zlnt_runtime_desc_78196487750d=>zlnt_member_d11_b829914c6cc66c.
  ENDMETHOD.
ENDCLASS.
