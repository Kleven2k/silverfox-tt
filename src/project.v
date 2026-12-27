module tt_um_silverfox_kleven2k (
    clk,
    rst_n,
    ui_in,
    uio_in,
    ena,
    uo_out,
    uio_out,
    uio_oe
);

    input clk;
    input rst_n;
    input [7:0] ui_in;
    input [7:0] uio_in;
    input ena;
    output [7:0] uo_out;
    output [7:0] uio_out;
    output [7:0] uio_oe;

    wire signal_select;
    wire signal_not;
    wire [7:0] signal_const;
    wire [7:0] signal_select_1;
    wire [15:0] signal_const_2;
    wire [1:0] signal_wire;
    wire [2:0] signal_cat;
    wire [4:0] signal_const_3;
    wire [7:0] signal_cat_1;
    wire [5:0] signal_wire_1;
    wire [13:0] signal_cat_2;
    wire [1:0] signal_const_4;
    wire [15:0] signal_cat_3;
    wire [15:0] signal_wire_2;
    wire [7:0] signal_wire_3;
    wire [7:0] signal_wire_4;
    wire [7:0] signal_wire_5;
    wire [7:0] signal_wire_6;
    wire [7:0] signal_wire_7;
    wire [7:0] signal_wire_8;
    reg [7:0] signal_mux;
    wire [15:0] signal_cat_4;
    wire [15:0] signal_mux_1;
    wire [15:0] signal_mux_2;
    wire [15:0] signal_mux_3;
    wire [15:0] signal_mux_4;
    reg [15:0] host_response;
    wire [7:0] signal_select_2;
    reg [7:0] host_result_reg;
    reg [7:0] host_tx_byte;
    wire [7:0] signal_wire_9;
    wire [6:0] signal_select_3;
    wire [7:0] signal_cat_5;
    wire [2:0] signal_const_15;
    wire spi_tx_byte_boundary;
    wire [7:0] signal_mux_5;
    wire signal_not_1;
    wire signal_not_2;
    wire signal_and;
    wire spi_fall;
    wire signal_and_1;
    wire [7:0] signal_mux_6;
    wire [7:0] signal_mux_7;
    wire [7:0] signal_wire_10;
    reg [7:0] spi_tx_shift;
    wire signal_select_4;
    wire host_miso;
    wire signal_select_5;
    wire signal_select_6;
    wire signal_select_7;
    wire signal_select_8;
    wire signal_select_9;
    wire [7:0] signal_xor;
    wire [7:0] signal_not_3;
    wire [7:0] signal_and_2;
    wire [7:0] signal_or;
    reg [7:0] signal_mux_8;
    wire signal_select_10;
    wire signal_eq;
    wire signal_mux_9;
    wire signal_select_11;
    wire [2:0] signal_const_18;
    wire signal_eq_1;
    wire signal_mux_10;
    wire signal_select_12;
    wire [2:0] signal_const_19;
    wire signal_eq_2;
    wire signal_mux_11;
    wire signal_select_13;
    wire [2:0] signal_const_20;
    wire signal_eq_3;
    wire signal_mux_12;
    wire signal_select_14;
    wire [2:0] signal_const_21;
    wire signal_eq_4;
    wire signal_mux_13;
    wire signal_select_15;
    wire [2:0] signal_const_22;
    wire signal_eq_5;
    wire signal_mux_14;
    wire signal_select_16;
    wire [2:0] signal_const_23;
    wire signal_eq_6;
    wire signal_mux_15;
    wire signal_select_17;
    wire [2:0] signal_const_24;
    wire signal_eq_7;
    wire signal_mux_16;
    wire [7:0] signal_cat_6;
    wire signal_and_3;
    wire signal_and_4;
    wire [7:0] signal_mux_17;
    wire signal_eq_8;
    wire signal_and_5;
    wire signal_and_6;
    wire [7:0] signal_mux_18;
    wire signal_eq_9;
    wire signal_and_7;
    wire signal_not_4;
    wire signal_not_5;
    wire [1:0] signal_const_30;
    wire [1:0] signal_const_31;
    wire signal_and_8;
    wire [1:0] signal_mux_19;
    wire [9:0] signal_const_32;
    wire [9:0] signal_select_18;
    wire signal_eq_10;
    wire signal_not_6;
    wire signal_eq_11;
    wire [2:0] signal_select_19;
    wire signal_eq_12;
    wire signal_or_1;
    wire signal_not_7;
    wire signal_or_2;
    wire [6:0] signal_const_35;
    wire [6:0] signal_select_20;
    wire signal_eq_13;
    wire signal_not_8;
    wire signal_eq_14;
    wire [2:0] signal_select_21;
    wire signal_eq_15;
    wire signal_or_3;
    wire signal_or_4;
    wire [3:0] signal_const_38;
    wire [3:0] signal_select_22;
    wire signal_eq_16;
    wire signal_not_9;
    wire signal_eq_17;
    wire signal_eq_18;
    wire signal_or_5;
    wire signal_not_10;
    wire signal_and_9;
    wire [2:0] signal_select_23;
    wire signal_eq_19;
    wire signal_or_6;
    wire signal_select_24;
    wire signal_select_25;
    wire signal_and_10;
    wire [5:0] signal_const_42;
    wire [5:0] signal_select_26;
    wire signal_eq_20;
    wire signal_not_11;
    wire signal_or_7;
    wire [6:0] signal_select_27;
    wire signal_eq_21;
    wire signal_not_12;
    wire [6:0] signal_select_28;
    wire signal_eq_22;
    wire signal_not_13;
    wire [1:0] signal_select_29;
    wire signal_eq_23;
    wire signal_not_14;
    wire signal_eq_24;
    wire signal_eq_25;
    wire signal_eq_26;
    wire signal_or_8;
    wire signal_or_9;
    wire signal_and_11;
    wire signal_eq_27;
    wire [2:0] signal_select_30;
    wire signal_eq_28;
    wire signal_or_10;
    wire signal_or_11;
    wire [5:0] signal_const_51;
    wire signal_eq_29;
    wire signal_and_12;
    reg [15:0] signal_reg;
    wire [5:0] signal_const_52;
    wire signal_eq_30;
    wire signal_and_13;
    reg [15:0] signal_reg_1;
    wire [5:0] signal_const_53;
    wire signal_eq_31;
    wire signal_and_14;
    reg [15:0] signal_reg_2;
    wire [5:0] signal_const_54;
    wire signal_eq_32;
    wire signal_and_15;
    reg [15:0] signal_reg_3;
    wire [5:0] signal_const_55;
    wire signal_eq_33;
    wire signal_and_16;
    reg [15:0] signal_reg_4;
    wire [5:0] signal_const_56;
    wire signal_eq_34;
    wire signal_and_17;
    reg [15:0] signal_reg_5;
    wire [5:0] signal_const_57;
    wire signal_eq_35;
    wire signal_and_18;
    reg [15:0] signal_reg_6;
    wire [5:0] signal_const_58;
    wire signal_eq_36;
    wire signal_and_19;
    reg [15:0] signal_reg_7;
    wire [5:0] signal_const_59;
    wire signal_eq_37;
    wire signal_and_20;
    reg [15:0] signal_reg_8;
    wire [5:0] signal_const_60;
    wire signal_eq_38;
    wire signal_and_21;
    reg [15:0] signal_reg_9;
    wire [5:0] signal_const_61;
    wire signal_eq_39;
    wire signal_and_22;
    reg [15:0] signal_reg_10;
    wire [5:0] signal_const_62;
    wire signal_eq_40;
    wire signal_and_23;
    reg [15:0] signal_reg_11;
    wire [5:0] signal_const_63;
    wire signal_eq_41;
    wire signal_and_24;
    reg [15:0] signal_reg_12;
    wire [5:0] signal_const_64;
    wire signal_eq_42;
    wire signal_and_25;
    reg [15:0] signal_reg_13;
    wire [5:0] signal_const_65;
    wire signal_eq_43;
    wire signal_and_26;
    reg [15:0] signal_reg_14;
    wire [5:0] signal_const_66;
    wire signal_eq_44;
    wire signal_and_27;
    reg [15:0] signal_reg_15;
    wire [5:0] signal_const_67;
    wire signal_eq_45;
    wire signal_and_28;
    reg [15:0] signal_reg_16;
    wire [5:0] signal_const_68;
    wire signal_eq_46;
    wire signal_and_29;
    reg [15:0] signal_reg_17;
    wire [5:0] signal_const_69;
    wire signal_eq_47;
    wire signal_and_30;
    reg [15:0] signal_reg_18;
    wire [5:0] signal_const_70;
    wire signal_eq_48;
    wire signal_and_31;
    reg [15:0] signal_reg_19;
    wire [5:0] signal_const_71;
    wire signal_eq_49;
    wire signal_and_32;
    reg [15:0] signal_reg_20;
    wire [5:0] signal_const_72;
    wire signal_eq_50;
    wire signal_and_33;
    reg [15:0] signal_reg_21;
    wire [5:0] signal_const_73;
    wire signal_eq_51;
    wire signal_and_34;
    reg [15:0] signal_reg_22;
    wire [5:0] signal_const_74;
    wire signal_eq_52;
    wire signal_and_35;
    reg [15:0] signal_reg_23;
    wire [5:0] signal_const_75;
    wire signal_eq_53;
    wire signal_and_36;
    reg [15:0] signal_reg_24;
    wire [5:0] signal_const_76;
    wire signal_eq_54;
    wire signal_and_37;
    reg [15:0] signal_reg_25;
    wire [5:0] signal_const_77;
    wire signal_eq_55;
    wire signal_and_38;
    reg [15:0] signal_reg_26;
    wire [5:0] signal_const_78;
    wire signal_eq_56;
    wire signal_and_39;
    reg [15:0] signal_reg_27;
    wire [5:0] signal_const_79;
    wire signal_eq_57;
    wire signal_and_40;
    reg [15:0] signal_reg_28;
    wire [5:0] signal_const_80;
    wire signal_eq_58;
    wire signal_and_41;
    reg [15:0] signal_reg_29;
    wire [5:0] signal_const_81;
    wire signal_eq_59;
    wire signal_and_42;
    reg [15:0] signal_reg_30;
    wire [5:0] signal_const_82;
    wire signal_eq_60;
    wire signal_and_43;
    reg [15:0] signal_reg_31;
    wire [5:0] signal_const_83;
    wire signal_eq_61;
    wire signal_and_44;
    reg [15:0] signal_reg_32;
    wire [5:0] signal_const_84;
    wire signal_eq_62;
    wire signal_and_45;
    reg [15:0] signal_reg_33;
    wire [5:0] signal_const_85;
    wire signal_eq_63;
    wire signal_and_46;
    reg [15:0] signal_reg_34;
    wire [5:0] signal_const_86;
    wire signal_eq_64;
    wire signal_and_47;
    reg [15:0] signal_reg_35;
    wire [5:0] signal_const_87;
    wire signal_eq_65;
    wire signal_and_48;
    reg [15:0] signal_reg_36;
    wire [5:0] signal_const_88;
    wire signal_eq_66;
    wire signal_and_49;
    reg [15:0] signal_reg_37;
    wire [5:0] signal_const_89;
    wire signal_eq_67;
    wire signal_and_50;
    reg [15:0] signal_reg_38;
    wire [5:0] signal_const_90;
    wire signal_eq_68;
    wire signal_and_51;
    reg [15:0] signal_reg_39;
    wire [5:0] signal_const_91;
    wire signal_eq_69;
    wire signal_and_52;
    reg [15:0] signal_reg_40;
    wire [5:0] signal_const_92;
    wire signal_eq_70;
    wire signal_and_53;
    reg [15:0] signal_reg_41;
    wire [5:0] signal_const_93;
    wire signal_eq_71;
    wire signal_and_54;
    reg [15:0] signal_reg_42;
    wire [5:0] signal_const_94;
    wire signal_eq_72;
    wire signal_and_55;
    reg [15:0] signal_reg_43;
    wire [5:0] signal_const_95;
    wire signal_eq_73;
    wire signal_and_56;
    reg [15:0] signal_reg_44;
    wire [5:0] signal_const_96;
    wire signal_eq_74;
    wire signal_and_57;
    reg [15:0] signal_reg_45;
    wire [5:0] signal_const_97;
    wire signal_eq_75;
    wire signal_and_58;
    reg [15:0] signal_reg_46;
    wire [5:0] signal_const_98;
    wire signal_eq_76;
    wire signal_and_59;
    reg [15:0] signal_reg_47;
    wire [5:0] signal_const_99;
    wire signal_eq_77;
    wire signal_and_60;
    reg [15:0] signal_reg_48;
    wire [5:0] signal_const_100;
    wire signal_eq_78;
    wire signal_and_61;
    reg [15:0] signal_reg_49;
    wire [5:0] signal_const_101;
    wire signal_eq_79;
    wire signal_and_62;
    reg [15:0] signal_reg_50;
    wire [5:0] signal_const_102;
    wire signal_eq_80;
    wire signal_and_63;
    reg [15:0] signal_reg_51;
    wire [5:0] signal_const_103;
    wire signal_eq_81;
    wire signal_and_64;
    reg [15:0] signal_reg_52;
    wire [5:0] signal_const_104;
    wire signal_eq_82;
    wire signal_and_65;
    reg [15:0] signal_reg_53;
    wire [5:0] signal_const_105;
    wire signal_eq_83;
    wire signal_and_66;
    reg [15:0] signal_reg_54;
    wire [5:0] signal_const_106;
    wire signal_eq_84;
    wire signal_and_67;
    reg [15:0] signal_reg_55;
    wire [5:0] signal_const_107;
    wire signal_eq_85;
    wire signal_and_68;
    reg [15:0] signal_reg_56;
    wire [5:0] signal_const_108;
    wire signal_eq_86;
    wire signal_and_69;
    reg [15:0] signal_reg_57;
    wire [5:0] signal_const_109;
    wire signal_eq_87;
    wire signal_and_70;
    reg [15:0] signal_reg_58;
    wire [5:0] signal_const_110;
    wire signal_eq_88;
    wire signal_and_71;
    reg [15:0] signal_reg_59;
    wire [5:0] signal_const_111;
    wire signal_eq_89;
    wire signal_and_72;
    reg [15:0] signal_reg_60;
    wire [5:0] signal_const_112;
    wire signal_eq_90;
    wire signal_and_73;
    reg [15:0] signal_reg_61;
    wire [5:0] signal_const_113;
    wire signal_eq_91;
    wire signal_and_74;
    reg [15:0] signal_reg_62;
    wire signal_eq_92;
    wire signal_and_75;
    wire [15:0] signal_const_115;
    wire [15:0] signal_cat_7;
    reg [15:0] signal_reg_63;
    wire [5:0] signal_select_31;
    wire [5:0] signal_select_32;
    wire signal_not_15;
    wire signal_and_76;
    wire signal_select_33;
    wire signal_select_34;
    wire signal_select_35;
    wire signal_select_36;
    wire signal_select_37;
    wire signal_select_38;
    wire signal_select_39;
    reg [7:0] signal_reg_64;
    reg [7:0] signal_reg_65;
    wire signal_const_119;
    wire signal_eq_93;
    wire [7:0] signal_mux_20;
    wire signal_select_40;
    reg signal_mux_21;
    wire signal_not_16;
    wire signal_and_77;
    wire signal_not_17;
    wire [1:0] signal_select_41;
    reg signal_mux_22;
    wire signal_not_18;
    wire signal_eq_94;
    wire signal_and_78;
    wire signal_or_12;
    wire [5:0] signal_mux_23;
    wire signal_eq_95;
    wire signal_and_79;
    wire signal_and_80;
    wire signal_select_42;
    wire signal_select_43;
    wire signal_select_44;
    wire signal_select_45;
    wire signal_select_46;
    wire signal_select_47;
    wire signal_select_48;
    wire signal_select_49;
    wire signal_eq_96;
    wire [7:0] signal_mux_24;
    wire signal_select_50;
    wire [2:0] signal_select_51;
    reg signal_mux_25;
    wire signal_not_19;
    wire signal_eq_97;
    wire signal_and_81;
    wire signal_and_82;
    wire signal_eq_98;
    wire signal_not_20;
    wire signal_and_83;
    wire signal_and_84;
    wire signal_eq_99;
    wire signal_eq_100;
    wire signal_and_85;
    wire signal_and_86;
    wire signal_eq_101;
    wire signal_eq_102;
    wire signal_and_87;
    wire signal_and_88;
    wire [7:0] signal_xor_1;
    wire [7:0] signal_not_21;
    wire [7:0] signal_and_89;
    wire [7:0] signal_or_13;
    reg [7:0] signal_mux_26;
    wire signal_select_52;
    wire signal_eq_103;
    wire signal_mux_27;
    wire signal_select_53;
    wire signal_eq_104;
    wire signal_mux_28;
    wire signal_select_54;
    wire signal_eq_105;
    wire signal_mux_29;
    wire signal_select_55;
    wire signal_eq_106;
    wire signal_mux_30;
    wire signal_select_56;
    wire signal_eq_107;
    wire signal_mux_31;
    wire signal_select_57;
    wire signal_eq_108;
    wire signal_mux_32;
    wire signal_select_58;
    wire signal_eq_109;
    wire signal_mux_33;
    wire signal_not_22;
    wire signal_select_59;
    wire signal_eq_110;
    wire signal_mux_34;
    wire [7:0] signal_cat_8;
    wire signal_and_90;
    wire signal_and_91;
    wire [7:0] signal_mux_35;
    wire signal_eq_111;
    wire signal_and_92;
    wire signal_and_93;
    wire [7:0] signal_mux_36;
    wire signal_eq_112;
    wire signal_and_94;
    wire signal_and_95;
    wire [7:0] signal_mux_37;
    wire signal_eq_113;
    wire signal_and_96;
    wire [7:0] signal_mux_38;
    wire [7:0] signal_wire_11;
    reg [7:0] signal_reg_66;
    wire [7:0] signal_xor_2;
    wire [7:0] signal_not_23;
    wire [7:0] signal_and_97;
    wire [7:0] signal_or_14;
    wire [1:0] signal_select_60;
    reg [7:0] signal_mux_39;
    wire signal_select_61;
    wire signal_eq_114;
    wire signal_mux_40;
    wire signal_select_62;
    wire signal_eq_115;
    wire signal_mux_41;
    wire signal_select_63;
    wire signal_eq_116;
    wire signal_mux_42;
    wire signal_select_64;
    wire signal_eq_117;
    wire signal_mux_43;
    wire signal_select_65;
    wire signal_eq_118;
    wire signal_mux_44;
    wire signal_select_66;
    wire signal_eq_119;
    wire signal_mux_45;
    wire signal_select_67;
    wire signal_eq_120;
    wire signal_mux_46;
    wire signal_select_68;
    wire signal_eq_121;
    wire signal_mux_47;
    wire [7:0] signal_cat_9;
    wire signal_select_69;
    wire [7:0] signal_mux_48;
    wire signal_select_70;
    wire signal_mux_49;
    wire signal_not_24;
    wire signal_select_71;
    wire signal_not_25;
    wire signal_or_15;
    wire signal_not_26;
    wire signal_and_98;
    wire signal_and_99;
    wire signal_and_100;
    wire [7:0] signal_mux_50;
    wire signal_eq_122;
    wire signal_and_101;
    wire signal_and_102;
    wire [7:0] signal_mux_51;
    wire signal_eq_123;
    wire signal_and_103;
    wire signal_and_104;
    wire [7:0] signal_mux_52;
    wire signal_eq_124;
    wire signal_and_105;
    wire [7:0] signal_mux_53;
    wire [7:0] signal_wire_12;
    reg [7:0] signal_reg_67;
    wire [7:0] signal_const_156;
    wire [7:0] signal_sub;
    wire signal_eq_125;
    wire signal_not_27;
    wire signal_eq_126;
    wire signal_and_106;
    wire signal_and_107;
    wire signal_and_108;
    wire [7:0] signal_mux_54;
    wire signal_eq_127;
    wire signal_and_109;
    wire signal_and_110;
    wire [7:0] signal_mux_55;
    wire signal_eq_128;
    wire signal_and_111;
    wire signal_and_112;
    wire [7:0] signal_mux_56;
    wire signal_eq_129;
    wire signal_and_113;
    wire [7:0] signal_mux_57;
    wire [7:0] signal_wire_13;
    reg [7:0] signal_reg_68;
    reg [7:0] host_data_low;
    wire [7:0] signal_select_72;
    wire [6:0] signal_select_73;
    wire [7:0] signal_cat_10;
    wire [6:0] signal_select_74;
    wire [7:0] signal_cat_11;
    wire [7:0] signal_mux_58;
    wire [6:0] signal_select_75;
    wire [7:0] signal_cat_12;
    wire [6:0] signal_select_76;
    wire [7:0] signal_cat_13;
    wire [7:0] signal_mux_59;
    wire signal_and_114;
    wire signal_and_115;
    wire [7:0] signal_mux_60;
    wire signal_and_116;
    wire signal_and_117;
    wire [7:0] signal_mux_61;
    wire signal_eq_130;
    wire signal_and_118;
    wire signal_and_119;
    wire [7:0] signal_mux_62;
    wire signal_eq_131;
    wire signal_and_120;
    wire signal_and_121;
    wire [7:0] signal_mux_63;
    wire signal_eq_132;
    wire signal_and_122;
    wire [7:0] signal_mux_64;
    wire [7:0] signal_wire_14;
    reg [7:0] signal_reg_69;
    wire [2:0] signal_select_77;
    reg [7:0] signal_mux_65;
    wire [6:0] signal_select_78;
    wire [7:0] signal_cat_14;
    wire [6:0] signal_select_79;
    wire signal_select_80;
    wire signal_select_81;
    wire signal_select_82;
    wire signal_select_83;
    wire signal_select_84;
    wire signal_select_85;
    wire signal_select_86;
    wire [7:0] signal_const_167;
    reg [7:0] signal_reg_70;
    reg [7:0] signal_reg_71;
    wire [7:0] signal_and_123;
    wire [7:0] signal_wire_15;
    reg [7:0] signal_reg_72;
    reg [7:0] signal_reg_73;
    wire signal_select_87;
    wire signal_eq_133;
    wire [7:0] signal_mux_66;
    wire signal_select_88;
    reg signal_mux_67;
    wire [7:0] signal_cat_15;
    wire [7:0] signal_mux_68;
    wire [6:0] signal_select_89;
    wire [7:0] signal_cat_16;
    wire [6:0] signal_select_90;
    wire [7:0] signal_cat_17;
    wire signal_select_91;
    wire signal_eq_134;
    wire [7:0] signal_mux_69;
    wire signal_not_28;
    wire signal_eq_135;
    wire signal_and_124;
    wire signal_and_125;
    wire [7:0] signal_mux_70;
    wire signal_select_92;
    wire signal_eq_136;
    wire signal_not_29;
    wire signal_eq_137;
    wire signal_and_126;
    wire signal_and_127;
    wire [7:0] signal_mux_71;
    wire signal_eq_138;
    wire signal_eq_139;
    wire signal_and_128;
    wire signal_and_129;
    wire [7:0] signal_mux_72;
    wire signal_eq_140;
    wire signal_eq_141;
    wire signal_and_130;
    wire signal_and_131;
    wire [7:0] signal_mux_73;
    wire signal_eq_142;
    wire signal_and_132;
    wire [7:0] signal_mux_74;
    wire [7:0] signal_wire_16;
    reg [7:0] signal_reg_74;
    wire signal_eq_143;
    wire signal_eq_144;
    wire signal_and_133;
    wire signal_and_134;
    wire signal_eq_145;
    wire signal_eq_146;
    wire signal_and_135;
    wire signal_or_16;
    wire signal_or_17;
    wire signal_or_18;
    wire signal_or_19;
    wire signal_or_20;
    wire signal_or_21;
    wire [5:0] signal_mux_75;
    wire [5:0] signal_add;
    wire [12:0] signal_const_184;
    wire signal_eq_147;
    wire [12:0] signal_const_185;
    wire signal_or_22;
    wire [12:0] signal_sub_1;
    wire [12:0] signal_select_93;
    wire signal_eq_148;
    wire signal_not_30;
    wire signal_eq_149;
    wire signal_and_136;
    wire signal_and_137;
    wire [12:0] signal_mux_76;
    wire [12:0] signal_mux_77;
    wire [12:0] signal_wire_17;
    reg [12:0] signal_reg_75;
    wire signal_eq_150;
    wire signal_not_31;
    wire signal_not_32;
    wire signal_and_138;
    wire signal_and_139;
    wire signal_and_140;
    wire [5:0] signal_mux_78;
    wire [2:0] signal_select_94;
    wire signal_eq_151;
    wire [2:0] signal_select_95;
    wire signal_eq_152;
    wire signal_and_141;
    wire signal_not_33;
    wire signal_and_142;
    wire [5:0] signal_mux_79;
    wire [5:0] signal_mux_80;
    wire [5:0] signal_wire_18;
    reg [5:0] signal_reg_76;
    wire [5:0] signal_mux_81;
    reg [15:0] signal_mux_82;
    wire [2:0] signal_select_96;
    reg signal_mux_83;
    wire signal_and_143;
    wire [1:0] signal_mux_84;
    wire signal_eq_153;
    wire signal_and_144;
    wire [1:0] signal_mux_85;
    wire [1:0] signal_wire_19;
    reg [1:0] signal_reg_77;
    wire signal_eq_154;
    wire signal_and_145;
    reg host_do_write_instr;
    wire signal_or_23;
    wire signal_not_34;
    wire signal_and_146;
    wire signal_and_147;
    wire signal_and_148;
    wire signal_and_149;
    wire [7:0] signal_mux_86;
    wire [2:0] signal_select_97;
    wire signal_eq_155;
    wire [7:0] signal_const_196;
    wire [7:0] signal_const_197;
    wire [7:0] signal_const_198;
    wire signal_and_150;
    reg host_do_stop;
    wire signal_or_24;
    wire signal_mux_87;
    wire signal_and_151;
    reg host_do_resume;
    wire signal_and_152;
    reg host_do_restart;
    wire signal_or_25;
    wire signal_mux_88;
    wire signal_wire_20;
    reg host_hold;
    wire signal_not_35;
    wire signal_or_26;
    wire signal_or_27;
    wire signal_or_28;
    wire host_bad_hold;
    wire [7:0] signal_mux_89;
    wire signal_eq_156;
    wire signal_not_36;
    wire signal_and_153;
    wire signal_or_29;
    wire signal_and_154;
    wire signal_eq_157;
    wire signal_and_155;
    reg [7:0] host_data_high;
    wire [15:0] signal_cat_18;
    wire signal_eq_158;
    wire signal_not_37;
    wire signal_eq_159;
    wire signal_not_38;
    wire signal_or_30;
    wire signal_or_31;
    wire signal_or_32;
    wire signal_or_33;
    wire signal_and_156;
    wire signal_or_34;
    wire host_bad_reserved;
    wire [7:0] signal_mux_90;
    wire [7:0] signal_const_205;
    wire signal_lt;
    wire signal_or_35;
    wire signal_and_157;
    wire signal_eq_160;
    wire signal_and_158;
    reg [7:0] host_address;
    wire [7:0] signal_const_208;
    wire signal_lt_1;
    wire signal_or_36;
    wire signal_and_159;
    wire host_bad_address;
    wire [7:0] signal_mux_91;
    wire [7:0] signal_const_209;
    wire signal_eq_161;
    wire [7:0] signal_const_210;
    wire signal_eq_162;
    wire [7:0] signal_const_211;
    wire signal_eq_163;
    wire [7:0] signal_const_212;
    wire signal_eq_164;
    wire signal_eq_165;
    wire signal_eq_166;
    wire signal_eq_167;
    wire signal_eq_168;
    wire signal_and_160;
    wire signal_select_98;
    reg signal_reg_78;
    reg host_mosi;
    wire [6:0] signal_select_99;
    wire [7:0] signal_cat_19;
    wire [7:0] signal_mux_92;
    wire [7:0] signal_mux_93;
    wire [7:0] signal_wire_21;
    reg [7:0] spi_rx_shift;
    reg [7:0] host_command;
    wire signal_eq_169;
    wire signal_or_37;
    wire signal_or_38;
    wire signal_or_39;
    wire signal_or_40;
    wire signal_or_41;
    wire signal_or_42;
    wire signal_or_43;
    wire host_bad_command;
    wire [7:0] host_result;
    wire signal_eq_170;
    wire [2:0] signal_mux_94;
    wire [2:0] signal_wire_22;
    reg [2:0] spi_byte_index;
    wire signal_eq_171;
    wire [2:0] signal_add_1;
    wire [2:0] signal_mux_95;
    wire [2:0] signal_mux_96;
    wire [2:0] signal_wire_23;
    reg [2:0] spi_bit_count;
    wire signal_eq_172;
    wire [2:0] signal_add_2;
    wire [2:0] signal_mux_97;
    wire [2:0] signal_mux_98;
    wire [2:0] signal_wire_24;
    reg [2:0] spi_byte_count;
    wire spi_frame_full;
    wire signal_not_39;
    reg spi_sclk_prev;
    wire signal_not_40;
    wire signal_select_100;
    reg signal_reg_79;
    reg host_sclk;
    wire gnd;
    reg signal_reg_80;
    reg signal_reg_81;
    wire signal_and_161;
    wire signal_or_44;
    wire signal_wire_25;
    reg host_ready;
    wire signal_not_41;
    wire vdd;
    wire signal_wire_26;
    wire signal_not_42;
    wire signal_wire_27;
    wire [7:0] signal_wire_28;
    wire signal_select_101;
    reg signal_reg_82;
    reg host_cs_n;
    wire spi_cs_n;
    wire spi_selected;
    wire signal_and_162;
    wire spi_rise;
    wire spi_sample;
    wire spi_byte_completed;
    wire signal_wire_29;
    reg spi_byte_valid;
    wire host_execute;
    wire host_accepted;
    wire signal_and_163;
    reg host_do_write_state;
    wire signal_and_164;
    wire [7:0] signal_mux_99;
    wire [7:0] signal_wire_30;
    reg [7:0] signal_reg_83;
    wire signal_select_102;
    wire [7:0] signal_cat_20;
    assign signal_select = signal_reg_83[0:0];
    assign signal_not = ~ spi_cs_n;
    assign signal_const = 8'b00000000;
    assign signal_select_1 = host_response[7:0];
    assign signal_const_2 = 16'b0000000000000000;
    assign signal_wire = signal_reg_77;
    assign signal_cat = { host_hold,
                          signal_wire };
    assign signal_const_3 = 5'b00000;
    assign signal_cat_1 = { signal_const_3,
                            signal_cat };
    assign signal_wire_1 = signal_reg_76;
    assign signal_cat_2 = { signal_wire_1,
                            signal_cat_1 };
    assign signal_const_4 = 2'b00;
    assign signal_cat_3 = { signal_const_4,
                            signal_cat_2 };
    assign signal_wire_2 = signal_mux_82;
    assign signal_wire_3 = signal_reg_83;
    assign signal_wire_4 = signal_reg_66;
    assign signal_wire_5 = signal_reg_67;
    assign signal_wire_6 = signal_reg_68;
    assign signal_wire_7 = signal_reg_69;
    assign signal_wire_8 = signal_reg_74;
    always @* begin
        case (signal_select_97)
        0:
            signal_mux <= signal_wire_8;
        1:
            signal_mux <= signal_wire_7;
        2:
            signal_mux <= signal_wire_6;
        3:
            signal_mux <= signal_wire_5;
        4:
            signal_mux <= signal_wire_4;
        5:
            signal_mux <= signal_wire_3;
        6:
            signal_mux <= signal_const;
        default:
            signal_mux <= signal_const;
        endcase
    end
    assign signal_cat_4 = { signal_const,
                            signal_mux };
    assign signal_mux_1 = signal_eq_162 ? signal_cat_4 : signal_const_2;
    assign signal_mux_2 = signal_eq_163 ? signal_wire_2 : signal_mux_1;
    assign signal_mux_3 = signal_eq_169 ? signal_cat_3 : signal_mux_2;
    assign signal_mux_4 = signal_eq_170 ? signal_mux_3 : signal_const_2;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_response <= signal_const_2;
        else
            if (host_execute)
                host_response <= signal_mux_4;
    end
    assign signal_select_2 = host_response[15:8];
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_result_reg <= signal_const;
        else
            if (host_execute)
                host_result_reg <= host_result;
    end
    always @* begin
        case (spi_byte_count)
        0:
            host_tx_byte <= signal_const;
        1:
            host_tx_byte <= signal_const;
        2:
            host_tx_byte <= signal_const;
        3:
            host_tx_byte <= signal_const;
        4:
            host_tx_byte <= host_result_reg;
        5:
            host_tx_byte <= signal_select_2;
        6:
            host_tx_byte <= signal_select_1;
        default:
            host_tx_byte <= signal_const;
        endcase
    end
    assign signal_wire_9 = host_tx_byte;
    assign signal_select_3 = spi_tx_shift[6:0];
    assign signal_cat_5 = { signal_select_3,
                            gnd };
    assign signal_const_15 = 3'b000;
    assign spi_tx_byte_boundary = spi_bit_count == signal_const_15;
    assign signal_mux_5 = spi_tx_byte_boundary ? signal_wire_9 : signal_cat_5;
    assign signal_not_1 = ~ spi_frame_full;
    assign signal_not_2 = ~ host_sclk;
    assign signal_and = spi_selected & signal_not_2;
    assign spi_fall = signal_and & spi_sclk_prev;
    assign signal_and_1 = spi_fall & signal_not_1;
    assign signal_mux_6 = signal_and_1 ? signal_mux_5 : spi_tx_shift;
    assign signal_mux_7 = spi_cs_n ? signal_wire_9 : signal_mux_6;
    assign signal_wire_10 = signal_mux_7;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            spi_tx_shift <= signal_const;
        else
            spi_tx_shift <= signal_wire_10;
    end
    assign signal_select_4 = spi_tx_shift[7:7];
    assign host_miso = signal_select_4 & signal_not;
    assign signal_select_5 = signal_reg_83[2:2];
    assign signal_select_6 = signal_reg_83[3:3];
    assign signal_select_7 = signal_reg_83[4:4];
    assign signal_select_8 = signal_reg_83[5:5];
    assign signal_select_9 = signal_reg_83[6:6];
    assign signal_xor = signal_reg_83 ^ signal_select_72;
    assign signal_not_3 = ~ signal_select_72;
    assign signal_and_2 = signal_reg_83 & signal_not_3;
    assign signal_or = signal_reg_83 | signal_select_72;
    always @* begin
        case (signal_select_60)
        0:
            signal_mux_8 <= signal_select_72;
        1:
            signal_mux_8 <= signal_or;
        2:
            signal_mux_8 <= signal_and_2;
        default:
            signal_mux_8 <= signal_xor;
        endcase
    end
    assign signal_select_10 = signal_reg_83[0:0];
    assign signal_eq = signal_select_94 == signal_const_15;
    assign signal_mux_9 = signal_eq ? signal_mux_49 : signal_select_10;
    assign signal_select_11 = signal_reg_83[1:1];
    assign signal_const_18 = 3'b001;
    assign signal_eq_1 = signal_select_94 == signal_const_18;
    assign signal_mux_10 = signal_eq_1 ? signal_mux_49 : signal_select_11;
    assign signal_select_12 = signal_reg_83[2:2];
    assign signal_const_19 = 3'b010;
    assign signal_eq_2 = signal_select_94 == signal_const_19;
    assign signal_mux_11 = signal_eq_2 ? signal_mux_49 : signal_select_12;
    assign signal_select_13 = signal_reg_83[3:3];
    assign signal_const_20 = 3'b011;
    assign signal_eq_3 = signal_select_94 == signal_const_20;
    assign signal_mux_12 = signal_eq_3 ? signal_mux_49 : signal_select_13;
    assign signal_select_14 = signal_reg_83[4:4];
    assign signal_const_21 = 3'b100;
    assign signal_eq_4 = signal_select_94 == signal_const_21;
    assign signal_mux_13 = signal_eq_4 ? signal_mux_49 : signal_select_14;
    assign signal_select_15 = signal_reg_83[5:5];
    assign signal_const_22 = 3'b101;
    assign signal_eq_5 = signal_select_94 == signal_const_22;
    assign signal_mux_14 = signal_eq_5 ? signal_mux_49 : signal_select_15;
    assign signal_select_16 = signal_reg_83[6:6];
    assign signal_const_23 = 3'b110;
    assign signal_eq_6 = signal_select_94 == signal_const_23;
    assign signal_mux_15 = signal_eq_6 ? signal_mux_49 : signal_select_16;
    assign signal_select_17 = signal_reg_83[7:7];
    assign signal_const_24 = 3'b111;
    assign signal_eq_7 = signal_select_94 == signal_const_24;
    assign signal_mux_16 = signal_eq_7 ? signal_mux_49 : signal_select_17;
    assign signal_cat_6 = { signal_mux_16,
                            signal_mux_15,
                            signal_mux_14,
                            signal_mux_13,
                            signal_mux_12,
                            signal_mux_11,
                            signal_mux_10,
                            signal_mux_9 };
    assign signal_and_3 = signal_eq_135 & signal_select_87;
    assign signal_and_4 = signal_and_148 & signal_and_3;
    assign signal_mux_17 = signal_and_4 ? signal_cat_6 : signal_reg_83;
    assign signal_eq_8 = signal_select_94 == signal_const_24;
    assign signal_and_5 = signal_eq_139 & signal_eq_8;
    assign signal_and_6 = signal_and_148 & signal_and_5;
    assign signal_mux_18 = signal_and_6 ? signal_mux_65 : signal_mux_17;
    assign signal_eq_9 = signal_select_94 == signal_const_22;
    assign signal_and_7 = signal_eq_141 & signal_eq_9;
    assign signal_not_4 = ~ signal_mux_83;
    assign signal_not_5 = ~ signal_not_31;
    assign signal_const_30 = 2'b10;
    assign signal_const_31 = 2'b01;
    assign signal_and_8 = signal_and_148 & signal_and_141;
    assign signal_mux_19 = signal_and_8 ? signal_const_31 : signal_reg_77;
    assign signal_const_32 = 10'b0000000000;
    assign signal_select_18 = signal_mux_82[9:0];
    assign signal_eq_10 = signal_select_18 == signal_const_32;
    assign signal_not_6 = ~ signal_eq_10;
    assign signal_eq_11 = signal_select_19 == signal_const_18;
    assign signal_select_19 = signal_mux_82[12:10];
    assign signal_eq_12 = signal_select_19 == signal_const_15;
    assign signal_or_1 = signal_eq_12 | signal_eq_11;
    assign signal_not_7 = ~ signal_or_1;
    assign signal_or_2 = signal_not_7 | signal_not_6;
    assign signal_const_35 = 7'b0000000;
    assign signal_select_20 = signal_mux_82[9:3];
    assign signal_eq_13 = signal_select_20 == signal_const_35;
    assign signal_not_8 = ~ signal_eq_13;
    assign signal_eq_14 = signal_select_21 == signal_const_21;
    assign signal_select_21 = signal_mux_82[12:10];
    assign signal_eq_15 = signal_select_21 == signal_const_20;
    assign signal_or_3 = signal_eq_15 | signal_eq_14;
    assign signal_or_4 = signal_or_3 | signal_not_8;
    assign signal_const_38 = 4'b0000;
    assign signal_select_22 = signal_mux_82[9:6];
    assign signal_eq_16 = signal_select_22 == signal_const_38;
    assign signal_not_9 = ~ signal_eq_16;
    assign signal_eq_17 = signal_select_23 == signal_const_23;
    assign signal_eq_18 = signal_select_23 == signal_const_22;
    assign signal_or_5 = signal_eq_18 | signal_eq_17;
    assign signal_not_10 = ~ signal_or_5;
    assign signal_and_9 = signal_not_10 & signal_not_9;
    assign signal_select_23 = signal_mux_82[12:10];
    assign signal_eq_19 = signal_select_23 == signal_const_24;
    assign signal_or_6 = signal_eq_19 | signal_and_9;
    assign signal_select_24 = signal_mux_82[3:3];
    assign signal_select_25 = signal_mux_82[2:2];
    assign signal_and_10 = signal_select_25 & signal_select_24;
    assign signal_const_42 = 6'b000000;
    assign signal_select_26 = signal_mux_82[9:4];
    assign signal_eq_20 = signal_select_26 == signal_const_42;
    assign signal_not_11 = ~ signal_eq_20;
    assign signal_or_7 = signal_not_11 | signal_and_10;
    assign signal_select_27 = signal_mux_82[9:3];
    assign signal_eq_21 = signal_select_27 == signal_const_35;
    assign signal_not_12 = ~ signal_eq_21;
    assign signal_select_28 = signal_mux_82[9:3];
    assign signal_eq_22 = signal_select_28 == signal_const_35;
    assign signal_not_13 = ~ signal_eq_22;
    assign signal_select_29 = signal_mux_82[9:8];
    assign signal_eq_23 = signal_select_29 == signal_const_4;
    assign signal_not_14 = ~ signal_eq_23;
    assign signal_eq_24 = signal_select_30 == signal_const_19;
    assign signal_eq_25 = signal_select_30 == signal_const_18;
    assign signal_eq_26 = signal_select_30 == signal_const_15;
    assign signal_or_8 = signal_eq_26 | signal_eq_25;
    assign signal_or_9 = signal_or_8 | signal_eq_24;
    assign signal_and_11 = signal_or_9 & signal_not_14;
    assign signal_eq_27 = signal_select_30 == signal_const_24;
    assign signal_select_30 = signal_mux_82[12:10];
    assign signal_eq_28 = signal_select_30 == signal_const_23;
    assign signal_or_10 = signal_eq_28 | signal_eq_27;
    assign signal_or_11 = signal_or_10 | signal_and_11;
    assign signal_const_51 = 6'b111111;
    assign signal_eq_29 = signal_select_31 == signal_const_51;
    assign signal_and_12 = host_do_write_instr & signal_eq_29;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg <= signal_const_115;
        else
            if (signal_and_12)
                signal_reg <= signal_cat_7;
    end
    assign signal_const_52 = 6'b111110;
    assign signal_eq_30 = signal_select_31 == signal_const_52;
    assign signal_and_13 = host_do_write_instr & signal_eq_30;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_1 <= signal_const_115;
        else
            if (signal_and_13)
                signal_reg_1 <= signal_cat_7;
    end
    assign signal_const_53 = 6'b111101;
    assign signal_eq_31 = signal_select_31 == signal_const_53;
    assign signal_and_14 = host_do_write_instr & signal_eq_31;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_2 <= signal_const_115;
        else
            if (signal_and_14)
                signal_reg_2 <= signal_cat_7;
    end
    assign signal_const_54 = 6'b111100;
    assign signal_eq_32 = signal_select_31 == signal_const_54;
    assign signal_and_15 = host_do_write_instr & signal_eq_32;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_3 <= signal_const_115;
        else
            if (signal_and_15)
                signal_reg_3 <= signal_cat_7;
    end
    assign signal_const_55 = 6'b111011;
    assign signal_eq_33 = signal_select_31 == signal_const_55;
    assign signal_and_16 = host_do_write_instr & signal_eq_33;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_4 <= signal_const_115;
        else
            if (signal_and_16)
                signal_reg_4 <= signal_cat_7;
    end
    assign signal_const_56 = 6'b111010;
    assign signal_eq_34 = signal_select_31 == signal_const_56;
    assign signal_and_17 = host_do_write_instr & signal_eq_34;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_5 <= signal_const_115;
        else
            if (signal_and_17)
                signal_reg_5 <= signal_cat_7;
    end
    assign signal_const_57 = 6'b111001;
    assign signal_eq_35 = signal_select_31 == signal_const_57;
    assign signal_and_18 = host_do_write_instr & signal_eq_35;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_6 <= signal_const_115;
        else
            if (signal_and_18)
                signal_reg_6 <= signal_cat_7;
    end
    assign signal_const_58 = 6'b111000;
    assign signal_eq_36 = signal_select_31 == signal_const_58;
    assign signal_and_19 = host_do_write_instr & signal_eq_36;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_7 <= signal_const_115;
        else
            if (signal_and_19)
                signal_reg_7 <= signal_cat_7;
    end
    assign signal_const_59 = 6'b110111;
    assign signal_eq_37 = signal_select_31 == signal_const_59;
    assign signal_and_20 = host_do_write_instr & signal_eq_37;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_8 <= signal_const_115;
        else
            if (signal_and_20)
                signal_reg_8 <= signal_cat_7;
    end
    assign signal_const_60 = 6'b110110;
    assign signal_eq_38 = signal_select_31 == signal_const_60;
    assign signal_and_21 = host_do_write_instr & signal_eq_38;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_9 <= signal_const_115;
        else
            if (signal_and_21)
                signal_reg_9 <= signal_cat_7;
    end
    assign signal_const_61 = 6'b110101;
    assign signal_eq_39 = signal_select_31 == signal_const_61;
    assign signal_and_22 = host_do_write_instr & signal_eq_39;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_10 <= signal_const_115;
        else
            if (signal_and_22)
                signal_reg_10 <= signal_cat_7;
    end
    assign signal_const_62 = 6'b110100;
    assign signal_eq_40 = signal_select_31 == signal_const_62;
    assign signal_and_23 = host_do_write_instr & signal_eq_40;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_11 <= signal_const_115;
        else
            if (signal_and_23)
                signal_reg_11 <= signal_cat_7;
    end
    assign signal_const_63 = 6'b110011;
    assign signal_eq_41 = signal_select_31 == signal_const_63;
    assign signal_and_24 = host_do_write_instr & signal_eq_41;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_12 <= signal_const_115;
        else
            if (signal_and_24)
                signal_reg_12 <= signal_cat_7;
    end
    assign signal_const_64 = 6'b110010;
    assign signal_eq_42 = signal_select_31 == signal_const_64;
    assign signal_and_25 = host_do_write_instr & signal_eq_42;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_13 <= signal_const_115;
        else
            if (signal_and_25)
                signal_reg_13 <= signal_cat_7;
    end
    assign signal_const_65 = 6'b110001;
    assign signal_eq_43 = signal_select_31 == signal_const_65;
    assign signal_and_26 = host_do_write_instr & signal_eq_43;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_14 <= signal_const_115;
        else
            if (signal_and_26)
                signal_reg_14 <= signal_cat_7;
    end
    assign signal_const_66 = 6'b110000;
    assign signal_eq_44 = signal_select_31 == signal_const_66;
    assign signal_and_27 = host_do_write_instr & signal_eq_44;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_15 <= signal_const_115;
        else
            if (signal_and_27)
                signal_reg_15 <= signal_cat_7;
    end
    assign signal_const_67 = 6'b101111;
    assign signal_eq_45 = signal_select_31 == signal_const_67;
    assign signal_and_28 = host_do_write_instr & signal_eq_45;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_16 <= signal_const_115;
        else
            if (signal_and_28)
                signal_reg_16 <= signal_cat_7;
    end
    assign signal_const_68 = 6'b101110;
    assign signal_eq_46 = signal_select_31 == signal_const_68;
    assign signal_and_29 = host_do_write_instr & signal_eq_46;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_17 <= signal_const_115;
        else
            if (signal_and_29)
                signal_reg_17 <= signal_cat_7;
    end
    assign signal_const_69 = 6'b101101;
    assign signal_eq_47 = signal_select_31 == signal_const_69;
    assign signal_and_30 = host_do_write_instr & signal_eq_47;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_18 <= signal_const_115;
        else
            if (signal_and_30)
                signal_reg_18 <= signal_cat_7;
    end
    assign signal_const_70 = 6'b101100;
    assign signal_eq_48 = signal_select_31 == signal_const_70;
    assign signal_and_31 = host_do_write_instr & signal_eq_48;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_19 <= signal_const_115;
        else
            if (signal_and_31)
                signal_reg_19 <= signal_cat_7;
    end
    assign signal_const_71 = 6'b101011;
    assign signal_eq_49 = signal_select_31 == signal_const_71;
    assign signal_and_32 = host_do_write_instr & signal_eq_49;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_20 <= signal_const_115;
        else
            if (signal_and_32)
                signal_reg_20 <= signal_cat_7;
    end
    assign signal_const_72 = 6'b101010;
    assign signal_eq_50 = signal_select_31 == signal_const_72;
    assign signal_and_33 = host_do_write_instr & signal_eq_50;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_21 <= signal_const_115;
        else
            if (signal_and_33)
                signal_reg_21 <= signal_cat_7;
    end
    assign signal_const_73 = 6'b101001;
    assign signal_eq_51 = signal_select_31 == signal_const_73;
    assign signal_and_34 = host_do_write_instr & signal_eq_51;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_22 <= signal_const_115;
        else
            if (signal_and_34)
                signal_reg_22 <= signal_cat_7;
    end
    assign signal_const_74 = 6'b101000;
    assign signal_eq_52 = signal_select_31 == signal_const_74;
    assign signal_and_35 = host_do_write_instr & signal_eq_52;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_23 <= signal_const_115;
        else
            if (signal_and_35)
                signal_reg_23 <= signal_cat_7;
    end
    assign signal_const_75 = 6'b100111;
    assign signal_eq_53 = signal_select_31 == signal_const_75;
    assign signal_and_36 = host_do_write_instr & signal_eq_53;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_24 <= signal_const_115;
        else
            if (signal_and_36)
                signal_reg_24 <= signal_cat_7;
    end
    assign signal_const_76 = 6'b100110;
    assign signal_eq_54 = signal_select_31 == signal_const_76;
    assign signal_and_37 = host_do_write_instr & signal_eq_54;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_25 <= signal_const_115;
        else
            if (signal_and_37)
                signal_reg_25 <= signal_cat_7;
    end
    assign signal_const_77 = 6'b100101;
    assign signal_eq_55 = signal_select_31 == signal_const_77;
    assign signal_and_38 = host_do_write_instr & signal_eq_55;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_26 <= signal_const_115;
        else
            if (signal_and_38)
                signal_reg_26 <= signal_cat_7;
    end
    assign signal_const_78 = 6'b100100;
    assign signal_eq_56 = signal_select_31 == signal_const_78;
    assign signal_and_39 = host_do_write_instr & signal_eq_56;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_27 <= signal_const_115;
        else
            if (signal_and_39)
                signal_reg_27 <= signal_cat_7;
    end
    assign signal_const_79 = 6'b100011;
    assign signal_eq_57 = signal_select_31 == signal_const_79;
    assign signal_and_40 = host_do_write_instr & signal_eq_57;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_28 <= signal_const_115;
        else
            if (signal_and_40)
                signal_reg_28 <= signal_cat_7;
    end
    assign signal_const_80 = 6'b100010;
    assign signal_eq_58 = signal_select_31 == signal_const_80;
    assign signal_and_41 = host_do_write_instr & signal_eq_58;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_29 <= signal_const_115;
        else
            if (signal_and_41)
                signal_reg_29 <= signal_cat_7;
    end
    assign signal_const_81 = 6'b100001;
    assign signal_eq_59 = signal_select_31 == signal_const_81;
    assign signal_and_42 = host_do_write_instr & signal_eq_59;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_30 <= signal_const_115;
        else
            if (signal_and_42)
                signal_reg_30 <= signal_cat_7;
    end
    assign signal_const_82 = 6'b100000;
    assign signal_eq_60 = signal_select_31 == signal_const_82;
    assign signal_and_43 = host_do_write_instr & signal_eq_60;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_31 <= signal_const_115;
        else
            if (signal_and_43)
                signal_reg_31 <= signal_cat_7;
    end
    assign signal_const_83 = 6'b011111;
    assign signal_eq_61 = signal_select_31 == signal_const_83;
    assign signal_and_44 = host_do_write_instr & signal_eq_61;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_32 <= signal_const_115;
        else
            if (signal_and_44)
                signal_reg_32 <= signal_cat_7;
    end
    assign signal_const_84 = 6'b011110;
    assign signal_eq_62 = signal_select_31 == signal_const_84;
    assign signal_and_45 = host_do_write_instr & signal_eq_62;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_33 <= signal_const_115;
        else
            if (signal_and_45)
                signal_reg_33 <= signal_cat_7;
    end
    assign signal_const_85 = 6'b011101;
    assign signal_eq_63 = signal_select_31 == signal_const_85;
    assign signal_and_46 = host_do_write_instr & signal_eq_63;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_34 <= signal_const_115;
        else
            if (signal_and_46)
                signal_reg_34 <= signal_cat_7;
    end
    assign signal_const_86 = 6'b011100;
    assign signal_eq_64 = signal_select_31 == signal_const_86;
    assign signal_and_47 = host_do_write_instr & signal_eq_64;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_35 <= signal_const_115;
        else
            if (signal_and_47)
                signal_reg_35 <= signal_cat_7;
    end
    assign signal_const_87 = 6'b011011;
    assign signal_eq_65 = signal_select_31 == signal_const_87;
    assign signal_and_48 = host_do_write_instr & signal_eq_65;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_36 <= signal_const_115;
        else
            if (signal_and_48)
                signal_reg_36 <= signal_cat_7;
    end
    assign signal_const_88 = 6'b011010;
    assign signal_eq_66 = signal_select_31 == signal_const_88;
    assign signal_and_49 = host_do_write_instr & signal_eq_66;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_37 <= signal_const_115;
        else
            if (signal_and_49)
                signal_reg_37 <= signal_cat_7;
    end
    assign signal_const_89 = 6'b011001;
    assign signal_eq_67 = signal_select_31 == signal_const_89;
    assign signal_and_50 = host_do_write_instr & signal_eq_67;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_38 <= signal_const_115;
        else
            if (signal_and_50)
                signal_reg_38 <= signal_cat_7;
    end
    assign signal_const_90 = 6'b011000;
    assign signal_eq_68 = signal_select_31 == signal_const_90;
    assign signal_and_51 = host_do_write_instr & signal_eq_68;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_39 <= signal_const_115;
        else
            if (signal_and_51)
                signal_reg_39 <= signal_cat_7;
    end
    assign signal_const_91 = 6'b010111;
    assign signal_eq_69 = signal_select_31 == signal_const_91;
    assign signal_and_52 = host_do_write_instr & signal_eq_69;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_40 <= signal_const_115;
        else
            if (signal_and_52)
                signal_reg_40 <= signal_cat_7;
    end
    assign signal_const_92 = 6'b010110;
    assign signal_eq_70 = signal_select_31 == signal_const_92;
    assign signal_and_53 = host_do_write_instr & signal_eq_70;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_41 <= signal_const_115;
        else
            if (signal_and_53)
                signal_reg_41 <= signal_cat_7;
    end
    assign signal_const_93 = 6'b010101;
    assign signal_eq_71 = signal_select_31 == signal_const_93;
    assign signal_and_54 = host_do_write_instr & signal_eq_71;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_42 <= signal_const_115;
        else
            if (signal_and_54)
                signal_reg_42 <= signal_cat_7;
    end
    assign signal_const_94 = 6'b010100;
    assign signal_eq_72 = signal_select_31 == signal_const_94;
    assign signal_and_55 = host_do_write_instr & signal_eq_72;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_43 <= signal_const_115;
        else
            if (signal_and_55)
                signal_reg_43 <= signal_cat_7;
    end
    assign signal_const_95 = 6'b010011;
    assign signal_eq_73 = signal_select_31 == signal_const_95;
    assign signal_and_56 = host_do_write_instr & signal_eq_73;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_44 <= signal_const_115;
        else
            if (signal_and_56)
                signal_reg_44 <= signal_cat_7;
    end
    assign signal_const_96 = 6'b010010;
    assign signal_eq_74 = signal_select_31 == signal_const_96;
    assign signal_and_57 = host_do_write_instr & signal_eq_74;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_45 <= signal_const_115;
        else
            if (signal_and_57)
                signal_reg_45 <= signal_cat_7;
    end
    assign signal_const_97 = 6'b010001;
    assign signal_eq_75 = signal_select_31 == signal_const_97;
    assign signal_and_58 = host_do_write_instr & signal_eq_75;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_46 <= signal_const_115;
        else
            if (signal_and_58)
                signal_reg_46 <= signal_cat_7;
    end
    assign signal_const_98 = 6'b010000;
    assign signal_eq_76 = signal_select_31 == signal_const_98;
    assign signal_and_59 = host_do_write_instr & signal_eq_76;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_47 <= signal_const_115;
        else
            if (signal_and_59)
                signal_reg_47 <= signal_cat_7;
    end
    assign signal_const_99 = 6'b001111;
    assign signal_eq_77 = signal_select_31 == signal_const_99;
    assign signal_and_60 = host_do_write_instr & signal_eq_77;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_48 <= signal_const_115;
        else
            if (signal_and_60)
                signal_reg_48 <= signal_cat_7;
    end
    assign signal_const_100 = 6'b001110;
    assign signal_eq_78 = signal_select_31 == signal_const_100;
    assign signal_and_61 = host_do_write_instr & signal_eq_78;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_49 <= signal_const_115;
        else
            if (signal_and_61)
                signal_reg_49 <= signal_cat_7;
    end
    assign signal_const_101 = 6'b001101;
    assign signal_eq_79 = signal_select_31 == signal_const_101;
    assign signal_and_62 = host_do_write_instr & signal_eq_79;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_50 <= signal_const_115;
        else
            if (signal_and_62)
                signal_reg_50 <= signal_cat_7;
    end
    assign signal_const_102 = 6'b001100;
    assign signal_eq_80 = signal_select_31 == signal_const_102;
    assign signal_and_63 = host_do_write_instr & signal_eq_80;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_51 <= signal_const_115;
        else
            if (signal_and_63)
                signal_reg_51 <= signal_cat_7;
    end
    assign signal_const_103 = 6'b001011;
    assign signal_eq_81 = signal_select_31 == signal_const_103;
    assign signal_and_64 = host_do_write_instr & signal_eq_81;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_52 <= signal_const_115;
        else
            if (signal_and_64)
                signal_reg_52 <= signal_cat_7;
    end
    assign signal_const_104 = 6'b001010;
    assign signal_eq_82 = signal_select_31 == signal_const_104;
    assign signal_and_65 = host_do_write_instr & signal_eq_82;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_53 <= signal_const_115;
        else
            if (signal_and_65)
                signal_reg_53 <= signal_cat_7;
    end
    assign signal_const_105 = 6'b001001;
    assign signal_eq_83 = signal_select_31 == signal_const_105;
    assign signal_and_66 = host_do_write_instr & signal_eq_83;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_54 <= signal_const_115;
        else
            if (signal_and_66)
                signal_reg_54 <= signal_cat_7;
    end
    assign signal_const_106 = 6'b001000;
    assign signal_eq_84 = signal_select_31 == signal_const_106;
    assign signal_and_67 = host_do_write_instr & signal_eq_84;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_55 <= signal_const_115;
        else
            if (signal_and_67)
                signal_reg_55 <= signal_cat_7;
    end
    assign signal_const_107 = 6'b000111;
    assign signal_eq_85 = signal_select_31 == signal_const_107;
    assign signal_and_68 = host_do_write_instr & signal_eq_85;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_56 <= signal_const_115;
        else
            if (signal_and_68)
                signal_reg_56 <= signal_cat_7;
    end
    assign signal_const_108 = 6'b000110;
    assign signal_eq_86 = signal_select_31 == signal_const_108;
    assign signal_and_69 = host_do_write_instr & signal_eq_86;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_57 <= signal_const_115;
        else
            if (signal_and_69)
                signal_reg_57 <= signal_cat_7;
    end
    assign signal_const_109 = 6'b000101;
    assign signal_eq_87 = signal_select_31 == signal_const_109;
    assign signal_and_70 = host_do_write_instr & signal_eq_87;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_58 <= signal_const_115;
        else
            if (signal_and_70)
                signal_reg_58 <= signal_cat_7;
    end
    assign signal_const_110 = 6'b000100;
    assign signal_eq_88 = signal_select_31 == signal_const_110;
    assign signal_and_71 = host_do_write_instr & signal_eq_88;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_59 <= signal_const_115;
        else
            if (signal_and_71)
                signal_reg_59 <= signal_cat_7;
    end
    assign signal_const_111 = 6'b000011;
    assign signal_eq_89 = signal_select_31 == signal_const_111;
    assign signal_and_72 = host_do_write_instr & signal_eq_89;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_60 <= signal_const_115;
        else
            if (signal_and_72)
                signal_reg_60 <= signal_cat_7;
    end
    assign signal_const_112 = 6'b000010;
    assign signal_eq_90 = signal_select_31 == signal_const_112;
    assign signal_and_73 = host_do_write_instr & signal_eq_90;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_61 <= signal_const_115;
        else
            if (signal_and_73)
                signal_reg_61 <= signal_cat_7;
    end
    assign signal_const_113 = 6'b000001;
    assign signal_eq_91 = signal_select_31 == signal_const_113;
    assign signal_and_74 = host_do_write_instr & signal_eq_91;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_62 <= signal_const_115;
        else
            if (signal_and_74)
                signal_reg_62 <= signal_cat_7;
    end
    assign signal_eq_92 = signal_select_31 == signal_const_42;
    assign signal_and_75 = host_do_write_instr & signal_eq_92;
    assign signal_const_115 = 16'b1110000000000000;
    assign signal_cat_7 = { host_data_high,
                            host_data_low };
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_63 <= signal_const_115;
        else
            if (signal_and_75)
                signal_reg_63 <= signal_cat_7;
    end
    assign signal_select_31 = host_address[5:0];
    assign signal_select_32 = signal_mux_82[5:0];
    assign signal_not_15 = ~ signal_mux_67;
    assign signal_and_76 = signal_mux_21 & signal_not_15;
    assign signal_select_33 = signal_mux_20[7:7];
    assign signal_select_34 = signal_mux_20[6:6];
    assign signal_select_35 = signal_mux_20[5:5];
    assign signal_select_36 = signal_mux_20[4:4];
    assign signal_select_37 = signal_mux_20[3:3];
    assign signal_select_38 = signal_mux_20[2:2];
    assign signal_select_39 = signal_mux_20[1:1];
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_64 <= signal_const;
        else
            signal_reg_64 <= signal_and_123;
    end
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_65 <= signal_const;
        else
            signal_reg_65 <= signal_reg_73;
    end
    assign signal_const_119 = 1'b1;
    assign signal_eq_93 = signal_select_87 == signal_const_119;
    assign signal_mux_20 = signal_eq_93 ? signal_reg_64 : signal_reg_65;
    assign signal_select_40 = signal_mux_20[0:0];
    always @* begin
        case (signal_select_94)
        0:
            signal_mux_21 <= signal_select_40;
        1:
            signal_mux_21 <= signal_select_39;
        2:
            signal_mux_21 <= signal_select_38;
        3:
            signal_mux_21 <= signal_select_37;
        4:
            signal_mux_21 <= signal_select_36;
        5:
            signal_mux_21 <= signal_select_35;
        6:
            signal_mux_21 <= signal_select_34;
        default:
            signal_mux_21 <= signal_select_33;
        endcase
    end
    assign signal_not_16 = ~ signal_mux_21;
    assign signal_and_77 = signal_not_16 & signal_mux_67;
    assign signal_not_17 = ~ signal_mux_67;
    assign signal_select_41 = signal_mux_82[1:0];
    always @* begin
        case (signal_select_41)
        0:
            signal_mux_22 <= signal_not_17;
        1:
            signal_mux_22 <= signal_mux_67;
        2:
            signal_mux_22 <= signal_and_77;
        default:
            signal_mux_22 <= signal_and_76;
        endcase
    end
    assign signal_not_18 = ~ signal_mux_22;
    assign signal_eq_94 = signal_select_95 == signal_const_18;
    assign signal_and_78 = signal_eq_94 & signal_not_18;
    assign signal_or_12 = signal_and_137 | signal_and_78;
    assign signal_mux_23 = signal_or_12 ? signal_reg_76 : signal_add;
    assign signal_eq_95 = signal_select_94 == signal_const_23;
    assign signal_and_79 = signal_eq_146 & signal_eq_95;
    assign signal_and_80 = signal_and_79 & signal_mux_25;
    assign signal_select_42 = signal_mux_24[7:7];
    assign signal_select_43 = signal_mux_24[6:6];
    assign signal_select_44 = signal_mux_24[5:5];
    assign signal_select_45 = signal_mux_24[4:4];
    assign signal_select_46 = signal_mux_24[3:3];
    assign signal_select_47 = signal_mux_24[2:2];
    assign signal_select_48 = signal_mux_24[1:1];
    assign signal_select_49 = signal_mux_82[9:9];
    assign signal_eq_96 = signal_select_49 == signal_const_119;
    assign signal_mux_24 = signal_eq_96 ? signal_and_123 : signal_reg_73;
    assign signal_select_50 = signal_mux_24[0:0];
    assign signal_select_51 = signal_mux_82[8:6];
    always @* begin
        case (signal_select_51)
        0:
            signal_mux_25 <= signal_select_50;
        1:
            signal_mux_25 <= signal_select_48;
        2:
            signal_mux_25 <= signal_select_47;
        3:
            signal_mux_25 <= signal_select_46;
        4:
            signal_mux_25 <= signal_select_45;
        5:
            signal_mux_25 <= signal_select_44;
        6:
            signal_mux_25 <= signal_select_43;
        default:
            signal_mux_25 <= signal_select_42;
        endcase
    end
    assign signal_not_19 = ~ signal_mux_25;
    assign signal_eq_97 = signal_select_94 == signal_const_22;
    assign signal_and_81 = signal_eq_146 & signal_eq_97;
    assign signal_and_82 = signal_and_81 & signal_not_19;
    assign signal_eq_98 = signal_sub == signal_const;
    assign signal_not_20 = ~ signal_eq_98;
    assign signal_and_83 = signal_and_106 & signal_not_27;
    assign signal_and_84 = signal_and_83 & signal_not_20;
    assign signal_eq_99 = signal_reg_68 == signal_const;
    assign signal_eq_100 = signal_select_94 == signal_const_20;
    assign signal_and_85 = signal_eq_146 & signal_eq_100;
    assign signal_and_86 = signal_and_85 & signal_eq_99;
    assign signal_eq_101 = signal_reg_69 == signal_const;
    assign signal_eq_102 = signal_select_94 == signal_const_19;
    assign signal_and_87 = signal_eq_146 & signal_eq_102;
    assign signal_and_88 = signal_and_87 & signal_eq_101;
    assign signal_xor_1 = signal_reg_66 ^ signal_select_72;
    assign signal_not_21 = ~ signal_select_72;
    assign signal_and_89 = signal_reg_66 & signal_not_21;
    assign signal_or_13 = signal_reg_66 | signal_select_72;
    always @* begin
        case (signal_select_60)
        0:
            signal_mux_26 <= signal_select_72;
        1:
            signal_mux_26 <= signal_or_13;
        2:
            signal_mux_26 <= signal_and_89;
        default:
            signal_mux_26 <= signal_xor_1;
        endcase
    end
    assign signal_select_52 = signal_reg_66[0:0];
    assign signal_eq_103 = signal_select_94 == signal_const_15;
    assign signal_mux_27 = signal_eq_103 ? signal_not_22 : signal_select_52;
    assign signal_select_53 = signal_reg_66[1:1];
    assign signal_eq_104 = signal_select_94 == signal_const_18;
    assign signal_mux_28 = signal_eq_104 ? signal_not_22 : signal_select_53;
    assign signal_select_54 = signal_reg_66[2:2];
    assign signal_eq_105 = signal_select_94 == signal_const_19;
    assign signal_mux_29 = signal_eq_105 ? signal_not_22 : signal_select_54;
    assign signal_select_55 = signal_reg_66[3:3];
    assign signal_eq_106 = signal_select_94 == signal_const_20;
    assign signal_mux_30 = signal_eq_106 ? signal_not_22 : signal_select_55;
    assign signal_select_56 = signal_reg_66[4:4];
    assign signal_eq_107 = signal_select_94 == signal_const_21;
    assign signal_mux_31 = signal_eq_107 ? signal_not_22 : signal_select_56;
    assign signal_select_57 = signal_reg_66[5:5];
    assign signal_eq_108 = signal_select_94 == signal_const_22;
    assign signal_mux_32 = signal_eq_108 ? signal_not_22 : signal_select_57;
    assign signal_select_58 = signal_reg_66[6:6];
    assign signal_eq_109 = signal_select_94 == signal_const_23;
    assign signal_mux_33 = signal_eq_109 ? signal_not_22 : signal_select_58;
    assign signal_not_22 = ~ signal_mux_49;
    assign signal_select_59 = signal_reg_66[7:7];
    assign signal_eq_110 = signal_select_94 == signal_const_24;
    assign signal_mux_34 = signal_eq_110 ? signal_not_22 : signal_select_59;
    assign signal_cat_8 = { signal_mux_34,
                            signal_mux_33,
                            signal_mux_32,
                            signal_mux_31,
                            signal_mux_30,
                            signal_mux_29,
                            signal_mux_28,
                            signal_mux_27 };
    assign signal_and_90 = signal_and_98 & signal_select_71;
    assign signal_and_91 = signal_and_148 & signal_and_90;
    assign signal_mux_35 = signal_and_91 ? signal_cat_8 : signal_reg_66;
    assign signal_eq_111 = signal_select_94 == signal_const_23;
    assign signal_and_92 = signal_eq_139 & signal_eq_111;
    assign signal_and_93 = signal_and_148 & signal_and_92;
    assign signal_mux_36 = signal_and_93 ? signal_mux_65 : signal_mux_35;
    assign signal_eq_112 = signal_select_94 == signal_const_21;
    assign signal_and_94 = signal_eq_141 & signal_eq_112;
    assign signal_and_95 = signal_and_148 & signal_and_94;
    assign signal_mux_37 = signal_and_95 ? signal_mux_26 : signal_mux_36;
    assign signal_eq_113 = signal_select_97 == signal_const_21;
    assign signal_and_96 = host_do_write_state & signal_eq_113;
    assign signal_mux_38 = signal_and_96 ? host_data_low : signal_mux_37;
    assign signal_wire_11 = signal_mux_38;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_66 <= signal_const;
        else
            signal_reg_66 <= signal_wire_11;
    end
    assign signal_xor_2 = signal_reg_67 ^ signal_select_72;
    assign signal_not_23 = ~ signal_select_72;
    assign signal_and_97 = signal_reg_67 & signal_not_23;
    assign signal_or_14 = signal_reg_67 | signal_select_72;
    assign signal_select_60 = signal_mux_82[9:8];
    always @* begin
        case (signal_select_60)
        0:
            signal_mux_39 <= signal_select_72;
        1:
            signal_mux_39 <= signal_or_14;
        2:
            signal_mux_39 <= signal_and_97;
        default:
            signal_mux_39 <= signal_xor_2;
        endcase
    end
    assign signal_select_61 = signal_reg_67[0:0];
    assign signal_eq_114 = signal_select_94 == signal_const_15;
    assign signal_mux_40 = signal_eq_114 ? signal_mux_49 : signal_select_61;
    assign signal_select_62 = signal_reg_67[1:1];
    assign signal_eq_115 = signal_select_94 == signal_const_18;
    assign signal_mux_41 = signal_eq_115 ? signal_mux_49 : signal_select_62;
    assign signal_select_63 = signal_reg_67[2:2];
    assign signal_eq_116 = signal_select_94 == signal_const_19;
    assign signal_mux_42 = signal_eq_116 ? signal_mux_49 : signal_select_63;
    assign signal_select_64 = signal_reg_67[3:3];
    assign signal_eq_117 = signal_select_94 == signal_const_20;
    assign signal_mux_43 = signal_eq_117 ? signal_mux_49 : signal_select_64;
    assign signal_select_65 = signal_reg_67[4:4];
    assign signal_eq_118 = signal_select_94 == signal_const_21;
    assign signal_mux_44 = signal_eq_118 ? signal_mux_49 : signal_select_65;
    assign signal_select_66 = signal_reg_67[5:5];
    assign signal_eq_119 = signal_select_94 == signal_const_22;
    assign signal_mux_45 = signal_eq_119 ? signal_mux_49 : signal_select_66;
    assign signal_select_67 = signal_reg_67[6:6];
    assign signal_eq_120 = signal_select_94 == signal_const_23;
    assign signal_mux_46 = signal_eq_120 ? signal_mux_49 : signal_select_67;
    assign signal_select_68 = signal_reg_67[7:7];
    assign signal_eq_121 = signal_select_94 == signal_const_24;
    assign signal_mux_47 = signal_eq_121 ? signal_mux_49 : signal_select_68;
    assign signal_cat_9 = { signal_mux_47,
                            signal_mux_46,
                            signal_mux_45,
                            signal_mux_44,
                            signal_mux_43,
                            signal_mux_42,
                            signal_mux_41,
                            signal_mux_40 };
    assign signal_select_69 = signal_mux_48[7:7];
    assign signal_mux_48 = signal_eq_136 ? signal_reg_69 : signal_reg_74;
    assign signal_select_70 = signal_mux_48[0:0];
    assign signal_mux_49 = signal_eq_134 ? signal_select_69 : signal_select_70;
    assign signal_not_24 = ~ signal_mux_49;
    assign signal_select_71 = signal_mux_82[3:3];
    assign signal_not_25 = ~ signal_select_71;
    assign signal_or_15 = signal_not_25 | signal_not_24;
    assign signal_not_26 = ~ signal_select_87;
    assign signal_and_98 = signal_eq_135 & signal_not_26;
    assign signal_and_99 = signal_and_98 & signal_or_15;
    assign signal_and_100 = signal_and_148 & signal_and_99;
    assign signal_mux_50 = signal_and_100 ? signal_cat_9 : signal_reg_67;
    assign signal_eq_122 = signal_select_94 == signal_const_22;
    assign signal_and_101 = signal_eq_139 & signal_eq_122;
    assign signal_and_102 = signal_and_148 & signal_and_101;
    assign signal_mux_51 = signal_and_102 ? signal_mux_65 : signal_mux_50;
    assign signal_eq_123 = signal_select_94 == signal_const_20;
    assign signal_and_103 = signal_eq_141 & signal_eq_123;
    assign signal_and_104 = signal_and_148 & signal_and_103;
    assign signal_mux_52 = signal_and_104 ? signal_mux_39 : signal_mux_51;
    assign signal_eq_124 = signal_select_97 == signal_const_20;
    assign signal_and_105 = host_do_write_state & signal_eq_124;
    assign signal_mux_53 = signal_and_105 ? host_data_low : signal_mux_52;
    assign signal_wire_12 = signal_mux_53;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_67 <= signal_const;
        else
            signal_reg_67 <= signal_wire_12;
    end
    assign signal_const_156 = 8'b00000001;
    assign signal_sub = signal_reg_68 - signal_const_156;
    assign signal_eq_125 = signal_reg_68 == signal_const;
    assign signal_not_27 = ~ signal_eq_125;
    assign signal_eq_126 = signal_select_94 == signal_const_21;
    assign signal_and_106 = signal_eq_146 & signal_eq_126;
    assign signal_and_107 = signal_and_148 & signal_and_106;
    assign signal_and_108 = signal_and_107 & signal_not_27;
    assign signal_mux_54 = signal_and_108 ? signal_sub : signal_reg_68;
    assign signal_eq_127 = signal_select_94 == signal_const_19;
    assign signal_and_109 = signal_eq_139 & signal_eq_127;
    assign signal_and_110 = signal_and_148 & signal_and_109;
    assign signal_mux_55 = signal_and_110 ? signal_mux_65 : signal_mux_54;
    assign signal_eq_128 = signal_select_94 == signal_const_19;
    assign signal_and_111 = signal_eq_141 & signal_eq_128;
    assign signal_and_112 = signal_and_148 & signal_and_111;
    assign signal_mux_56 = signal_and_112 ? signal_select_72 : signal_mux_55;
    assign signal_eq_129 = signal_select_97 == signal_const_19;
    assign signal_and_113 = host_do_write_state & signal_eq_129;
    assign signal_mux_57 = signal_and_113 ? host_data_low : signal_mux_56;
    assign signal_wire_13 = signal_mux_57;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_68 <= signal_const;
        else
            signal_reg_68 <= signal_wire_13;
    end
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_data_low <= signal_const;
        else
            if (host_execute)
                host_data_low <= spi_rx_shift;
    end
    assign signal_select_72 = signal_mux_82[7:0];
    assign signal_select_73 = signal_reg_69[6:0];
    assign signal_cat_10 = { signal_select_73,
                             signal_mux_67 };
    assign signal_select_74 = signal_reg_69[7:1];
    assign signal_cat_11 = { signal_mux_67,
                             signal_select_74 };
    assign signal_mux_58 = signal_eq_134 ? signal_cat_10 : signal_cat_11;
    assign signal_select_75 = signal_reg_69[6:0];
    assign signal_cat_12 = { signal_select_75,
                             gnd };
    assign signal_select_76 = signal_reg_69[7:1];
    assign signal_cat_13 = { gnd,
                             signal_select_76 };
    assign signal_mux_59 = signal_eq_134 ? signal_cat_12 : signal_cat_13;
    assign signal_and_114 = signal_eq_135 & signal_eq_136;
    assign signal_and_115 = signal_and_148 & signal_and_114;
    assign signal_mux_60 = signal_and_115 ? signal_mux_59 : signal_reg_69;
    assign signal_and_116 = signal_eq_137 & signal_eq_136;
    assign signal_and_117 = signal_and_148 & signal_and_116;
    assign signal_mux_61 = signal_and_117 ? signal_mux_58 : signal_mux_60;
    assign signal_eq_130 = signal_select_94 == signal_const_18;
    assign signal_and_118 = signal_eq_139 & signal_eq_130;
    assign signal_and_119 = signal_and_148 & signal_and_118;
    assign signal_mux_62 = signal_and_119 ? signal_mux_65 : signal_mux_61;
    assign signal_eq_131 = signal_select_94 == signal_const_18;
    assign signal_and_120 = signal_eq_141 & signal_eq_131;
    assign signal_and_121 = signal_and_148 & signal_and_120;
    assign signal_mux_63 = signal_and_121 ? signal_select_72 : signal_mux_62;
    assign signal_eq_132 = signal_select_97 == signal_const_18;
    assign signal_and_122 = host_do_write_state & signal_eq_132;
    assign signal_mux_64 = signal_and_122 ? host_data_low : signal_mux_63;
    assign signal_wire_14 = signal_mux_64;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_69 <= signal_const;
        else
            signal_reg_69 <= signal_wire_14;
    end
    assign signal_select_77 = signal_mux_82[2:0];
    always @* begin
        case (signal_select_77)
        0:
            signal_mux_65 <= signal_reg_74;
        1:
            signal_mux_65 <= signal_reg_69;
        2:
            signal_mux_65 <= signal_reg_68;
        3:
            signal_mux_65 <= signal_and_123;
        4:
            signal_mux_65 <= signal_reg_73;
        5:
            signal_mux_65 <= signal_reg_67;
        6:
            signal_mux_65 <= signal_reg_66;
        default:
            signal_mux_65 <= signal_reg_83;
        endcase
    end
    assign signal_select_78 = signal_reg_74[6:0];
    assign signal_cat_14 = { signal_select_78,
                             signal_mux_67 };
    assign signal_select_79 = signal_reg_74[7:1];
    assign signal_select_80 = signal_mux_66[7:7];
    assign signal_select_81 = signal_mux_66[6:6];
    assign signal_select_82 = signal_mux_66[5:5];
    assign signal_select_83 = signal_mux_66[4:4];
    assign signal_select_84 = signal_mux_66[3:3];
    assign signal_select_85 = signal_mux_66[2:2];
    assign signal_select_86 = signal_mux_66[1:1];
    assign signal_const_167 = 8'b10001111;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_70 <= signal_const;
        else
            signal_reg_70 <= signal_wire_28;
    end
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_71 <= signal_const;
        else
            signal_reg_71 <= signal_reg_70;
    end
    assign signal_and_123 = signal_reg_71 & signal_const_167;
    assign signal_wire_15 = uio_in;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_72 <= signal_const;
        else
            signal_reg_72 <= signal_wire_15;
    end
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_73 <= signal_const;
        else
            signal_reg_73 <= signal_reg_72;
    end
    assign signal_select_87 = signal_mux_82[2:2];
    assign signal_eq_133 = signal_select_87 == signal_const_119;
    assign signal_mux_66 = signal_eq_133 ? signal_and_123 : signal_reg_73;
    assign signal_select_88 = signal_mux_66[0:0];
    always @* begin
        case (signal_select_94)
        0:
            signal_mux_67 <= signal_select_88;
        1:
            signal_mux_67 <= signal_select_86;
        2:
            signal_mux_67 <= signal_select_85;
        3:
            signal_mux_67 <= signal_select_84;
        4:
            signal_mux_67 <= signal_select_83;
        5:
            signal_mux_67 <= signal_select_82;
        6:
            signal_mux_67 <= signal_select_81;
        default:
            signal_mux_67 <= signal_select_80;
        endcase
    end
    assign signal_cat_15 = { signal_mux_67,
                             signal_select_79 };
    assign signal_mux_68 = signal_eq_134 ? signal_cat_14 : signal_cat_15;
    assign signal_select_89 = signal_reg_74[6:0];
    assign signal_cat_16 = { signal_select_89,
                             gnd };
    assign signal_select_90 = signal_reg_74[7:1];
    assign signal_cat_17 = { gnd,
                             signal_select_90 };
    assign signal_select_91 = signal_mux_82[1:1];
    assign signal_eq_134 = signal_select_91 == signal_const_119;
    assign signal_mux_69 = signal_eq_134 ? signal_cat_16 : signal_cat_17;
    assign signal_not_28 = ~ signal_eq_136;
    assign signal_eq_135 = signal_select_95 == signal_const_20;
    assign signal_and_124 = signal_eq_135 & signal_not_28;
    assign signal_and_125 = signal_and_148 & signal_and_124;
    assign signal_mux_70 = signal_and_125 ? signal_mux_69 : signal_reg_74;
    assign signal_select_92 = signal_mux_82[0:0];
    assign signal_eq_136 = signal_select_92 == signal_const_119;
    assign signal_not_29 = ~ signal_eq_136;
    assign signal_eq_137 = signal_select_95 == signal_const_19;
    assign signal_and_126 = signal_eq_137 & signal_not_29;
    assign signal_and_127 = signal_and_148 & signal_and_126;
    assign signal_mux_71 = signal_and_127 ? signal_mux_68 : signal_mux_70;
    assign signal_eq_138 = signal_select_94 == signal_const_15;
    assign signal_eq_139 = signal_select_95 == signal_const_22;
    assign signal_and_128 = signal_eq_139 & signal_eq_138;
    assign signal_and_129 = signal_and_148 & signal_and_128;
    assign signal_mux_72 = signal_and_129 ? signal_mux_65 : signal_mux_71;
    assign signal_eq_140 = signal_select_94 == signal_const_15;
    assign signal_eq_141 = signal_select_95 == signal_const_15;
    assign signal_and_130 = signal_eq_141 & signal_eq_140;
    assign signal_and_131 = signal_and_148 & signal_and_130;
    assign signal_mux_73 = signal_and_131 ? signal_select_72 : signal_mux_72;
    assign signal_eq_142 = signal_select_97 == signal_const_15;
    assign signal_and_132 = host_do_write_state & signal_eq_142;
    assign signal_mux_74 = signal_and_132 ? host_data_low : signal_mux_73;
    assign signal_wire_16 = signal_mux_74;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_74 <= signal_const;
        else
            signal_reg_74 <= signal_wire_16;
    end
    assign signal_eq_143 = signal_reg_74 == signal_const;
    assign signal_eq_144 = signal_select_94 == signal_const_18;
    assign signal_and_133 = signal_eq_146 & signal_eq_144;
    assign signal_and_134 = signal_and_133 & signal_eq_143;
    assign signal_eq_145 = signal_select_94 == signal_const_15;
    assign signal_eq_146 = signal_select_95 == signal_const_21;
    assign signal_and_135 = signal_eq_146 & signal_eq_145;
    assign signal_or_16 = signal_and_135 | signal_and_134;
    assign signal_or_17 = signal_or_16 | signal_and_88;
    assign signal_or_18 = signal_or_17 | signal_and_86;
    assign signal_or_19 = signal_or_18 | signal_and_84;
    assign signal_or_20 = signal_or_19 | signal_and_82;
    assign signal_or_21 = signal_or_20 | signal_and_80;
    assign signal_mux_75 = signal_or_21 ? signal_select_32 : signal_mux_23;
    assign signal_add = signal_reg_76 + signal_const_113;
    assign signal_const_184 = 13'b0000000000001;
    assign signal_eq_147 = signal_reg_75 == signal_const_184;
    assign signal_const_185 = 13'b0000000000000;
    assign signal_or_22 = signal_not_42 | host_do_restart;
    assign signal_sub_1 = signal_reg_75 - signal_const_184;
    assign signal_select_93 = signal_mux_82[12:0];
    assign signal_eq_148 = signal_select_93 == signal_const_185;
    assign signal_not_30 = ~ signal_eq_148;
    assign signal_eq_149 = signal_select_95 == signal_const_23;
    assign signal_and_136 = signal_and_148 & signal_eq_149;
    assign signal_and_137 = signal_and_136 & signal_not_30;
    assign signal_mux_76 = signal_and_137 ? signal_select_93 : signal_reg_75;
    assign signal_mux_77 = signal_and_139 ? signal_sub_1 : signal_mux_76;
    assign signal_wire_17 = signal_mux_77;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_75 <= signal_const_185;
        else
            signal_reg_75 <= signal_wire_17;
    end
    assign signal_eq_150 = signal_reg_75 == signal_const_185;
    assign signal_not_31 = ~ signal_eq_150;
    assign signal_not_32 = ~ signal_or_23;
    assign signal_and_138 = signal_not_32 & signal_eq_154;
    assign signal_and_139 = signal_and_138 & signal_not_31;
    assign signal_and_140 = signal_and_139 & signal_eq_147;
    assign signal_mux_78 = signal_and_140 ? signal_add : signal_reg_76;
    assign signal_select_94 = signal_mux_82[12:10];
    assign signal_eq_151 = signal_select_94 == signal_const_15;
    assign signal_select_95 = signal_mux_82[15:13];
    assign signal_eq_152 = signal_select_95 == signal_const_24;
    assign signal_and_141 = signal_eq_152 & signal_eq_151;
    assign signal_not_33 = ~ signal_and_141;
    assign signal_and_142 = signal_and_148 & signal_not_33;
    assign signal_mux_79 = signal_and_142 ? signal_mux_75 : signal_mux_78;
    assign signal_mux_80 = signal_and_144 ? signal_add : signal_mux_79;
    assign signal_wire_18 = signal_mux_80;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_76 <= signal_const_42;
        else
            signal_reg_76 <= signal_wire_18;
    end
    assign signal_mux_81 = host_hold ? signal_select_31 : signal_reg_76;
    always @* begin
        case (signal_mux_81)
        0:
            signal_mux_82 <= signal_reg_63;
        1:
            signal_mux_82 <= signal_reg_62;
        2:
            signal_mux_82 <= signal_reg_61;
        3:
            signal_mux_82 <= signal_reg_60;
        4:
            signal_mux_82 <= signal_reg_59;
        5:
            signal_mux_82 <= signal_reg_58;
        6:
            signal_mux_82 <= signal_reg_57;
        7:
            signal_mux_82 <= signal_reg_56;
        8:
            signal_mux_82 <= signal_reg_55;
        9:
            signal_mux_82 <= signal_reg_54;
        10:
            signal_mux_82 <= signal_reg_53;
        11:
            signal_mux_82 <= signal_reg_52;
        12:
            signal_mux_82 <= signal_reg_51;
        13:
            signal_mux_82 <= signal_reg_50;
        14:
            signal_mux_82 <= signal_reg_49;
        15:
            signal_mux_82 <= signal_reg_48;
        16:
            signal_mux_82 <= signal_reg_47;
        17:
            signal_mux_82 <= signal_reg_46;
        18:
            signal_mux_82 <= signal_reg_45;
        19:
            signal_mux_82 <= signal_reg_44;
        20:
            signal_mux_82 <= signal_reg_43;
        21:
            signal_mux_82 <= signal_reg_42;
        22:
            signal_mux_82 <= signal_reg_41;
        23:
            signal_mux_82 <= signal_reg_40;
        24:
            signal_mux_82 <= signal_reg_39;
        25:
            signal_mux_82 <= signal_reg_38;
        26:
            signal_mux_82 <= signal_reg_37;
        27:
            signal_mux_82 <= signal_reg_36;
        28:
            signal_mux_82 <= signal_reg_35;
        29:
            signal_mux_82 <= signal_reg_34;
        30:
            signal_mux_82 <= signal_reg_33;
        31:
            signal_mux_82 <= signal_reg_32;
        32:
            signal_mux_82 <= signal_reg_31;
        33:
            signal_mux_82 <= signal_reg_30;
        34:
            signal_mux_82 <= signal_reg_29;
        35:
            signal_mux_82 <= signal_reg_28;
        36:
            signal_mux_82 <= signal_reg_27;
        37:
            signal_mux_82 <= signal_reg_26;
        38:
            signal_mux_82 <= signal_reg_25;
        39:
            signal_mux_82 <= signal_reg_24;
        40:
            signal_mux_82 <= signal_reg_23;
        41:
            signal_mux_82 <= signal_reg_22;
        42:
            signal_mux_82 <= signal_reg_21;
        43:
            signal_mux_82 <= signal_reg_20;
        44:
            signal_mux_82 <= signal_reg_19;
        45:
            signal_mux_82 <= signal_reg_18;
        46:
            signal_mux_82 <= signal_reg_17;
        47:
            signal_mux_82 <= signal_reg_16;
        48:
            signal_mux_82 <= signal_reg_15;
        49:
            signal_mux_82 <= signal_reg_14;
        50:
            signal_mux_82 <= signal_reg_13;
        51:
            signal_mux_82 <= signal_reg_12;
        52:
            signal_mux_82 <= signal_reg_11;
        53:
            signal_mux_82 <= signal_reg_10;
        54:
            signal_mux_82 <= signal_reg_9;
        55:
            signal_mux_82 <= signal_reg_8;
        56:
            signal_mux_82 <= signal_reg_7;
        57:
            signal_mux_82 <= signal_reg_6;
        58:
            signal_mux_82 <= signal_reg_5;
        59:
            signal_mux_82 <= signal_reg_4;
        60:
            signal_mux_82 <= signal_reg_3;
        61:
            signal_mux_82 <= signal_reg_2;
        62:
            signal_mux_82 <= signal_reg_1;
        default:
            signal_mux_82 <= signal_reg;
        endcase
    end
    assign signal_select_96 = signal_mux_82[15:13];
    always @* begin
        case (signal_select_96)
        0:
            signal_mux_83 <= signal_or_11;
        1:
            signal_mux_83 <= signal_not_13;
        2:
            signal_mux_83 <= signal_not_12;
        3:
            signal_mux_83 <= signal_or_7;
        4:
            signal_mux_83 <= signal_or_6;
        5:
            signal_mux_83 <= signal_or_4;
        6:
            signal_mux_83 <= gnd;
        default:
            signal_mux_83 <= signal_or_2;
        endcase
    end
    assign signal_and_143 = signal_and_147 & signal_mux_83;
    assign signal_mux_84 = signal_and_143 ? signal_const_30 : signal_mux_19;
    assign signal_eq_153 = signal_reg_77 == signal_const_31;
    assign signal_and_144 = host_do_resume & signal_eq_153;
    assign signal_mux_85 = signal_and_144 ? signal_const_4 : signal_mux_84;
    assign signal_wire_19 = signal_mux_85;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_77 <= signal_const_4;
        else
            signal_reg_77 <= signal_wire_19;
    end
    assign signal_eq_154 = signal_reg_77 == signal_const_4;
    assign signal_and_145 = host_accepted & signal_eq_164;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_do_write_instr <= gnd;
        else
            host_do_write_instr <= signal_and_145;
    end
    assign signal_or_23 = host_do_write_instr | host_hold;
    assign signal_not_34 = ~ signal_or_23;
    assign signal_and_146 = signal_not_34 & signal_eq_154;
    assign signal_and_147 = signal_and_146 & signal_not_5;
    assign signal_and_148 = signal_and_147 & signal_not_4;
    assign signal_and_149 = signal_and_148 & signal_and_7;
    assign signal_mux_86 = signal_and_149 ? signal_mux_8 : signal_mux_18;
    assign signal_select_97 = host_address[2:0];
    assign signal_eq_155 = signal_select_97 == signal_const_22;
    assign signal_const_196 = 8'b00000010;
    assign signal_const_197 = 8'b00000100;
    assign signal_const_198 = 8'b00000011;
    assign signal_and_150 = host_accepted & signal_eq_167;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_do_stop <= gnd;
        else
            host_do_stop <= signal_and_150;
    end
    assign signal_or_24 = host_do_stop | signal_and_152;
    assign signal_mux_87 = signal_or_24 ? vdd : host_hold;
    assign signal_and_151 = host_accepted & signal_eq_165;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_do_resume <= gnd;
        else
            host_do_resume <= signal_and_151;
    end
    assign signal_and_152 = host_accepted & signal_eq_166;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_do_restart <= gnd;
        else
            host_do_restart <= signal_and_152;
    end
    assign signal_or_25 = host_do_restart | host_do_resume;
    assign signal_mux_88 = signal_or_25 ? gnd : signal_mux_87;
    assign signal_wire_20 = signal_mux_88;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_hold <= vdd;
        else
            host_hold <= signal_wire_20;
    end
    assign signal_not_35 = ~ host_hold;
    assign signal_or_26 = signal_eq_164 | signal_eq_163;
    assign signal_or_27 = signal_or_26 | signal_eq_161;
    assign signal_or_28 = signal_or_27 | signal_eq_165;
    assign host_bad_hold = signal_or_28 & signal_not_35;
    assign signal_mux_89 = host_bad_hold ? signal_const_198 : signal_const;
    assign signal_eq_156 = host_data_high == signal_const;
    assign signal_not_36 = ~ signal_eq_156;
    assign signal_and_153 = signal_eq_161 & signal_not_36;
    assign signal_or_29 = signal_eq_163 | signal_eq_162;
    assign signal_and_154 = signal_or_29 & signal_not_37;
    assign signal_eq_157 = spi_byte_index == signal_const_19;
    assign signal_and_155 = spi_byte_valid & signal_eq_157;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_data_high <= signal_const;
        else
            if (signal_and_155)
                host_data_high <= spi_rx_shift;
    end
    assign signal_cat_18 = { host_data_high,
                             spi_rx_shift };
    assign signal_eq_158 = signal_cat_18 == signal_const_2;
    assign signal_not_37 = ~ signal_eq_158;
    assign signal_eq_159 = host_address == signal_const;
    assign signal_not_38 = ~ signal_eq_159;
    assign signal_or_30 = signal_not_38 | signal_not_37;
    assign signal_or_31 = signal_eq_169 | signal_eq_167;
    assign signal_or_32 = signal_or_31 | signal_eq_166;
    assign signal_or_33 = signal_or_32 | signal_eq_165;
    assign signal_and_156 = signal_or_33 & signal_or_30;
    assign signal_or_34 = signal_and_156 | signal_and_154;
    assign host_bad_reserved = signal_or_34 | signal_and_153;
    assign signal_mux_90 = host_bad_reserved ? signal_const_197 : signal_mux_89;
    assign signal_const_205 = 8'b00000101;
    assign signal_lt = signal_const_205 < host_address;
    assign signal_or_35 = signal_eq_162 | signal_eq_161;
    assign signal_and_157 = signal_or_35 & signal_lt;
    assign signal_eq_160 = spi_byte_index == signal_const_18;
    assign signal_and_158 = spi_byte_valid & signal_eq_160;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_address <= signal_const;
        else
            if (signal_and_158)
                host_address <= spi_rx_shift;
    end
    assign signal_const_208 = 8'b00111111;
    assign signal_lt_1 = signal_const_208 < host_address;
    assign signal_or_36 = signal_eq_164 | signal_eq_163;
    assign signal_and_159 = signal_or_36 & signal_lt_1;
    assign host_bad_address = signal_and_159 | signal_and_157;
    assign signal_mux_91 = host_bad_address ? signal_const_196 : signal_mux_90;
    assign signal_const_209 = 8'b00100001;
    assign signal_eq_161 = host_command == signal_const_209;
    assign signal_const_210 = 8'b00100000;
    assign signal_eq_162 = host_command == signal_const_210;
    assign signal_const_211 = 8'b00010001;
    assign signal_eq_163 = host_command == signal_const_211;
    assign signal_const_212 = 8'b00010000;
    assign signal_eq_164 = host_command == signal_const_212;
    assign signal_eq_165 = host_command == signal_const_198;
    assign signal_eq_166 = host_command == signal_const_196;
    assign signal_eq_167 = host_command == signal_const_156;
    assign signal_eq_168 = spi_byte_index == signal_const_15;
    assign signal_and_160 = spi_byte_valid & signal_eq_168;
    assign signal_select_98 = signal_wire_28[6:6];
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_78 <= gnd;
        else
            signal_reg_78 <= signal_select_98;
    end
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_mosi <= gnd;
        else
            host_mosi <= signal_reg_78;
    end
    assign signal_select_99 = spi_rx_shift[6:0];
    assign signal_cat_19 = { signal_select_99,
                             host_mosi };
    assign signal_mux_92 = spi_sample ? signal_cat_19 : spi_rx_shift;
    assign signal_mux_93 = spi_cs_n ? signal_const : signal_mux_92;
    assign signal_wire_21 = signal_mux_93;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            spi_rx_shift <= signal_const;
        else
            spi_rx_shift <= signal_wire_21;
    end
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_command <= signal_const;
        else
            if (signal_and_160)
                host_command <= spi_rx_shift;
    end
    assign signal_eq_169 = host_command == signal_const;
    assign signal_or_37 = signal_eq_169 | signal_eq_167;
    assign signal_or_38 = signal_or_37 | signal_eq_166;
    assign signal_or_39 = signal_or_38 | signal_eq_165;
    assign signal_or_40 = signal_or_39 | signal_eq_164;
    assign signal_or_41 = signal_or_40 | signal_eq_163;
    assign signal_or_42 = signal_or_41 | signal_eq_162;
    assign signal_or_43 = signal_or_42 | signal_eq_161;
    assign host_bad_command = ~ signal_or_43;
    assign host_result = host_bad_command ? signal_const_156 : signal_mux_91;
    assign signal_eq_170 = host_result == signal_const;
    assign signal_mux_94 = spi_byte_completed ? spi_byte_count : spi_byte_index;
    assign signal_wire_22 = signal_mux_94;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            spi_byte_index <= signal_const_15;
        else
            spi_byte_index <= signal_wire_22;
    end
    assign signal_eq_171 = spi_byte_index == signal_const_20;
    assign signal_add_1 = spi_bit_count + signal_const_18;
    assign signal_mux_95 = spi_sample ? signal_add_1 : spi_bit_count;
    assign signal_mux_96 = spi_cs_n ? signal_const_15 : signal_mux_95;
    assign signal_wire_23 = signal_mux_96;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            spi_bit_count <= signal_const_15;
        else
            spi_bit_count <= signal_wire_23;
    end
    assign signal_eq_172 = spi_bit_count == signal_const_24;
    assign signal_add_2 = spi_byte_count + signal_const_18;
    assign signal_mux_97 = spi_byte_completed ? signal_add_2 : spi_byte_count;
    assign signal_mux_98 = spi_cs_n ? signal_const_15 : signal_mux_97;
    assign signal_wire_24 = signal_mux_98;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            spi_byte_count <= signal_const_15;
        else
            spi_byte_count <= signal_wire_24;
    end
    assign spi_frame_full = spi_byte_count == signal_const_24;
    assign signal_not_39 = ~ spi_frame_full;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            spi_sclk_prev <= gnd;
        else
            spi_sclk_prev <= host_sclk;
    end
    assign signal_not_40 = ~ spi_sclk_prev;
    assign signal_select_100 = signal_wire_28[5:5];
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_79 <= gnd;
        else
            signal_reg_79 <= signal_select_100;
    end
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_sclk <= gnd;
        else
            host_sclk <= signal_reg_79;
    end
    assign gnd = 1'b0;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_80 <= gnd;
        else
            signal_reg_80 <= vdd;
    end
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_81 <= gnd;
        else
            signal_reg_81 <= signal_reg_80;
    end
    assign signal_and_161 = signal_reg_81 & host_cs_n;
    assign signal_or_44 = host_ready | signal_and_161;
    assign signal_wire_25 = signal_or_44;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_ready <= gnd;
        else
            host_ready <= signal_wire_25;
    end
    assign signal_not_41 = ~ host_ready;
    assign vdd = 1'b1;
    assign signal_wire_26 = rst_n;
    assign signal_not_42 = ~ signal_wire_26;
    assign signal_wire_27 = clk;
    assign signal_wire_28 = ui_in;
    assign signal_select_101 = signal_wire_28[4:4];
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            signal_reg_82 <= vdd;
        else
            signal_reg_82 <= signal_select_101;
    end
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_cs_n <= vdd;
        else
            host_cs_n <= signal_reg_82;
    end
    assign spi_cs_n = host_cs_n | signal_not_41;
    assign spi_selected = ~ spi_cs_n;
    assign signal_and_162 = spi_selected & host_sclk;
    assign spi_rise = signal_and_162 & signal_not_40;
    assign spi_sample = spi_rise & signal_not_39;
    assign spi_byte_completed = spi_sample & signal_eq_172;
    assign signal_wire_29 = spi_byte_completed;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            spi_byte_valid <= gnd;
        else
            spi_byte_valid <= signal_wire_29;
    end
    assign host_execute = spi_byte_valid & signal_eq_171;
    assign host_accepted = host_execute & signal_eq_170;
    assign signal_and_163 = host_accepted & signal_eq_161;
    always @(posedge signal_wire_27) begin
        if (signal_not_42)
            host_do_write_state <= gnd;
        else
            host_do_write_state <= signal_and_163;
    end
    assign signal_and_164 = host_do_write_state & signal_eq_155;
    assign signal_mux_99 = signal_and_164 ? host_data_low : signal_mux_86;
    assign signal_wire_30 = signal_mux_99;
    always @(posedge signal_wire_27) begin
        if (signal_or_22)
            signal_reg_83 <= signal_const;
        else
            signal_reg_83 <= signal_wire_30;
    end
    assign signal_select_102 = signal_reg_83[7:7];
    assign signal_cat_20 = { signal_select_102,
                             signal_select_9,
                             signal_select_8,
                             signal_select_7,
                             signal_select_6,
                             signal_select_5,
                             host_miso,
                             signal_select };
    assign uo_out = signal_cat_20;
    assign uio_out = signal_reg_67;
    assign uio_oe = signal_reg_66;

endmodule

