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
    wire signal_select_1;
    wire signal_select_2;
    wire signal_select_3;
    wire [1:0] signal_select_4;
    reg signal_mux;
    wire signal_select_5;
    wire signal_select_6;
    wire signal_select_7;
    wire signal_select_8;
    wire [1:0] signal_select_9;
    reg signal_mux_1;
    wire signal_select_10;
    wire signal_select_11;
    wire signal_select_12;
    wire signal_select_13;
    wire [1:0] signal_select_14;
    reg signal_mux_2;
    wire signal_select_15;
    wire signal_select_16;
    wire signal_select_17;
    wire signal_select_18;
    wire [1:0] signal_select_19;
    reg signal_mux_3;
    wire signal_select_20;
    wire signal_select_21;
    wire signal_select_22;
    wire signal_select_23;
    wire [1:0] signal_select_24;
    reg signal_mux_4;
    wire signal_select_25;
    wire signal_select_26;
    wire signal_select_27;
    wire signal_select_28;
    wire [1:0] signal_select_29;
    reg signal_mux_5;
    wire signal_select_30;
    wire signal_select_31;
    wire signal_select_32;
    wire signal_select_33;
    wire [1:0] signal_select_34;
    reg signal_mux_6;
    wire signal_select_35;
    wire signal_select_36;
    wire signal_select_37;
    wire signal_select_38;
    wire [1:0] signal_select_39;
    reg signal_mux_7;
    wire [7:0] signal_cat;
    wire signal_select_40;
    wire signal_select_41;
    wire signal_select_42;
    wire signal_select_43;
    wire [1:0] signal_select_44;
    reg signal_mux_8;
    wire signal_select_45;
    wire signal_select_46;
    wire signal_select_47;
    wire signal_select_48;
    wire [1:0] signal_select_49;
    reg signal_mux_9;
    wire signal_select_50;
    wire signal_select_51;
    wire signal_select_52;
    wire signal_select_53;
    wire [1:0] signal_select_54;
    reg signal_mux_10;
    wire signal_select_55;
    wire signal_select_56;
    wire signal_select_57;
    wire signal_select_58;
    wire [1:0] signal_select_59;
    reg signal_mux_11;
    wire signal_select_60;
    wire signal_select_61;
    wire signal_select_62;
    wire signal_select_63;
    wire [1:0] signal_select_64;
    reg signal_mux_12;
    wire signal_select_65;
    wire signal_select_66;
    wire signal_select_67;
    wire signal_select_68;
    wire [1:0] signal_select_69;
    reg signal_mux_13;
    wire signal_select_70;
    wire signal_select_71;
    wire signal_select_72;
    wire signal_select_73;
    wire [1:0] signal_select_74;
    reg signal_mux_14;
    wire signal_select_75;
    wire signal_select_76;
    wire signal_select_77;
    wire signal_select_78;
    wire [1:0] signal_select_79;
    reg signal_mux_15;
    wire [7:0] signal_cat_1;
    wire signal_select_80;
    wire signal_not;
    wire [7:0] signal_const;
    wire [7:0] signal_select_81;
    wire [15:0] signal_const_2;
    wire [1:0] signal_wire;
    wire [1:0] signal_wire_1;
    wire [1:0] signal_wire_2;
    wire [1:0] signal_wire_3;
    reg [1:0] signal_mux_16;
    wire [2:0] signal_cat_2;
    wire [4:0] signal_const_3;
    wire [7:0] signal_cat_3;
    wire [5:0] signal_wire_4;
    wire [5:0] signal_wire_5;
    wire [5:0] signal_wire_6;
    wire [5:0] signal_wire_7;
    reg [5:0] signal_mux_17;
    wire [13:0] signal_cat_4;
    wire [1:0] signal_const_4;
    wire [15:0] signal_cat_5;
    wire [15:0] signal_wire_8;
    wire [15:0] signal_wire_9;
    wire [15:0] signal_wire_10;
    wire [15:0] signal_wire_11;
    reg [15:0] signal_mux_18;
    reg [7:0] signal_mux_19;
    wire [7:0] signal_wire_12;
    wire [7:0] signal_wire_13;
    wire [7:0] signal_wire_14;
    wire [7:0] signal_wire_15;
    reg [7:0] signal_mux_20;
    wire [7:0] signal_wire_16;
    wire [7:0] signal_wire_17;
    wire [7:0] signal_wire_18;
    wire [7:0] signal_wire_19;
    reg [7:0] signal_mux_21;
    wire [7:0] signal_wire_20;
    wire [7:0] signal_wire_21;
    wire [7:0] signal_wire_22;
    wire [7:0] signal_wire_23;
    reg [7:0] signal_mux_22;
    wire [7:0] signal_wire_24;
    wire [7:0] signal_wire_25;
    wire [7:0] signal_wire_26;
    wire [7:0] signal_wire_27;
    reg [7:0] signal_mux_23;
    wire [7:0] signal_wire_28;
    wire [7:0] signal_wire_29;
    wire [7:0] signal_wire_30;
    wire [7:0] signal_wire_31;
    reg [7:0] signal_mux_24;
    reg [7:0] signal_mux_25;
    wire [15:0] signal_cat_6;
    wire signal_and;
    reg [15:0] host_uio_owners;
    wire signal_select_82;
    wire [15:0] signal_mux_26;
    wire [15:0] signal_mux_27;
    wire [15:0] signal_mux_28;
    wire [15:0] signal_mux_29;
    wire [15:0] signal_mux_30;
    wire [15:0] signal_mux_31;
    reg [15:0] host_response;
    wire [7:0] signal_select_83;
    reg [7:0] host_result_reg;
    reg [7:0] host_tx_byte;
    wire [7:0] signal_wire_32;
    wire [6:0] signal_select_84;
    wire [7:0] signal_cat_7;
    wire [2:0] signal_const_16;
    wire spi_tx_byte_boundary;
    wire [7:0] signal_mux_32;
    wire signal_not_1;
    wire signal_not_2;
    wire signal_and_1;
    wire spi_fall;
    wire signal_and_2;
    wire [7:0] signal_mux_33;
    wire [7:0] signal_mux_34;
    wire [7:0] signal_wire_33;
    reg [7:0] spi_tx_shift;
    wire signal_select_85;
    wire host_miso;
    wire signal_select_86;
    wire signal_select_87;
    wire signal_select_88;
    wire signal_select_89;
    wire signal_select_90;
    wire signal_select_91;
    wire signal_select_92;
    wire signal_select_93;
    wire signal_select_94;
    wire [1:0] signal_select_95;
    reg signal_mux_35;
    wire signal_select_96;
    wire signal_select_97;
    wire signal_select_98;
    wire signal_select_99;
    wire [1:0] signal_select_100;
    reg signal_mux_36;
    wire signal_select_101;
    wire signal_select_102;
    wire signal_select_103;
    wire signal_select_104;
    wire [1:0] signal_select_105;
    reg signal_mux_37;
    wire signal_select_106;
    wire signal_select_107;
    wire signal_select_108;
    wire signal_select_109;
    wire [1:0] signal_select_110;
    reg signal_mux_38;
    wire signal_select_111;
    wire signal_select_112;
    wire signal_select_113;
    wire signal_select_114;
    wire [1:0] signal_select_115;
    reg signal_mux_39;
    wire signal_select_116;
    wire signal_select_117;
    wire signal_select_118;
    wire signal_select_119;
    wire [1:0] signal_select_120;
    reg signal_mux_40;
    wire signal_select_121;
    wire signal_select_122;
    wire signal_select_123;
    wire signal_select_124;
    wire [1:0] signal_select_125;
    reg signal_mux_41;
    wire [7:0] signal_xor;
    wire [7:0] signal_not_3;
    wire [7:0] signal_and_3;
    wire [7:0] signal_or;
    reg [7:0] signal_mux_42;
    wire signal_select_126;
    wire signal_eq;
    wire signal_mux_43;
    wire signal_select_127;
    wire [2:0] signal_const_19;
    wire signal_eq_1;
    wire signal_mux_44;
    wire signal_select_128;
    wire [2:0] signal_const_20;
    wire signal_eq_2;
    wire signal_mux_45;
    wire signal_select_129;
    wire [2:0] signal_const_21;
    wire signal_eq_3;
    wire signal_mux_46;
    wire signal_select_130;
    wire [2:0] signal_const_22;
    wire signal_eq_4;
    wire signal_mux_47;
    wire signal_select_131;
    wire [2:0] signal_const_23;
    wire signal_eq_5;
    wire signal_mux_48;
    wire signal_select_132;
    wire [2:0] signal_const_24;
    wire signal_eq_6;
    wire signal_mux_49;
    wire signal_select_133;
    wire [2:0] signal_const_25;
    wire signal_eq_7;
    wire signal_mux_50;
    wire [7:0] signal_cat_8;
    wire signal_and_4;
    wire signal_and_5;
    wire [7:0] signal_mux_51;
    wire signal_eq_8;
    wire signal_and_6;
    wire signal_and_7;
    wire [7:0] signal_mux_52;
    wire signal_eq_9;
    wire signal_and_8;
    wire signal_not_4;
    wire signal_not_5;
    wire [1:0] signal_const_31;
    wire [1:0] signal_const_32;
    wire signal_and_9;
    wire [1:0] signal_mux_53;
    wire [9:0] signal_const_33;
    wire [9:0] signal_select_134;
    wire signal_eq_10;
    wire signal_not_6;
    wire signal_eq_11;
    wire [2:0] signal_select_135;
    wire signal_eq_12;
    wire signal_or_1;
    wire signal_not_7;
    wire signal_or_2;
    wire [6:0] signal_const_36;
    wire [6:0] signal_select_136;
    wire signal_eq_13;
    wire signal_not_8;
    wire signal_eq_14;
    wire [2:0] signal_select_137;
    wire signal_eq_15;
    wire signal_or_3;
    wire signal_or_4;
    wire [3:0] signal_const_39;
    wire [3:0] signal_select_138;
    wire signal_eq_16;
    wire signal_not_9;
    wire signal_eq_17;
    wire signal_eq_18;
    wire signal_or_5;
    wire signal_not_10;
    wire signal_and_10;
    wire [2:0] signal_select_139;
    wire signal_eq_19;
    wire signal_or_6;
    wire signal_select_140;
    wire signal_select_141;
    wire signal_and_11;
    wire [5:0] signal_const_43;
    wire [5:0] signal_select_142;
    wire signal_eq_20;
    wire signal_not_11;
    wire signal_or_7;
    wire [6:0] signal_select_143;
    wire signal_eq_21;
    wire signal_not_12;
    wire [6:0] signal_select_144;
    wire signal_eq_22;
    wire signal_not_13;
    wire [1:0] signal_select_145;
    wire signal_eq_23;
    wire signal_not_14;
    wire signal_eq_24;
    wire signal_eq_25;
    wire signal_eq_26;
    wire signal_or_8;
    wire signal_or_9;
    wire signal_and_12;
    wire signal_eq_27;
    wire [2:0] signal_select_146;
    wire signal_eq_28;
    wire signal_or_10;
    wire signal_or_11;
    wire [5:0] signal_const_52;
    wire signal_eq_29;
    wire signal_and_13;
    reg [15:0] signal_reg;
    wire [5:0] signal_const_53;
    wire signal_eq_30;
    wire signal_and_14;
    reg [15:0] signal_reg_1;
    wire [5:0] signal_const_54;
    wire signal_eq_31;
    wire signal_and_15;
    reg [15:0] signal_reg_2;
    wire [5:0] signal_const_55;
    wire signal_eq_32;
    wire signal_and_16;
    reg [15:0] signal_reg_3;
    wire [5:0] signal_const_56;
    wire signal_eq_33;
    wire signal_and_17;
    reg [15:0] signal_reg_4;
    wire [5:0] signal_const_57;
    wire signal_eq_34;
    wire signal_and_18;
    reg [15:0] signal_reg_5;
    wire [5:0] signal_const_58;
    wire signal_eq_35;
    wire signal_and_19;
    reg [15:0] signal_reg_6;
    wire [5:0] signal_const_59;
    wire signal_eq_36;
    wire signal_and_20;
    reg [15:0] signal_reg_7;
    wire [5:0] signal_const_60;
    wire signal_eq_37;
    wire signal_and_21;
    reg [15:0] signal_reg_8;
    wire [5:0] signal_const_61;
    wire signal_eq_38;
    wire signal_and_22;
    reg [15:0] signal_reg_9;
    wire [5:0] signal_const_62;
    wire signal_eq_39;
    wire signal_and_23;
    reg [15:0] signal_reg_10;
    wire [5:0] signal_const_63;
    wire signal_eq_40;
    wire signal_and_24;
    reg [15:0] signal_reg_11;
    wire [5:0] signal_const_64;
    wire signal_eq_41;
    wire signal_and_25;
    reg [15:0] signal_reg_12;
    wire [5:0] signal_const_65;
    wire signal_eq_42;
    wire signal_and_26;
    reg [15:0] signal_reg_13;
    wire [5:0] signal_const_66;
    wire signal_eq_43;
    wire signal_and_27;
    reg [15:0] signal_reg_14;
    wire [5:0] signal_const_67;
    wire signal_eq_44;
    wire signal_and_28;
    reg [15:0] signal_reg_15;
    wire [5:0] signal_const_68;
    wire signal_eq_45;
    wire signal_and_29;
    reg [15:0] signal_reg_16;
    wire [5:0] signal_const_69;
    wire signal_eq_46;
    wire signal_and_30;
    reg [15:0] signal_reg_17;
    wire [5:0] signal_const_70;
    wire signal_eq_47;
    wire signal_and_31;
    reg [15:0] signal_reg_18;
    wire [5:0] signal_const_71;
    wire signal_eq_48;
    wire signal_and_32;
    reg [15:0] signal_reg_19;
    wire [5:0] signal_const_72;
    wire signal_eq_49;
    wire signal_and_33;
    reg [15:0] signal_reg_20;
    wire [5:0] signal_const_73;
    wire signal_eq_50;
    wire signal_and_34;
    reg [15:0] signal_reg_21;
    wire [5:0] signal_const_74;
    wire signal_eq_51;
    wire signal_and_35;
    reg [15:0] signal_reg_22;
    wire [5:0] signal_const_75;
    wire signal_eq_52;
    wire signal_and_36;
    reg [15:0] signal_reg_23;
    wire [5:0] signal_const_76;
    wire signal_eq_53;
    wire signal_and_37;
    reg [15:0] signal_reg_24;
    wire [5:0] signal_const_77;
    wire signal_eq_54;
    wire signal_and_38;
    reg [15:0] signal_reg_25;
    wire [5:0] signal_const_78;
    wire signal_eq_55;
    wire signal_and_39;
    reg [15:0] signal_reg_26;
    wire [5:0] signal_const_79;
    wire signal_eq_56;
    wire signal_and_40;
    reg [15:0] signal_reg_27;
    wire [5:0] signal_const_80;
    wire signal_eq_57;
    wire signal_and_41;
    reg [15:0] signal_reg_28;
    wire [5:0] signal_const_81;
    wire signal_eq_58;
    wire signal_and_42;
    reg [15:0] signal_reg_29;
    wire [5:0] signal_const_82;
    wire signal_eq_59;
    wire signal_and_43;
    reg [15:0] signal_reg_30;
    wire [5:0] signal_const_83;
    wire signal_eq_60;
    wire signal_and_44;
    reg [15:0] signal_reg_31;
    wire [5:0] signal_const_84;
    wire signal_eq_61;
    wire signal_and_45;
    reg [15:0] signal_reg_32;
    wire [5:0] signal_const_85;
    wire signal_eq_62;
    wire signal_and_46;
    reg [15:0] signal_reg_33;
    wire [5:0] signal_const_86;
    wire signal_eq_63;
    wire signal_and_47;
    reg [15:0] signal_reg_34;
    wire [5:0] signal_const_87;
    wire signal_eq_64;
    wire signal_and_48;
    reg [15:0] signal_reg_35;
    wire [5:0] signal_const_88;
    wire signal_eq_65;
    wire signal_and_49;
    reg [15:0] signal_reg_36;
    wire [5:0] signal_const_89;
    wire signal_eq_66;
    wire signal_and_50;
    reg [15:0] signal_reg_37;
    wire [5:0] signal_const_90;
    wire signal_eq_67;
    wire signal_and_51;
    reg [15:0] signal_reg_38;
    wire [5:0] signal_const_91;
    wire signal_eq_68;
    wire signal_and_52;
    reg [15:0] signal_reg_39;
    wire [5:0] signal_const_92;
    wire signal_eq_69;
    wire signal_and_53;
    reg [15:0] signal_reg_40;
    wire [5:0] signal_const_93;
    wire signal_eq_70;
    wire signal_and_54;
    reg [15:0] signal_reg_41;
    wire [5:0] signal_const_94;
    wire signal_eq_71;
    wire signal_and_55;
    reg [15:0] signal_reg_42;
    wire [5:0] signal_const_95;
    wire signal_eq_72;
    wire signal_and_56;
    reg [15:0] signal_reg_43;
    wire [5:0] signal_const_96;
    wire signal_eq_73;
    wire signal_and_57;
    reg [15:0] signal_reg_44;
    wire [5:0] signal_const_97;
    wire signal_eq_74;
    wire signal_and_58;
    reg [15:0] signal_reg_45;
    wire [5:0] signal_const_98;
    wire signal_eq_75;
    wire signal_and_59;
    reg [15:0] signal_reg_46;
    wire [5:0] signal_const_99;
    wire signal_eq_76;
    wire signal_and_60;
    reg [15:0] signal_reg_47;
    wire [5:0] signal_const_100;
    wire signal_eq_77;
    wire signal_and_61;
    reg [15:0] signal_reg_48;
    wire [5:0] signal_const_101;
    wire signal_eq_78;
    wire signal_and_62;
    reg [15:0] signal_reg_49;
    wire [5:0] signal_const_102;
    wire signal_eq_79;
    wire signal_and_63;
    reg [15:0] signal_reg_50;
    wire [5:0] signal_const_103;
    wire signal_eq_80;
    wire signal_and_64;
    reg [15:0] signal_reg_51;
    wire [5:0] signal_const_104;
    wire signal_eq_81;
    wire signal_and_65;
    reg [15:0] signal_reg_52;
    wire [5:0] signal_const_105;
    wire signal_eq_82;
    wire signal_and_66;
    reg [15:0] signal_reg_53;
    wire [5:0] signal_const_106;
    wire signal_eq_83;
    wire signal_and_67;
    reg [15:0] signal_reg_54;
    wire [5:0] signal_const_107;
    wire signal_eq_84;
    wire signal_and_68;
    reg [15:0] signal_reg_55;
    wire [5:0] signal_const_108;
    wire signal_eq_85;
    wire signal_and_69;
    reg [15:0] signal_reg_56;
    wire [5:0] signal_const_109;
    wire signal_eq_86;
    wire signal_and_70;
    reg [15:0] signal_reg_57;
    wire [5:0] signal_const_110;
    wire signal_eq_87;
    wire signal_and_71;
    reg [15:0] signal_reg_58;
    wire [5:0] signal_const_111;
    wire signal_eq_88;
    wire signal_and_72;
    reg [15:0] signal_reg_59;
    wire [5:0] signal_const_112;
    wire signal_eq_89;
    wire signal_and_73;
    reg [15:0] signal_reg_60;
    wire [5:0] signal_const_113;
    wire signal_eq_90;
    wire signal_and_74;
    reg [15:0] signal_reg_61;
    wire [5:0] signal_const_114;
    wire signal_eq_91;
    wire signal_and_75;
    reg [15:0] signal_reg_62;
    wire signal_eq_92;
    wire signal_and_76;
    wire [15:0] signal_const_116;
    reg [15:0] signal_reg_63;
    wire [5:0] signal_select_147;
    wire signal_not_15;
    wire signal_and_77;
    wire signal_select_148;
    wire signal_select_149;
    wire signal_select_150;
    wire signal_select_151;
    wire signal_select_152;
    wire signal_select_153;
    wire signal_select_154;
    reg [7:0] signal_reg_64;
    reg [7:0] signal_reg_65;
    wire signal_const_120;
    wire signal_eq_93;
    wire [7:0] signal_mux_54;
    wire signal_select_155;
    reg signal_mux_55;
    wire signal_not_16;
    wire signal_and_78;
    wire signal_not_17;
    wire [1:0] signal_select_156;
    reg signal_mux_56;
    wire signal_not_18;
    wire signal_eq_94;
    wire signal_and_79;
    wire signal_or_12;
    wire [5:0] signal_mux_57;
    wire signal_eq_95;
    wire signal_and_80;
    wire signal_and_81;
    wire signal_select_157;
    wire signal_select_158;
    wire signal_select_159;
    wire signal_select_160;
    wire signal_select_161;
    wire signal_select_162;
    wire signal_select_163;
    wire signal_select_164;
    wire signal_eq_96;
    wire [7:0] signal_mux_58;
    wire signal_select_165;
    wire [2:0] signal_select_166;
    reg signal_mux_59;
    wire signal_not_19;
    wire signal_eq_97;
    wire signal_and_82;
    wire signal_and_83;
    wire signal_eq_98;
    wire signal_not_20;
    wire signal_and_84;
    wire signal_and_85;
    wire signal_eq_99;
    wire signal_eq_100;
    wire signal_and_86;
    wire signal_and_87;
    wire signal_eq_101;
    wire signal_eq_102;
    wire signal_and_88;
    wire signal_and_89;
    wire [7:0] signal_xor_1;
    wire [7:0] signal_not_21;
    wire [7:0] signal_and_90;
    wire [7:0] signal_or_13;
    reg [7:0] signal_mux_60;
    wire signal_select_167;
    wire signal_eq_103;
    wire signal_mux_61;
    wire signal_select_168;
    wire signal_eq_104;
    wire signal_mux_62;
    wire signal_select_169;
    wire signal_eq_105;
    wire signal_mux_63;
    wire signal_select_170;
    wire signal_eq_106;
    wire signal_mux_64;
    wire signal_select_171;
    wire signal_eq_107;
    wire signal_mux_65;
    wire signal_select_172;
    wire signal_eq_108;
    wire signal_mux_66;
    wire signal_select_173;
    wire signal_eq_109;
    wire signal_mux_67;
    wire signal_not_22;
    wire signal_select_174;
    wire signal_eq_110;
    wire signal_mux_68;
    wire [7:0] signal_cat_9;
    wire signal_and_91;
    wire signal_and_92;
    wire [7:0] signal_mux_69;
    wire signal_eq_111;
    wire signal_and_93;
    wire signal_and_94;
    wire [7:0] signal_mux_70;
    wire signal_eq_112;
    wire signal_and_95;
    wire signal_and_96;
    wire [7:0] signal_mux_71;
    wire signal_eq_113;
    wire signal_and_97;
    wire [7:0] signal_mux_72;
    wire [7:0] signal_wire_34;
    reg [7:0] signal_reg_66;
    wire [7:0] signal_xor_2;
    wire [7:0] signal_not_23;
    wire [7:0] signal_and_98;
    wire [7:0] signal_or_14;
    wire [1:0] signal_select_175;
    reg [7:0] signal_mux_73;
    wire signal_select_176;
    wire signal_eq_114;
    wire signal_mux_74;
    wire signal_select_177;
    wire signal_eq_115;
    wire signal_mux_75;
    wire signal_select_178;
    wire signal_eq_116;
    wire signal_mux_76;
    wire signal_select_179;
    wire signal_eq_117;
    wire signal_mux_77;
    wire signal_select_180;
    wire signal_eq_118;
    wire signal_mux_78;
    wire signal_select_181;
    wire signal_eq_119;
    wire signal_mux_79;
    wire signal_select_182;
    wire signal_eq_120;
    wire signal_mux_80;
    wire signal_select_183;
    wire signal_eq_121;
    wire signal_mux_81;
    wire [7:0] signal_cat_10;
    wire signal_select_184;
    wire [7:0] signal_mux_82;
    wire signal_select_185;
    wire signal_mux_83;
    wire signal_not_24;
    wire signal_select_186;
    wire signal_not_25;
    wire signal_or_15;
    wire signal_not_26;
    wire signal_and_99;
    wire signal_and_100;
    wire signal_and_101;
    wire [7:0] signal_mux_84;
    wire signal_eq_122;
    wire signal_and_102;
    wire signal_and_103;
    wire [7:0] signal_mux_85;
    wire signal_eq_123;
    wire signal_and_104;
    wire signal_and_105;
    wire [7:0] signal_mux_86;
    wire signal_eq_124;
    wire signal_and_106;
    wire [7:0] signal_mux_87;
    wire [7:0] signal_wire_35;
    reg [7:0] signal_reg_67;
    wire [7:0] signal_const_157;
    wire [7:0] signal_sub;
    wire signal_eq_125;
    wire signal_not_27;
    wire signal_eq_126;
    wire signal_and_107;
    wire signal_and_108;
    wire signal_and_109;
    wire [7:0] signal_mux_88;
    wire signal_eq_127;
    wire signal_and_110;
    wire signal_and_111;
    wire [7:0] signal_mux_89;
    wire signal_eq_128;
    wire signal_and_112;
    wire signal_and_113;
    wire [7:0] signal_mux_90;
    wire signal_eq_129;
    wire signal_and_114;
    wire [7:0] signal_mux_91;
    wire [7:0] signal_wire_36;
    reg [7:0] signal_reg_68;
    wire [7:0] signal_select_187;
    wire [6:0] signal_select_188;
    wire [7:0] signal_cat_11;
    wire [6:0] signal_select_189;
    wire [7:0] signal_cat_12;
    wire [7:0] signal_mux_92;
    wire [6:0] signal_select_190;
    wire [7:0] signal_cat_13;
    wire [6:0] signal_select_191;
    wire [7:0] signal_cat_14;
    wire [7:0] signal_mux_93;
    wire signal_and_115;
    wire signal_and_116;
    wire [7:0] signal_mux_94;
    wire signal_and_117;
    wire signal_and_118;
    wire [7:0] signal_mux_95;
    wire signal_eq_130;
    wire signal_and_119;
    wire signal_and_120;
    wire [7:0] signal_mux_96;
    wire signal_eq_131;
    wire signal_and_121;
    wire signal_and_122;
    wire [7:0] signal_mux_97;
    wire signal_eq_132;
    wire signal_and_123;
    wire [7:0] signal_mux_98;
    wire [7:0] signal_wire_37;
    reg [7:0] signal_reg_69;
    wire [2:0] signal_select_192;
    reg [7:0] signal_mux_99;
    wire [6:0] signal_select_193;
    wire [7:0] signal_cat_15;
    wire [6:0] signal_select_194;
    wire signal_select_195;
    wire signal_select_196;
    wire signal_select_197;
    wire signal_select_198;
    wire signal_select_199;
    wire signal_select_200;
    wire signal_select_201;
    wire signal_select_202;
    wire signal_eq_133;
    wire [7:0] signal_mux_100;
    wire signal_select_203;
    reg signal_mux_101;
    wire [7:0] signal_cat_16;
    wire [7:0] signal_mux_102;
    wire [6:0] signal_select_204;
    wire [7:0] signal_cat_17;
    wire [6:0] signal_select_205;
    wire [7:0] signal_cat_18;
    wire signal_select_206;
    wire signal_eq_134;
    wire [7:0] signal_mux_103;
    wire signal_not_28;
    wire signal_eq_135;
    wire signal_and_124;
    wire signal_and_125;
    wire [7:0] signal_mux_104;
    wire signal_select_207;
    wire signal_eq_136;
    wire signal_not_29;
    wire signal_eq_137;
    wire signal_and_126;
    wire signal_and_127;
    wire [7:0] signal_mux_105;
    wire signal_eq_138;
    wire signal_eq_139;
    wire signal_and_128;
    wire signal_and_129;
    wire [7:0] signal_mux_106;
    wire signal_eq_140;
    wire signal_eq_141;
    wire signal_and_130;
    wire signal_and_131;
    wire [7:0] signal_mux_107;
    wire signal_eq_142;
    wire signal_and_132;
    wire [7:0] signal_mux_108;
    wire [7:0] signal_wire_38;
    reg [7:0] signal_reg_70;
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
    wire [5:0] signal_mux_109;
    wire [5:0] signal_add;
    wire [12:0] signal_const_181;
    wire signal_eq_147;
    wire [12:0] signal_const_182;
    wire signal_and_136;
    wire signal_or_22;
    wire [12:0] signal_sub_1;
    wire [12:0] signal_select_208;
    wire signal_eq_148;
    wire signal_not_30;
    wire signal_eq_149;
    wire signal_and_137;
    wire signal_and_138;
    wire [12:0] signal_mux_110;
    wire [12:0] signal_mux_111;
    wire [12:0] signal_wire_39;
    reg [12:0] signal_reg_71;
    wire signal_eq_150;
    wire signal_not_31;
    wire signal_not_32;
    wire signal_and_139;
    wire signal_and_140;
    wire signal_and_141;
    wire [5:0] signal_mux_112;
    wire [2:0] signal_select_209;
    wire signal_eq_151;
    wire [2:0] signal_select_210;
    wire signal_eq_152;
    wire signal_and_142;
    wire signal_not_33;
    wire signal_and_143;
    wire [5:0] signal_mux_113;
    wire [5:0] signal_mux_114;
    wire [5:0] signal_wire_40;
    reg [5:0] signal_reg_72;
    wire [5:0] signal_mux_115;
    reg [15:0] signal_mux_116;
    wire [2:0] signal_select_211;
    reg signal_mux_117;
    wire signal_and_144;
    wire [1:0] signal_mux_118;
    wire signal_eq_153;
    wire signal_and_145;
    wire signal_and_146;
    wire [1:0] signal_mux_119;
    wire [1:0] signal_wire_41;
    reg [1:0] signal_reg_73;
    wire signal_eq_154;
    wire signal_and_147;
    wire signal_or_23;
    wire signal_not_34;
    wire signal_and_148;
    wire signal_and_149;
    wire signal_and_150;
    wire signal_and_151;
    wire [7:0] signal_mux_120;
    wire signal_eq_155;
    wire [1:0] signal_const_191;
    wire signal_eq_156;
    wire signal_and_152;
    wire signal_and_153;
    wire [7:0] signal_mux_121;
    wire [7:0] signal_wire_42;
    reg [7:0] signal_reg_74;
    wire [7:0] signal_wire_43;
    wire signal_select_212;
    wire [7:0] signal_xor_3;
    wire [7:0] signal_not_35;
    wire [7:0] signal_and_154;
    wire [7:0] signal_or_24;
    reg [7:0] signal_mux_122;
    wire signal_select_213;
    wire signal_eq_157;
    wire signal_mux_123;
    wire signal_select_214;
    wire signal_eq_158;
    wire signal_mux_124;
    wire signal_select_215;
    wire signal_eq_159;
    wire signal_mux_125;
    wire signal_select_216;
    wire signal_eq_160;
    wire signal_mux_126;
    wire signal_select_217;
    wire signal_eq_161;
    wire signal_mux_127;
    wire signal_select_218;
    wire signal_eq_162;
    wire signal_mux_128;
    wire signal_select_219;
    wire signal_eq_163;
    wire signal_mux_129;
    wire signal_select_220;
    wire signal_eq_164;
    wire signal_mux_130;
    wire [7:0] signal_cat_19;
    wire signal_and_155;
    wire signal_and_156;
    wire [7:0] signal_mux_131;
    wire signal_eq_165;
    wire signal_and_157;
    wire signal_and_158;
    wire [7:0] signal_mux_132;
    wire signal_eq_166;
    wire signal_and_159;
    wire signal_not_36;
    wire signal_not_37;
    wire signal_and_160;
    wire [1:0] signal_mux_133;
    wire [9:0] signal_select_221;
    wire signal_eq_167;
    wire signal_not_38;
    wire signal_eq_168;
    wire [2:0] signal_select_222;
    wire signal_eq_169;
    wire signal_or_25;
    wire signal_not_39;
    wire signal_or_26;
    wire [6:0] signal_select_223;
    wire signal_eq_170;
    wire signal_not_40;
    wire signal_eq_171;
    wire [2:0] signal_select_224;
    wire signal_eq_172;
    wire signal_or_27;
    wire signal_or_28;
    wire [3:0] signal_select_225;
    wire signal_eq_173;
    wire signal_not_41;
    wire signal_eq_174;
    wire signal_eq_175;
    wire signal_or_29;
    wire signal_not_42;
    wire signal_and_161;
    wire [2:0] signal_select_226;
    wire signal_eq_176;
    wire signal_or_30;
    wire signal_select_227;
    wire signal_select_228;
    wire signal_and_162;
    wire [5:0] signal_select_229;
    wire signal_eq_177;
    wire signal_not_43;
    wire signal_or_31;
    wire [6:0] signal_select_230;
    wire signal_eq_178;
    wire signal_not_44;
    wire [6:0] signal_select_231;
    wire signal_eq_179;
    wire signal_not_45;
    wire [1:0] signal_select_232;
    wire signal_eq_180;
    wire signal_not_46;
    wire signal_eq_181;
    wire signal_eq_182;
    wire signal_eq_183;
    wire signal_or_32;
    wire signal_or_33;
    wire signal_and_163;
    wire signal_eq_184;
    wire [2:0] signal_select_233;
    wire signal_eq_185;
    wire signal_or_34;
    wire signal_or_35;
    wire signal_eq_186;
    wire signal_and_164;
    reg [15:0] signal_reg_75;
    wire signal_eq_187;
    wire signal_and_165;
    reg [15:0] signal_reg_76;
    wire signal_eq_188;
    wire signal_and_166;
    reg [15:0] signal_reg_77;
    wire signal_eq_189;
    wire signal_and_167;
    reg [15:0] signal_reg_78;
    wire signal_eq_190;
    wire signal_and_168;
    reg [15:0] signal_reg_79;
    wire signal_eq_191;
    wire signal_and_169;
    reg [15:0] signal_reg_80;
    wire signal_eq_192;
    wire signal_and_170;
    reg [15:0] signal_reg_81;
    wire signal_eq_193;
    wire signal_and_171;
    reg [15:0] signal_reg_82;
    wire signal_eq_194;
    wire signal_and_172;
    reg [15:0] signal_reg_83;
    wire signal_eq_195;
    wire signal_and_173;
    reg [15:0] signal_reg_84;
    wire signal_eq_196;
    wire signal_and_174;
    reg [15:0] signal_reg_85;
    wire signal_eq_197;
    wire signal_and_175;
    reg [15:0] signal_reg_86;
    wire signal_eq_198;
    wire signal_and_176;
    reg [15:0] signal_reg_87;
    wire signal_eq_199;
    wire signal_and_177;
    reg [15:0] signal_reg_88;
    wire signal_eq_200;
    wire signal_and_178;
    reg [15:0] signal_reg_89;
    wire signal_eq_201;
    wire signal_and_179;
    reg [15:0] signal_reg_90;
    wire signal_eq_202;
    wire signal_and_180;
    reg [15:0] signal_reg_91;
    wire signal_eq_203;
    wire signal_and_181;
    reg [15:0] signal_reg_92;
    wire signal_eq_204;
    wire signal_and_182;
    reg [15:0] signal_reg_93;
    wire signal_eq_205;
    wire signal_and_183;
    reg [15:0] signal_reg_94;
    wire signal_eq_206;
    wire signal_and_184;
    reg [15:0] signal_reg_95;
    wire signal_eq_207;
    wire signal_and_185;
    reg [15:0] signal_reg_96;
    wire signal_eq_208;
    wire signal_and_186;
    reg [15:0] signal_reg_97;
    wire signal_eq_209;
    wire signal_and_187;
    reg [15:0] signal_reg_98;
    wire signal_eq_210;
    wire signal_and_188;
    reg [15:0] signal_reg_99;
    wire signal_eq_211;
    wire signal_and_189;
    reg [15:0] signal_reg_100;
    wire signal_eq_212;
    wire signal_and_190;
    reg [15:0] signal_reg_101;
    wire signal_eq_213;
    wire signal_and_191;
    reg [15:0] signal_reg_102;
    wire signal_eq_214;
    wire signal_and_192;
    reg [15:0] signal_reg_103;
    wire signal_eq_215;
    wire signal_and_193;
    reg [15:0] signal_reg_104;
    wire signal_eq_216;
    wire signal_and_194;
    reg [15:0] signal_reg_105;
    wire signal_eq_217;
    wire signal_and_195;
    reg [15:0] signal_reg_106;
    wire signal_eq_218;
    wire signal_and_196;
    reg [15:0] signal_reg_107;
    wire signal_eq_219;
    wire signal_and_197;
    reg [15:0] signal_reg_108;
    wire signal_eq_220;
    wire signal_and_198;
    reg [15:0] signal_reg_109;
    wire signal_eq_221;
    wire signal_and_199;
    reg [15:0] signal_reg_110;
    wire signal_eq_222;
    wire signal_and_200;
    reg [15:0] signal_reg_111;
    wire signal_eq_223;
    wire signal_and_201;
    reg [15:0] signal_reg_112;
    wire signal_eq_224;
    wire signal_and_202;
    reg [15:0] signal_reg_113;
    wire signal_eq_225;
    wire signal_and_203;
    reg [15:0] signal_reg_114;
    wire signal_eq_226;
    wire signal_and_204;
    reg [15:0] signal_reg_115;
    wire signal_eq_227;
    wire signal_and_205;
    reg [15:0] signal_reg_116;
    wire signal_eq_228;
    wire signal_and_206;
    reg [15:0] signal_reg_117;
    wire signal_eq_229;
    wire signal_and_207;
    reg [15:0] signal_reg_118;
    wire signal_eq_230;
    wire signal_and_208;
    reg [15:0] signal_reg_119;
    wire signal_eq_231;
    wire signal_and_209;
    reg [15:0] signal_reg_120;
    wire signal_eq_232;
    wire signal_and_210;
    reg [15:0] signal_reg_121;
    wire signal_eq_233;
    wire signal_and_211;
    reg [15:0] signal_reg_122;
    wire signal_eq_234;
    wire signal_and_212;
    reg [15:0] signal_reg_123;
    wire signal_eq_235;
    wire signal_and_213;
    reg [15:0] signal_reg_124;
    wire signal_eq_236;
    wire signal_and_214;
    reg [15:0] signal_reg_125;
    wire signal_eq_237;
    wire signal_and_215;
    reg [15:0] signal_reg_126;
    wire signal_eq_238;
    wire signal_and_216;
    reg [15:0] signal_reg_127;
    wire signal_eq_239;
    wire signal_and_217;
    reg [15:0] signal_reg_128;
    wire signal_eq_240;
    wire signal_and_218;
    reg [15:0] signal_reg_129;
    wire signal_eq_241;
    wire signal_and_219;
    reg [15:0] signal_reg_130;
    wire signal_eq_242;
    wire signal_and_220;
    reg [15:0] signal_reg_131;
    wire signal_eq_243;
    wire signal_and_221;
    reg [15:0] signal_reg_132;
    wire signal_eq_244;
    wire signal_and_222;
    reg [15:0] signal_reg_133;
    wire signal_eq_245;
    wire signal_and_223;
    reg [15:0] signal_reg_134;
    wire signal_eq_246;
    wire signal_and_224;
    reg [15:0] signal_reg_135;
    wire signal_eq_247;
    wire signal_and_225;
    reg [15:0] signal_reg_136;
    wire signal_eq_248;
    wire signal_and_226;
    reg [15:0] signal_reg_137;
    wire signal_eq_249;
    wire signal_and_227;
    reg [15:0] signal_reg_138;
    wire [5:0] signal_select_234;
    wire signal_not_47;
    wire signal_and_228;
    wire signal_select_235;
    wire signal_select_236;
    wire signal_select_237;
    wire signal_select_238;
    wire signal_select_239;
    wire signal_select_240;
    wire signal_select_241;
    reg [7:0] signal_reg_139;
    reg [7:0] signal_reg_140;
    wire signal_eq_250;
    wire [7:0] signal_mux_134;
    wire signal_select_242;
    reg signal_mux_135;
    wire signal_not_48;
    wire signal_and_229;
    wire signal_not_49;
    wire [1:0] signal_select_243;
    reg signal_mux_136;
    wire signal_not_50;
    wire signal_eq_251;
    wire signal_and_230;
    wire signal_or_36;
    wire [5:0] signal_mux_137;
    wire signal_eq_252;
    wire signal_and_231;
    wire signal_and_232;
    wire signal_select_244;
    wire signal_select_245;
    wire signal_select_246;
    wire signal_select_247;
    wire signal_select_248;
    wire signal_select_249;
    wire signal_select_250;
    wire signal_select_251;
    wire signal_eq_253;
    wire [7:0] signal_mux_138;
    wire signal_select_252;
    wire [2:0] signal_select_253;
    reg signal_mux_139;
    wire signal_not_51;
    wire signal_eq_254;
    wire signal_and_233;
    wire signal_and_234;
    wire signal_eq_255;
    wire signal_not_52;
    wire signal_and_235;
    wire signal_and_236;
    wire signal_eq_256;
    wire signal_eq_257;
    wire signal_and_237;
    wire signal_and_238;
    wire signal_eq_258;
    wire signal_eq_259;
    wire signal_and_239;
    wire signal_and_240;
    wire [7:0] signal_xor_4;
    wire [7:0] signal_not_53;
    wire [7:0] signal_and_241;
    wire [7:0] signal_or_37;
    reg [7:0] signal_mux_140;
    wire signal_select_254;
    wire signal_eq_260;
    wire signal_mux_141;
    wire signal_select_255;
    wire signal_eq_261;
    wire signal_mux_142;
    wire signal_select_256;
    wire signal_eq_262;
    wire signal_mux_143;
    wire signal_select_257;
    wire signal_eq_263;
    wire signal_mux_144;
    wire signal_select_258;
    wire signal_eq_264;
    wire signal_mux_145;
    wire signal_select_259;
    wire signal_eq_265;
    wire signal_mux_146;
    wire signal_select_260;
    wire signal_eq_266;
    wire signal_mux_147;
    wire signal_not_54;
    wire signal_select_261;
    wire signal_eq_267;
    wire signal_mux_148;
    wire [7:0] signal_cat_20;
    wire signal_and_242;
    wire signal_and_243;
    wire [7:0] signal_mux_149;
    wire signal_eq_268;
    wire signal_and_244;
    wire signal_and_245;
    wire [7:0] signal_mux_150;
    wire signal_eq_269;
    wire signal_and_246;
    wire signal_and_247;
    wire [7:0] signal_mux_151;
    wire signal_eq_270;
    wire signal_and_248;
    wire [7:0] signal_mux_152;
    wire [7:0] signal_wire_44;
    reg [7:0] signal_reg_141;
    wire [7:0] signal_xor_5;
    wire [7:0] signal_not_55;
    wire [7:0] signal_and_249;
    wire [7:0] signal_or_38;
    wire [1:0] signal_select_262;
    reg [7:0] signal_mux_153;
    wire signal_select_263;
    wire signal_eq_271;
    wire signal_mux_154;
    wire signal_select_264;
    wire signal_eq_272;
    wire signal_mux_155;
    wire signal_select_265;
    wire signal_eq_273;
    wire signal_mux_156;
    wire signal_select_266;
    wire signal_eq_274;
    wire signal_mux_157;
    wire signal_select_267;
    wire signal_eq_275;
    wire signal_mux_158;
    wire signal_select_268;
    wire signal_eq_276;
    wire signal_mux_159;
    wire signal_select_269;
    wire signal_eq_277;
    wire signal_mux_160;
    wire signal_select_270;
    wire signal_eq_278;
    wire signal_mux_161;
    wire [7:0] signal_cat_21;
    wire signal_select_271;
    wire [7:0] signal_mux_162;
    wire signal_select_272;
    wire signal_mux_163;
    wire signal_not_56;
    wire signal_select_273;
    wire signal_not_57;
    wire signal_or_39;
    wire signal_not_58;
    wire signal_and_250;
    wire signal_and_251;
    wire signal_and_252;
    wire [7:0] signal_mux_164;
    wire signal_eq_279;
    wire signal_and_253;
    wire signal_and_254;
    wire [7:0] signal_mux_165;
    wire signal_eq_280;
    wire signal_and_255;
    wire signal_and_256;
    wire [7:0] signal_mux_166;
    wire signal_eq_281;
    wire signal_and_257;
    wire [7:0] signal_mux_167;
    wire [7:0] signal_wire_45;
    reg [7:0] signal_reg_142;
    wire [7:0] signal_sub_2;
    wire signal_eq_282;
    wire signal_not_59;
    wire signal_eq_283;
    wire signal_and_258;
    wire signal_and_259;
    wire signal_and_260;
    wire [7:0] signal_mux_168;
    wire signal_eq_284;
    wire signal_and_261;
    wire signal_and_262;
    wire [7:0] signal_mux_169;
    wire signal_eq_285;
    wire signal_and_263;
    wire signal_and_264;
    wire [7:0] signal_mux_170;
    wire signal_eq_286;
    wire signal_and_265;
    wire [7:0] signal_mux_171;
    wire [7:0] signal_wire_46;
    reg [7:0] signal_reg_143;
    wire [7:0] signal_select_274;
    wire [6:0] signal_select_275;
    wire [7:0] signal_cat_22;
    wire [6:0] signal_select_276;
    wire [7:0] signal_cat_23;
    wire [7:0] signal_mux_172;
    wire [6:0] signal_select_277;
    wire [7:0] signal_cat_24;
    wire [6:0] signal_select_278;
    wire [7:0] signal_cat_25;
    wire [7:0] signal_mux_173;
    wire signal_and_266;
    wire signal_and_267;
    wire [7:0] signal_mux_174;
    wire signal_and_268;
    wire signal_and_269;
    wire [7:0] signal_mux_175;
    wire signal_eq_287;
    wire signal_and_270;
    wire signal_and_271;
    wire [7:0] signal_mux_176;
    wire signal_eq_288;
    wire signal_and_272;
    wire signal_and_273;
    wire [7:0] signal_mux_177;
    wire signal_eq_289;
    wire signal_and_274;
    wire [7:0] signal_mux_178;
    wire [7:0] signal_wire_47;
    reg [7:0] signal_reg_144;
    wire [2:0] signal_select_279;
    reg [7:0] signal_mux_179;
    wire [6:0] signal_select_280;
    wire [7:0] signal_cat_26;
    wire [6:0] signal_select_281;
    wire signal_select_282;
    wire signal_select_283;
    wire signal_select_284;
    wire signal_select_285;
    wire signal_select_286;
    wire signal_select_287;
    wire signal_select_288;
    wire signal_select_289;
    wire signal_eq_290;
    wire [7:0] signal_mux_180;
    wire signal_select_290;
    reg signal_mux_181;
    wire [7:0] signal_cat_27;
    wire [7:0] signal_mux_182;
    wire [6:0] signal_select_291;
    wire [7:0] signal_cat_28;
    wire [6:0] signal_select_292;
    wire [7:0] signal_cat_29;
    wire signal_select_293;
    wire signal_eq_291;
    wire [7:0] signal_mux_183;
    wire signal_not_60;
    wire signal_eq_292;
    wire signal_and_275;
    wire signal_and_276;
    wire [7:0] signal_mux_184;
    wire signal_select_294;
    wire signal_eq_293;
    wire signal_not_61;
    wire signal_eq_294;
    wire signal_and_277;
    wire signal_and_278;
    wire [7:0] signal_mux_185;
    wire signal_eq_295;
    wire signal_eq_296;
    wire signal_and_279;
    wire signal_and_280;
    wire [7:0] signal_mux_186;
    wire signal_eq_297;
    wire signal_eq_298;
    wire signal_and_281;
    wire signal_and_282;
    wire [7:0] signal_mux_187;
    wire signal_eq_299;
    wire signal_and_283;
    wire [7:0] signal_mux_188;
    wire [7:0] signal_wire_48;
    reg [7:0] signal_reg_145;
    wire signal_eq_300;
    wire signal_eq_301;
    wire signal_and_284;
    wire signal_and_285;
    wire signal_eq_302;
    wire signal_eq_303;
    wire signal_and_286;
    wire signal_or_40;
    wire signal_or_41;
    wire signal_or_42;
    wire signal_or_43;
    wire signal_or_44;
    wire signal_or_45;
    wire [5:0] signal_mux_189;
    wire [5:0] signal_add_1;
    wire signal_eq_304;
    wire signal_and_287;
    wire signal_or_46;
    wire [12:0] signal_sub_3;
    wire [12:0] signal_select_295;
    wire signal_eq_305;
    wire signal_not_62;
    wire signal_eq_306;
    wire signal_and_288;
    wire signal_and_289;
    wire [12:0] signal_mux_190;
    wire [12:0] signal_mux_191;
    wire [12:0] signal_wire_49;
    reg [12:0] signal_reg_146;
    wire signal_eq_307;
    wire signal_not_63;
    wire signal_not_64;
    wire signal_and_290;
    wire signal_and_291;
    wire signal_and_292;
    wire [5:0] signal_mux_192;
    wire [2:0] signal_select_296;
    wire signal_eq_308;
    wire [2:0] signal_select_297;
    wire signal_eq_309;
    wire signal_and_293;
    wire signal_not_65;
    wire signal_and_294;
    wire [5:0] signal_mux_193;
    wire [5:0] signal_mux_194;
    wire [5:0] signal_wire_50;
    reg [5:0] signal_reg_147;
    wire [5:0] signal_mux_195;
    reg [15:0] signal_mux_196;
    wire [2:0] signal_select_298;
    reg signal_mux_197;
    wire signal_and_295;
    wire [1:0] signal_mux_198;
    wire signal_eq_310;
    wire signal_and_296;
    wire signal_and_297;
    wire [1:0] signal_mux_199;
    wire [1:0] signal_wire_51;
    reg [1:0] signal_reg_148;
    wire signal_eq_311;
    wire signal_and_298;
    wire signal_or_47;
    wire signal_not_66;
    wire signal_and_299;
    wire signal_and_300;
    wire signal_and_301;
    wire signal_and_302;
    wire [7:0] signal_mux_200;
    wire signal_eq_312;
    wire signal_eq_313;
    wire signal_and_303;
    wire signal_and_304;
    wire [7:0] signal_mux_201;
    wire [7:0] signal_wire_52;
    reg [7:0] signal_reg_149;
    wire [7:0] signal_wire_53;
    wire signal_select_299;
    wire [7:0] signal_xor_6;
    wire [7:0] signal_not_67;
    wire [7:0] signal_and_305;
    wire [7:0] signal_or_48;
    reg [7:0] signal_mux_202;
    wire signal_select_300;
    wire signal_eq_314;
    wire signal_mux_203;
    wire signal_select_301;
    wire signal_eq_315;
    wire signal_mux_204;
    wire signal_select_302;
    wire signal_eq_316;
    wire signal_mux_205;
    wire signal_select_303;
    wire signal_eq_317;
    wire signal_mux_206;
    wire signal_select_304;
    wire signal_eq_318;
    wire signal_mux_207;
    wire signal_select_305;
    wire signal_eq_319;
    wire signal_mux_208;
    wire signal_select_306;
    wire signal_eq_320;
    wire signal_mux_209;
    wire signal_select_307;
    wire signal_eq_321;
    wire signal_mux_210;
    wire [7:0] signal_cat_30;
    wire signal_and_306;
    wire signal_and_307;
    wire [7:0] signal_mux_211;
    wire signal_eq_322;
    wire signal_and_308;
    wire signal_and_309;
    wire [7:0] signal_mux_212;
    wire signal_eq_323;
    wire signal_and_310;
    wire signal_not_68;
    wire signal_not_69;
    wire signal_and_311;
    wire [1:0] signal_mux_213;
    wire [9:0] signal_select_308;
    wire signal_eq_324;
    wire signal_not_70;
    wire signal_eq_325;
    wire [2:0] signal_select_309;
    wire signal_eq_326;
    wire signal_or_49;
    wire signal_not_71;
    wire signal_or_50;
    wire [6:0] signal_select_310;
    wire signal_eq_327;
    wire signal_not_72;
    wire signal_eq_328;
    wire [2:0] signal_select_311;
    wire signal_eq_329;
    wire signal_or_51;
    wire signal_or_52;
    wire [3:0] signal_select_312;
    wire signal_eq_330;
    wire signal_not_73;
    wire signal_eq_331;
    wire signal_eq_332;
    wire signal_or_53;
    wire signal_not_74;
    wire signal_and_312;
    wire [2:0] signal_select_313;
    wire signal_eq_333;
    wire signal_or_54;
    wire signal_select_314;
    wire signal_select_315;
    wire signal_and_313;
    wire [5:0] signal_select_316;
    wire signal_eq_334;
    wire signal_not_75;
    wire signal_or_55;
    wire [6:0] signal_select_317;
    wire signal_eq_335;
    wire signal_not_76;
    wire [6:0] signal_select_318;
    wire signal_eq_336;
    wire signal_not_77;
    wire [1:0] signal_select_319;
    wire signal_eq_337;
    wire signal_not_78;
    wire signal_eq_338;
    wire signal_eq_339;
    wire signal_eq_340;
    wire signal_or_56;
    wire signal_or_57;
    wire signal_and_314;
    wire signal_eq_341;
    wire [2:0] signal_select_320;
    wire signal_eq_342;
    wire signal_or_58;
    wire signal_or_59;
    wire signal_eq_343;
    wire signal_and_315;
    reg [15:0] signal_reg_150;
    wire signal_eq_344;
    wire signal_and_316;
    reg [15:0] signal_reg_151;
    wire signal_eq_345;
    wire signal_and_317;
    reg [15:0] signal_reg_152;
    wire signal_eq_346;
    wire signal_and_318;
    reg [15:0] signal_reg_153;
    wire signal_eq_347;
    wire signal_and_319;
    reg [15:0] signal_reg_154;
    wire signal_eq_348;
    wire signal_and_320;
    reg [15:0] signal_reg_155;
    wire signal_eq_349;
    wire signal_and_321;
    reg [15:0] signal_reg_156;
    wire signal_eq_350;
    wire signal_and_322;
    reg [15:0] signal_reg_157;
    wire signal_eq_351;
    wire signal_and_323;
    reg [15:0] signal_reg_158;
    wire signal_eq_352;
    wire signal_and_324;
    reg [15:0] signal_reg_159;
    wire signal_eq_353;
    wire signal_and_325;
    reg [15:0] signal_reg_160;
    wire signal_eq_354;
    wire signal_and_326;
    reg [15:0] signal_reg_161;
    wire signal_eq_355;
    wire signal_and_327;
    reg [15:0] signal_reg_162;
    wire signal_eq_356;
    wire signal_and_328;
    reg [15:0] signal_reg_163;
    wire signal_eq_357;
    wire signal_and_329;
    reg [15:0] signal_reg_164;
    wire signal_eq_358;
    wire signal_and_330;
    reg [15:0] signal_reg_165;
    wire signal_eq_359;
    wire signal_and_331;
    reg [15:0] signal_reg_166;
    wire signal_eq_360;
    wire signal_and_332;
    reg [15:0] signal_reg_167;
    wire signal_eq_361;
    wire signal_and_333;
    reg [15:0] signal_reg_168;
    wire signal_eq_362;
    wire signal_and_334;
    reg [15:0] signal_reg_169;
    wire signal_eq_363;
    wire signal_and_335;
    reg [15:0] signal_reg_170;
    wire signal_eq_364;
    wire signal_and_336;
    reg [15:0] signal_reg_171;
    wire signal_eq_365;
    wire signal_and_337;
    reg [15:0] signal_reg_172;
    wire signal_eq_366;
    wire signal_and_338;
    reg [15:0] signal_reg_173;
    wire signal_eq_367;
    wire signal_and_339;
    reg [15:0] signal_reg_174;
    wire signal_eq_368;
    wire signal_and_340;
    reg [15:0] signal_reg_175;
    wire signal_eq_369;
    wire signal_and_341;
    reg [15:0] signal_reg_176;
    wire signal_eq_370;
    wire signal_and_342;
    reg [15:0] signal_reg_177;
    wire signal_eq_371;
    wire signal_and_343;
    reg [15:0] signal_reg_178;
    wire signal_eq_372;
    wire signal_and_344;
    reg [15:0] signal_reg_179;
    wire signal_eq_373;
    wire signal_and_345;
    reg [15:0] signal_reg_180;
    wire signal_eq_374;
    wire signal_and_346;
    reg [15:0] signal_reg_181;
    wire signal_eq_375;
    wire signal_and_347;
    reg [15:0] signal_reg_182;
    wire signal_eq_376;
    wire signal_and_348;
    reg [15:0] signal_reg_183;
    wire signal_eq_377;
    wire signal_and_349;
    reg [15:0] signal_reg_184;
    wire signal_eq_378;
    wire signal_and_350;
    reg [15:0] signal_reg_185;
    wire signal_eq_379;
    wire signal_and_351;
    reg [15:0] signal_reg_186;
    wire signal_eq_380;
    wire signal_and_352;
    reg [15:0] signal_reg_187;
    wire signal_eq_381;
    wire signal_and_353;
    reg [15:0] signal_reg_188;
    wire signal_eq_382;
    wire signal_and_354;
    reg [15:0] signal_reg_189;
    wire signal_eq_383;
    wire signal_and_355;
    reg [15:0] signal_reg_190;
    wire signal_eq_384;
    wire signal_and_356;
    reg [15:0] signal_reg_191;
    wire signal_eq_385;
    wire signal_and_357;
    reg [15:0] signal_reg_192;
    wire signal_eq_386;
    wire signal_and_358;
    reg [15:0] signal_reg_193;
    wire signal_eq_387;
    wire signal_and_359;
    reg [15:0] signal_reg_194;
    wire signal_eq_388;
    wire signal_and_360;
    reg [15:0] signal_reg_195;
    wire signal_eq_389;
    wire signal_and_361;
    reg [15:0] signal_reg_196;
    wire signal_eq_390;
    wire signal_and_362;
    reg [15:0] signal_reg_197;
    wire signal_eq_391;
    wire signal_and_363;
    reg [15:0] signal_reg_198;
    wire signal_eq_392;
    wire signal_and_364;
    reg [15:0] signal_reg_199;
    wire signal_eq_393;
    wire signal_and_365;
    reg [15:0] signal_reg_200;
    wire signal_eq_394;
    wire signal_and_366;
    reg [15:0] signal_reg_201;
    wire signal_eq_395;
    wire signal_and_367;
    reg [15:0] signal_reg_202;
    wire signal_eq_396;
    wire signal_and_368;
    reg [15:0] signal_reg_203;
    wire signal_eq_397;
    wire signal_and_369;
    reg [15:0] signal_reg_204;
    wire signal_eq_398;
    wire signal_and_370;
    reg [15:0] signal_reg_205;
    wire signal_eq_399;
    wire signal_and_371;
    reg [15:0] signal_reg_206;
    wire signal_eq_400;
    wire signal_and_372;
    reg [15:0] signal_reg_207;
    wire signal_eq_401;
    wire signal_and_373;
    reg [15:0] signal_reg_208;
    wire signal_eq_402;
    wire signal_and_374;
    reg [15:0] signal_reg_209;
    wire signal_eq_403;
    wire signal_and_375;
    reg [15:0] signal_reg_210;
    wire signal_eq_404;
    wire signal_and_376;
    reg [15:0] signal_reg_211;
    wire signal_eq_405;
    wire signal_and_377;
    reg [15:0] signal_reg_212;
    wire signal_eq_406;
    wire signal_and_378;
    reg [15:0] signal_reg_213;
    wire [5:0] signal_select_321;
    wire signal_not_79;
    wire signal_and_379;
    wire signal_select_322;
    wire signal_select_323;
    wire signal_select_324;
    wire signal_select_325;
    wire signal_select_326;
    wire signal_select_327;
    wire signal_select_328;
    reg [7:0] signal_reg_214;
    reg [7:0] signal_reg_215;
    wire signal_eq_407;
    wire [7:0] signal_mux_214;
    wire signal_select_329;
    reg signal_mux_215;
    wire signal_not_80;
    wire signal_and_380;
    wire signal_not_81;
    wire [1:0] signal_select_330;
    reg signal_mux_216;
    wire signal_not_82;
    wire signal_eq_408;
    wire signal_and_381;
    wire signal_or_60;
    wire [5:0] signal_mux_217;
    wire signal_eq_409;
    wire signal_and_382;
    wire signal_and_383;
    wire signal_select_331;
    wire signal_select_332;
    wire signal_select_333;
    wire signal_select_334;
    wire signal_select_335;
    wire signal_select_336;
    wire signal_select_337;
    wire signal_select_338;
    wire signal_eq_410;
    wire [7:0] signal_mux_218;
    wire signal_select_339;
    wire [2:0] signal_select_340;
    reg signal_mux_219;
    wire signal_not_83;
    wire signal_eq_411;
    wire signal_and_384;
    wire signal_and_385;
    wire signal_eq_412;
    wire signal_not_84;
    wire signal_and_386;
    wire signal_and_387;
    wire signal_eq_413;
    wire signal_eq_414;
    wire signal_and_388;
    wire signal_and_389;
    wire signal_eq_415;
    wire signal_eq_416;
    wire signal_and_390;
    wire signal_and_391;
    wire [7:0] signal_xor_7;
    wire [7:0] signal_not_85;
    wire [7:0] signal_and_392;
    wire [7:0] signal_or_61;
    reg [7:0] signal_mux_220;
    wire signal_select_341;
    wire signal_eq_417;
    wire signal_mux_221;
    wire signal_select_342;
    wire signal_eq_418;
    wire signal_mux_222;
    wire signal_select_343;
    wire signal_eq_419;
    wire signal_mux_223;
    wire signal_select_344;
    wire signal_eq_420;
    wire signal_mux_224;
    wire signal_select_345;
    wire signal_eq_421;
    wire signal_mux_225;
    wire signal_select_346;
    wire signal_eq_422;
    wire signal_mux_226;
    wire signal_select_347;
    wire signal_eq_423;
    wire signal_mux_227;
    wire signal_not_86;
    wire signal_select_348;
    wire signal_eq_424;
    wire signal_mux_228;
    wire [7:0] signal_cat_31;
    wire signal_and_393;
    wire signal_and_394;
    wire [7:0] signal_mux_229;
    wire signal_eq_425;
    wire signal_and_395;
    wire signal_and_396;
    wire [7:0] signal_mux_230;
    wire signal_eq_426;
    wire signal_and_397;
    wire signal_and_398;
    wire [7:0] signal_mux_231;
    wire signal_eq_427;
    wire signal_and_399;
    wire [7:0] signal_mux_232;
    wire [7:0] signal_wire_54;
    reg [7:0] signal_reg_216;
    wire [7:0] signal_xor_8;
    wire [7:0] signal_not_87;
    wire [7:0] signal_and_400;
    wire [7:0] signal_or_62;
    wire [1:0] signal_select_349;
    reg [7:0] signal_mux_233;
    wire signal_select_350;
    wire signal_eq_428;
    wire signal_mux_234;
    wire signal_select_351;
    wire signal_eq_429;
    wire signal_mux_235;
    wire signal_select_352;
    wire signal_eq_430;
    wire signal_mux_236;
    wire signal_select_353;
    wire signal_eq_431;
    wire signal_mux_237;
    wire signal_select_354;
    wire signal_eq_432;
    wire signal_mux_238;
    wire signal_select_355;
    wire signal_eq_433;
    wire signal_mux_239;
    wire signal_select_356;
    wire signal_eq_434;
    wire signal_mux_240;
    wire signal_select_357;
    wire signal_eq_435;
    wire signal_mux_241;
    wire [7:0] signal_cat_32;
    wire signal_select_358;
    wire [7:0] signal_mux_242;
    wire signal_select_359;
    wire signal_mux_243;
    wire signal_not_88;
    wire signal_select_360;
    wire signal_not_89;
    wire signal_or_63;
    wire signal_not_90;
    wire signal_and_401;
    wire signal_and_402;
    wire signal_and_403;
    wire [7:0] signal_mux_244;
    wire signal_eq_436;
    wire signal_and_404;
    wire signal_and_405;
    wire [7:0] signal_mux_245;
    wire signal_eq_437;
    wire signal_and_406;
    wire signal_and_407;
    wire [7:0] signal_mux_246;
    wire signal_eq_438;
    wire signal_and_408;
    wire [7:0] signal_mux_247;
    wire [7:0] signal_wire_55;
    reg [7:0] signal_reg_217;
    wire [7:0] signal_sub_4;
    wire signal_eq_439;
    wire signal_not_91;
    wire signal_eq_440;
    wire signal_and_409;
    wire signal_and_410;
    wire signal_and_411;
    wire [7:0] signal_mux_248;
    wire signal_eq_441;
    wire signal_and_412;
    wire signal_and_413;
    wire [7:0] signal_mux_249;
    wire signal_eq_442;
    wire signal_and_414;
    wire signal_and_415;
    wire [7:0] signal_mux_250;
    wire signal_eq_443;
    wire signal_and_416;
    wire [7:0] signal_mux_251;
    wire [7:0] signal_wire_56;
    reg [7:0] signal_reg_218;
    wire [7:0] signal_select_361;
    wire [6:0] signal_select_362;
    wire [7:0] signal_cat_33;
    wire [6:0] signal_select_363;
    wire [7:0] signal_cat_34;
    wire [7:0] signal_mux_252;
    wire [6:0] signal_select_364;
    wire [7:0] signal_cat_35;
    wire [6:0] signal_select_365;
    wire [7:0] signal_cat_36;
    wire [7:0] signal_mux_253;
    wire signal_and_417;
    wire signal_and_418;
    wire [7:0] signal_mux_254;
    wire signal_and_419;
    wire signal_and_420;
    wire [7:0] signal_mux_255;
    wire signal_eq_444;
    wire signal_and_421;
    wire signal_and_422;
    wire [7:0] signal_mux_256;
    wire signal_eq_445;
    wire signal_and_423;
    wire signal_and_424;
    wire [7:0] signal_mux_257;
    wire signal_eq_446;
    wire signal_and_425;
    wire [7:0] signal_mux_258;
    wire [7:0] signal_wire_57;
    reg [7:0] signal_reg_219;
    wire [2:0] signal_select_366;
    reg [7:0] signal_mux_259;
    wire [6:0] signal_select_367;
    wire [7:0] signal_cat_37;
    wire [6:0] signal_select_368;
    wire signal_select_369;
    wire signal_select_370;
    wire signal_select_371;
    wire signal_select_372;
    wire signal_select_373;
    wire signal_select_374;
    wire signal_select_375;
    wire signal_select_376;
    wire signal_eq_447;
    wire [7:0] signal_mux_260;
    wire signal_select_377;
    reg signal_mux_261;
    wire [7:0] signal_cat_38;
    wire [7:0] signal_mux_262;
    wire [6:0] signal_select_378;
    wire [7:0] signal_cat_39;
    wire [6:0] signal_select_379;
    wire [7:0] signal_cat_40;
    wire signal_select_380;
    wire signal_eq_448;
    wire [7:0] signal_mux_263;
    wire signal_not_92;
    wire signal_eq_449;
    wire signal_and_426;
    wire signal_and_427;
    wire [7:0] signal_mux_264;
    wire signal_select_381;
    wire signal_eq_450;
    wire signal_not_93;
    wire signal_eq_451;
    wire signal_and_428;
    wire signal_and_429;
    wire [7:0] signal_mux_265;
    wire signal_eq_452;
    wire signal_eq_453;
    wire signal_and_430;
    wire signal_and_431;
    wire [7:0] signal_mux_266;
    wire signal_eq_454;
    wire signal_eq_455;
    wire signal_and_432;
    wire signal_and_433;
    wire [7:0] signal_mux_267;
    wire signal_eq_456;
    wire signal_and_434;
    wire [7:0] signal_mux_268;
    wire [7:0] signal_wire_58;
    reg [7:0] signal_reg_220;
    wire signal_eq_457;
    wire signal_eq_458;
    wire signal_and_435;
    wire signal_and_436;
    wire signal_eq_459;
    wire signal_eq_460;
    wire signal_and_437;
    wire signal_or_64;
    wire signal_or_65;
    wire signal_or_66;
    wire signal_or_67;
    wire signal_or_68;
    wire signal_or_69;
    wire [5:0] signal_mux_269;
    wire [5:0] signal_add_2;
    wire signal_eq_461;
    wire signal_and_438;
    wire signal_or_70;
    wire [12:0] signal_sub_5;
    wire [12:0] signal_select_382;
    wire signal_eq_462;
    wire signal_not_94;
    wire signal_eq_463;
    wire signal_and_439;
    wire signal_and_440;
    wire [12:0] signal_mux_270;
    wire [12:0] signal_mux_271;
    wire [12:0] signal_wire_59;
    reg [12:0] signal_reg_221;
    wire signal_eq_464;
    wire signal_not_95;
    wire signal_not_96;
    wire signal_and_441;
    wire signal_and_442;
    wire signal_and_443;
    wire [5:0] signal_mux_272;
    wire [2:0] signal_select_383;
    wire signal_eq_465;
    wire [2:0] signal_select_384;
    wire signal_eq_466;
    wire signal_and_444;
    wire signal_not_97;
    wire signal_and_445;
    wire [5:0] signal_mux_273;
    wire [5:0] signal_mux_274;
    wire [5:0] signal_wire_60;
    reg [5:0] signal_reg_222;
    wire [5:0] signal_mux_275;
    reg [15:0] signal_mux_276;
    wire [2:0] signal_select_385;
    reg signal_mux_277;
    wire signal_and_446;
    wire [1:0] signal_mux_278;
    wire signal_eq_467;
    wire signal_and_447;
    wire signal_and_448;
    wire [1:0] signal_mux_279;
    wire [1:0] signal_wire_61;
    reg [1:0] signal_reg_223;
    wire signal_eq_468;
    wire signal_and_449;
    wire signal_or_71;
    wire signal_not_98;
    wire signal_and_450;
    wire signal_and_451;
    wire signal_and_452;
    wire signal_and_453;
    wire [7:0] signal_mux_280;
    wire signal_eq_469;
    wire signal_eq_470;
    wire signal_and_454;
    wire signal_and_455;
    wire [7:0] signal_mux_281;
    wire [7:0] signal_wire_62;
    reg [7:0] signal_reg_224;
    wire [7:0] signal_wire_63;
    wire signal_select_386;
    wire [7:0] signal_xor_9;
    wire [7:0] signal_not_99;
    wire [7:0] signal_and_456;
    wire [7:0] signal_or_72;
    reg [7:0] signal_mux_282;
    wire signal_select_387;
    wire signal_eq_471;
    wire signal_mux_283;
    wire signal_select_388;
    wire signal_eq_472;
    wire signal_mux_284;
    wire signal_select_389;
    wire signal_eq_473;
    wire signal_mux_285;
    wire signal_select_390;
    wire signal_eq_474;
    wire signal_mux_286;
    wire signal_select_391;
    wire signal_eq_475;
    wire signal_mux_287;
    wire signal_select_392;
    wire signal_eq_476;
    wire signal_mux_288;
    wire signal_select_393;
    wire signal_eq_477;
    wire signal_mux_289;
    wire signal_select_394;
    wire signal_eq_478;
    wire signal_mux_290;
    wire [7:0] signal_cat_41;
    wire signal_and_457;
    wire signal_and_458;
    wire [7:0] signal_mux_291;
    wire signal_eq_479;
    wire signal_and_459;
    wire signal_and_460;
    wire [7:0] signal_mux_292;
    wire signal_eq_480;
    wire signal_and_461;
    wire signal_not_100;
    wire signal_not_101;
    wire signal_and_462;
    wire [1:0] signal_mux_293;
    wire [9:0] signal_select_395;
    wire signal_eq_481;
    wire signal_not_102;
    wire signal_eq_482;
    wire [2:0] signal_select_396;
    wire signal_eq_483;
    wire signal_or_73;
    wire signal_not_103;
    wire signal_or_74;
    wire [6:0] signal_select_397;
    wire signal_eq_484;
    wire signal_not_104;
    wire signal_eq_485;
    wire [2:0] signal_select_398;
    wire signal_eq_486;
    wire signal_or_75;
    wire signal_or_76;
    wire [3:0] signal_select_399;
    wire signal_eq_487;
    wire signal_not_105;
    wire signal_eq_488;
    wire signal_eq_489;
    wire signal_or_77;
    wire signal_not_106;
    wire signal_and_463;
    wire [2:0] signal_select_400;
    wire signal_eq_490;
    wire signal_or_78;
    wire signal_select_401;
    wire signal_select_402;
    wire signal_and_464;
    wire [5:0] signal_select_403;
    wire signal_eq_491;
    wire signal_not_107;
    wire signal_or_79;
    wire [6:0] signal_select_404;
    wire signal_eq_492;
    wire signal_not_108;
    wire [6:0] signal_select_405;
    wire signal_eq_493;
    wire signal_not_109;
    wire [1:0] signal_select_406;
    wire signal_eq_494;
    wire signal_not_110;
    wire signal_eq_495;
    wire signal_eq_496;
    wire signal_eq_497;
    wire signal_or_80;
    wire signal_or_81;
    wire signal_and_465;
    wire signal_eq_498;
    wire [2:0] signal_select_407;
    wire signal_eq_499;
    wire signal_or_82;
    wire signal_or_83;
    wire signal_eq_500;
    wire signal_and_466;
    reg [15:0] signal_reg_225;
    wire signal_eq_501;
    wire signal_and_467;
    reg [15:0] signal_reg_226;
    wire signal_eq_502;
    wire signal_and_468;
    reg [15:0] signal_reg_227;
    wire signal_eq_503;
    wire signal_and_469;
    reg [15:0] signal_reg_228;
    wire signal_eq_504;
    wire signal_and_470;
    reg [15:0] signal_reg_229;
    wire signal_eq_505;
    wire signal_and_471;
    reg [15:0] signal_reg_230;
    wire signal_eq_506;
    wire signal_and_472;
    reg [15:0] signal_reg_231;
    wire signal_eq_507;
    wire signal_and_473;
    reg [15:0] signal_reg_232;
    wire signal_eq_508;
    wire signal_and_474;
    reg [15:0] signal_reg_233;
    wire signal_eq_509;
    wire signal_and_475;
    reg [15:0] signal_reg_234;
    wire signal_eq_510;
    wire signal_and_476;
    reg [15:0] signal_reg_235;
    wire signal_eq_511;
    wire signal_and_477;
    reg [15:0] signal_reg_236;
    wire signal_eq_512;
    wire signal_and_478;
    reg [15:0] signal_reg_237;
    wire signal_eq_513;
    wire signal_and_479;
    reg [15:0] signal_reg_238;
    wire signal_eq_514;
    wire signal_and_480;
    reg [15:0] signal_reg_239;
    wire signal_eq_515;
    wire signal_and_481;
    reg [15:0] signal_reg_240;
    wire signal_eq_516;
    wire signal_and_482;
    reg [15:0] signal_reg_241;
    wire signal_eq_517;
    wire signal_and_483;
    reg [15:0] signal_reg_242;
    wire signal_eq_518;
    wire signal_and_484;
    reg [15:0] signal_reg_243;
    wire signal_eq_519;
    wire signal_and_485;
    reg [15:0] signal_reg_244;
    wire signal_eq_520;
    wire signal_and_486;
    reg [15:0] signal_reg_245;
    wire signal_eq_521;
    wire signal_and_487;
    reg [15:0] signal_reg_246;
    wire signal_eq_522;
    wire signal_and_488;
    reg [15:0] signal_reg_247;
    wire signal_eq_523;
    wire signal_and_489;
    reg [15:0] signal_reg_248;
    wire signal_eq_524;
    wire signal_and_490;
    reg [15:0] signal_reg_249;
    wire signal_eq_525;
    wire signal_and_491;
    reg [15:0] signal_reg_250;
    wire signal_eq_526;
    wire signal_and_492;
    reg [15:0] signal_reg_251;
    wire signal_eq_527;
    wire signal_and_493;
    reg [15:0] signal_reg_252;
    wire signal_eq_528;
    wire signal_and_494;
    reg [15:0] signal_reg_253;
    wire signal_eq_529;
    wire signal_and_495;
    reg [15:0] signal_reg_254;
    wire signal_eq_530;
    wire signal_and_496;
    reg [15:0] signal_reg_255;
    wire signal_eq_531;
    wire signal_and_497;
    reg [15:0] signal_reg_256;
    wire signal_eq_532;
    wire signal_and_498;
    reg [15:0] signal_reg_257;
    wire signal_eq_533;
    wire signal_and_499;
    reg [15:0] signal_reg_258;
    wire signal_eq_534;
    wire signal_and_500;
    reg [15:0] signal_reg_259;
    wire signal_eq_535;
    wire signal_and_501;
    reg [15:0] signal_reg_260;
    wire signal_eq_536;
    wire signal_and_502;
    reg [15:0] signal_reg_261;
    wire signal_eq_537;
    wire signal_and_503;
    reg [15:0] signal_reg_262;
    wire signal_eq_538;
    wire signal_and_504;
    reg [15:0] signal_reg_263;
    wire signal_eq_539;
    wire signal_and_505;
    reg [15:0] signal_reg_264;
    wire signal_eq_540;
    wire signal_and_506;
    reg [15:0] signal_reg_265;
    wire signal_eq_541;
    wire signal_and_507;
    reg [15:0] signal_reg_266;
    wire signal_eq_542;
    wire signal_and_508;
    reg [15:0] signal_reg_267;
    wire signal_eq_543;
    wire signal_and_509;
    reg [15:0] signal_reg_268;
    wire signal_eq_544;
    wire signal_and_510;
    reg [15:0] signal_reg_269;
    wire signal_eq_545;
    wire signal_and_511;
    reg [15:0] signal_reg_270;
    wire signal_eq_546;
    wire signal_and_512;
    reg [15:0] signal_reg_271;
    wire signal_eq_547;
    wire signal_and_513;
    reg [15:0] signal_reg_272;
    wire signal_eq_548;
    wire signal_and_514;
    reg [15:0] signal_reg_273;
    wire signal_eq_549;
    wire signal_and_515;
    reg [15:0] signal_reg_274;
    wire signal_eq_550;
    wire signal_and_516;
    reg [15:0] signal_reg_275;
    wire signal_eq_551;
    wire signal_and_517;
    reg [15:0] signal_reg_276;
    wire signal_eq_552;
    wire signal_and_518;
    reg [15:0] signal_reg_277;
    wire signal_eq_553;
    wire signal_and_519;
    reg [15:0] signal_reg_278;
    wire signal_eq_554;
    wire signal_and_520;
    reg [15:0] signal_reg_279;
    wire signal_eq_555;
    wire signal_and_521;
    reg [15:0] signal_reg_280;
    wire signal_eq_556;
    wire signal_and_522;
    reg [15:0] signal_reg_281;
    wire signal_eq_557;
    wire signal_and_523;
    reg [15:0] signal_reg_282;
    wire signal_eq_558;
    wire signal_and_524;
    reg [15:0] signal_reg_283;
    wire signal_eq_559;
    wire signal_and_525;
    reg [15:0] signal_reg_284;
    wire signal_eq_560;
    wire signal_and_526;
    reg [15:0] signal_reg_285;
    wire signal_eq_561;
    wire signal_and_527;
    reg [15:0] signal_reg_286;
    wire signal_eq_562;
    wire signal_and_528;
    reg [15:0] signal_reg_287;
    wire signal_eq_563;
    wire signal_and_529;
    reg [15:0] signal_reg_288;
    wire [5:0] signal_select_408;
    wire signal_not_111;
    wire signal_and_530;
    wire signal_select_409;
    wire signal_select_410;
    wire signal_select_411;
    wire signal_select_412;
    wire signal_select_413;
    wire signal_select_414;
    wire signal_select_415;
    reg [7:0] signal_reg_289;
    reg [7:0] signal_reg_290;
    wire signal_eq_564;
    wire [7:0] signal_mux_294;
    wire signal_select_416;
    reg signal_mux_295;
    wire signal_not_112;
    wire signal_and_531;
    wire signal_not_113;
    wire [1:0] signal_select_417;
    reg signal_mux_296;
    wire signal_not_114;
    wire signal_eq_565;
    wire signal_and_532;
    wire signal_or_84;
    wire [5:0] signal_mux_297;
    wire signal_eq_566;
    wire signal_and_533;
    wire signal_and_534;
    wire signal_select_418;
    wire signal_select_419;
    wire signal_select_420;
    wire signal_select_421;
    wire signal_select_422;
    wire signal_select_423;
    wire signal_select_424;
    wire signal_select_425;
    wire signal_eq_567;
    wire [7:0] signal_mux_298;
    wire signal_select_426;
    wire [2:0] signal_select_427;
    reg signal_mux_299;
    wire signal_not_115;
    wire signal_eq_568;
    wire signal_and_535;
    wire signal_and_536;
    wire signal_eq_569;
    wire signal_not_116;
    wire signal_and_537;
    wire signal_and_538;
    wire signal_eq_570;
    wire signal_eq_571;
    wire signal_and_539;
    wire signal_and_540;
    wire signal_eq_572;
    wire signal_eq_573;
    wire signal_and_541;
    wire signal_and_542;
    wire [7:0] signal_xor_10;
    wire [7:0] signal_not_117;
    wire [7:0] signal_and_543;
    wire [7:0] signal_or_85;
    reg [7:0] signal_mux_300;
    wire signal_select_428;
    wire signal_eq_574;
    wire signal_mux_301;
    wire signal_select_429;
    wire signal_eq_575;
    wire signal_mux_302;
    wire signal_select_430;
    wire signal_eq_576;
    wire signal_mux_303;
    wire signal_select_431;
    wire signal_eq_577;
    wire signal_mux_304;
    wire signal_select_432;
    wire signal_eq_578;
    wire signal_mux_305;
    wire signal_select_433;
    wire signal_eq_579;
    wire signal_mux_306;
    wire signal_select_434;
    wire signal_eq_580;
    wire signal_mux_307;
    wire signal_not_118;
    wire signal_select_435;
    wire signal_eq_581;
    wire signal_mux_308;
    wire [7:0] signal_cat_42;
    wire signal_and_544;
    wire signal_and_545;
    wire [7:0] signal_mux_309;
    wire signal_eq_582;
    wire signal_and_546;
    wire signal_and_547;
    wire [7:0] signal_mux_310;
    wire signal_eq_583;
    wire signal_and_548;
    wire signal_and_549;
    wire [7:0] signal_mux_311;
    wire signal_eq_584;
    wire signal_and_550;
    wire [7:0] signal_mux_312;
    wire [7:0] signal_wire_64;
    reg [7:0] signal_reg_291;
    wire [7:0] signal_xor_11;
    wire [7:0] signal_not_119;
    wire [7:0] signal_and_551;
    wire [7:0] signal_or_86;
    wire [1:0] signal_select_436;
    reg [7:0] signal_mux_313;
    wire signal_select_437;
    wire signal_eq_585;
    wire signal_mux_314;
    wire signal_select_438;
    wire signal_eq_586;
    wire signal_mux_315;
    wire signal_select_439;
    wire signal_eq_587;
    wire signal_mux_316;
    wire signal_select_440;
    wire signal_eq_588;
    wire signal_mux_317;
    wire signal_select_441;
    wire signal_eq_589;
    wire signal_mux_318;
    wire signal_select_442;
    wire signal_eq_590;
    wire signal_mux_319;
    wire signal_select_443;
    wire signal_eq_591;
    wire signal_mux_320;
    wire signal_select_444;
    wire signal_eq_592;
    wire signal_mux_321;
    wire [7:0] signal_cat_43;
    wire signal_select_445;
    wire [7:0] signal_mux_322;
    wire signal_select_446;
    wire signal_mux_323;
    wire signal_not_120;
    wire signal_select_447;
    wire signal_not_121;
    wire signal_or_87;
    wire signal_not_122;
    wire signal_and_552;
    wire signal_and_553;
    wire signal_and_554;
    wire [7:0] signal_mux_324;
    wire signal_eq_593;
    wire signal_and_555;
    wire signal_and_556;
    wire [7:0] signal_mux_325;
    wire signal_eq_594;
    wire signal_and_557;
    wire signal_and_558;
    wire [7:0] signal_mux_326;
    wire signal_eq_595;
    wire signal_and_559;
    wire [7:0] signal_mux_327;
    wire [7:0] signal_wire_65;
    reg [7:0] signal_reg_292;
    wire [7:0] signal_sub_6;
    wire signal_eq_596;
    wire signal_not_123;
    wire signal_eq_597;
    wire signal_and_560;
    wire signal_and_561;
    wire signal_and_562;
    wire [7:0] signal_mux_328;
    wire signal_eq_598;
    wire signal_and_563;
    wire signal_and_564;
    wire [7:0] signal_mux_329;
    wire signal_eq_599;
    wire signal_and_565;
    wire signal_and_566;
    wire [7:0] signal_mux_330;
    wire signal_eq_600;
    wire signal_and_567;
    wire [7:0] signal_mux_331;
    wire [7:0] signal_wire_66;
    reg [7:0] signal_reg_293;
    wire [7:0] signal_select_448;
    wire [6:0] signal_select_449;
    wire [7:0] signal_cat_44;
    wire [6:0] signal_select_450;
    wire [7:0] signal_cat_45;
    wire [7:0] signal_mux_332;
    wire [6:0] signal_select_451;
    wire [7:0] signal_cat_46;
    wire [6:0] signal_select_452;
    wire [7:0] signal_cat_47;
    wire [7:0] signal_mux_333;
    wire signal_and_568;
    wire signal_and_569;
    wire [7:0] signal_mux_334;
    wire signal_and_570;
    wire signal_and_571;
    wire [7:0] signal_mux_335;
    wire signal_eq_601;
    wire signal_and_572;
    wire signal_and_573;
    wire [7:0] signal_mux_336;
    wire signal_eq_602;
    wire signal_and_574;
    wire signal_and_575;
    wire [7:0] signal_mux_337;
    wire signal_eq_603;
    wire signal_and_576;
    wire [7:0] signal_mux_338;
    wire [7:0] signal_wire_67;
    reg [7:0] signal_reg_294;
    wire [2:0] signal_select_453;
    reg [7:0] signal_mux_339;
    wire [6:0] signal_select_454;
    wire [7:0] signal_cat_48;
    wire [6:0] signal_select_455;
    wire signal_select_456;
    wire signal_select_457;
    wire signal_select_458;
    wire signal_select_459;
    wire signal_select_460;
    wire signal_select_461;
    wire signal_select_462;
    wire [7:0] signal_const_692;
    reg [7:0] signal_reg_295;
    reg [7:0] signal_reg_296;
    wire [7:0] signal_and_577;
    wire [7:0] signal_wire_68;
    reg [7:0] signal_reg_297;
    reg [7:0] signal_reg_298;
    wire signal_select_463;
    wire signal_eq_604;
    wire [7:0] signal_mux_340;
    wire signal_select_464;
    reg signal_mux_341;
    wire [7:0] signal_cat_49;
    wire [7:0] signal_mux_342;
    wire [6:0] signal_select_465;
    wire [7:0] signal_cat_50;
    wire [6:0] signal_select_466;
    wire [7:0] signal_cat_51;
    wire signal_select_467;
    wire signal_eq_605;
    wire [7:0] signal_mux_343;
    wire signal_not_124;
    wire signal_eq_606;
    wire signal_and_578;
    wire signal_and_579;
    wire [7:0] signal_mux_344;
    wire signal_select_468;
    wire signal_eq_607;
    wire signal_not_125;
    wire signal_eq_608;
    wire signal_and_580;
    wire signal_and_581;
    wire [7:0] signal_mux_345;
    wire signal_eq_609;
    wire signal_eq_610;
    wire signal_and_582;
    wire signal_and_583;
    wire [7:0] signal_mux_346;
    wire signal_eq_611;
    wire signal_eq_612;
    wire signal_and_584;
    wire signal_and_585;
    wire [7:0] signal_mux_347;
    wire signal_eq_613;
    wire signal_and_586;
    wire [7:0] signal_mux_348;
    wire [7:0] signal_wire_69;
    reg [7:0] signal_reg_299;
    wire signal_eq_614;
    wire signal_eq_615;
    wire signal_and_587;
    wire signal_and_588;
    wire signal_eq_616;
    wire signal_eq_617;
    wire signal_and_589;
    wire signal_or_88;
    wire signal_or_89;
    wire signal_or_90;
    wire signal_or_91;
    wire signal_or_92;
    wire signal_or_93;
    wire [5:0] signal_mux_349;
    wire [5:0] signal_add_3;
    wire signal_eq_618;
    wire signal_and_590;
    wire signal_or_94;
    wire [12:0] signal_sub_7;
    wire [12:0] signal_select_469;
    wire signal_eq_619;
    wire signal_not_126;
    wire signal_eq_620;
    wire signal_and_591;
    wire signal_and_592;
    wire [12:0] signal_mux_350;
    wire [12:0] signal_mux_351;
    wire [12:0] signal_wire_70;
    reg [12:0] signal_reg_300;
    wire signal_eq_621;
    wire signal_not_127;
    wire signal_not_128;
    wire signal_and_593;
    wire signal_and_594;
    wire signal_and_595;
    wire [5:0] signal_mux_352;
    wire [2:0] signal_select_470;
    wire signal_eq_622;
    wire [2:0] signal_select_471;
    wire signal_eq_623;
    wire signal_and_596;
    wire signal_not_129;
    wire signal_and_597;
    wire [5:0] signal_mux_353;
    wire [5:0] signal_mux_354;
    wire [5:0] signal_wire_71;
    reg [5:0] signal_reg_301;
    wire [5:0] signal_mux_355;
    reg [15:0] signal_mux_356;
    wire [2:0] signal_select_472;
    reg signal_mux_357;
    wire signal_and_598;
    wire [1:0] signal_mux_358;
    wire signal_eq_624;
    wire signal_and_599;
    wire signal_and_600;
    wire [1:0] signal_mux_359;
    wire [1:0] signal_wire_72;
    reg [1:0] signal_reg_302;
    wire signal_eq_625;
    wire signal_and_601;
    reg host_do_write_instr;
    wire signal_and_602;
    wire signal_or_95;
    wire signal_not_130;
    wire signal_and_603;
    wire signal_and_604;
    wire signal_and_605;
    wire signal_and_606;
    wire [7:0] signal_mux_360;
    wire signal_eq_626;
    wire signal_eq_627;
    wire signal_and_607;
    reg host_do_write_state;
    wire signal_and_608;
    wire signal_and_609;
    wire [7:0] signal_mux_361;
    wire [7:0] signal_wire_73;
    reg [7:0] signal_reg_303;
    wire [7:0] signal_wire_74;
    wire signal_select_473;
    wire signal_select_474;
    reg host_action_bank;
    wire signal_not_131;
    wire [7:0] signal_const_722;
    wire [7:0] signal_const_723;
    wire [7:0] signal_const_724;
    wire signal_eq_628;
    wire signal_and_610;
    wire signal_and_611;
    wire signal_or_96;
    wire signal_mux_362;
    wire signal_eq_629;
    wire signal_or_97;
    wire signal_and_612;
    wire signal_mux_363;
    wire signal_wire_75;
    reg host_hold_3;
    wire signal_eq_630;
    wire signal_and_613;
    wire signal_and_614;
    wire signal_or_98;
    wire signal_mux_364;
    wire signal_eq_631;
    wire signal_or_99;
    wire signal_and_615;
    wire signal_mux_365;
    wire signal_wire_76;
    reg host_hold_2;
    wire signal_eq_632;
    wire signal_and_616;
    wire signal_and_617;
    wire signal_or_100;
    wire signal_mux_366;
    wire signal_eq_633;
    wire signal_or_101;
    wire signal_and_618;
    wire signal_mux_367;
    wire signal_wire_77;
    reg host_hold_1;
    wire signal_eq_634;
    wire signal_and_619;
    wire signal_and_620;
    reg host_do_stop;
    wire signal_and_621;
    wire signal_or_102;
    wire signal_mux_368;
    reg [1:0] host_action_core;
    wire signal_eq_635;
    wire signal_and_622;
    reg host_do_resume;
    wire signal_and_623;
    reg host_do_restart;
    wire signal_or_103;
    wire signal_and_624;
    wire signal_mux_369;
    wire signal_wire_78;
    reg host_hold_0;
    wire [1:0] host_core;
    reg host_selected_hold;
    wire signal_not_132;
    wire signal_or_104;
    wire signal_or_105;
    wire signal_or_106;
    wire host_bad_hold;
    wire [7:0] signal_mux_370;
    wire signal_and_625;
    wire signal_eq_636;
    wire signal_not_133;
    wire signal_or_107;
    wire signal_and_626;
    wire [4:0] signal_select_475;
    wire [2:0] host_state_upper;
    wire signal_eq_637;
    wire signal_not_134;
    wire signal_or_108;
    wire signal_and_627;
    wire signal_and_628;
    wire [15:0] signal_cat_52;
    wire signal_eq_638;
    wire signal_not_135;
    wire [5:0] host_word_addr;
    wire signal_eq_639;
    wire signal_not_136;
    wire signal_or_109;
    wire signal_and_629;
    wire signal_or_110;
    wire signal_or_111;
    wire signal_or_112;
    wire host_bad_reserved;
    wire [7:0] signal_mux_371;
    wire signal_lt;
    wire signal_and_630;
    wire signal_eq_640;
    wire signal_and_631;
    reg [7:0] host_address;
    wire [2:0] host_state_sel;
    wire signal_lt_1;
    wire signal_and_632;
    wire host_bad_address;
    wire [7:0] signal_mux_372;
    wire [7:0] signal_const_743;
    wire signal_eq_641;
    wire [7:0] signal_const_744;
    wire signal_eq_642;
    wire signal_or_113;
    wire [7:0] signal_const_745;
    wire signal_eq_643;
    wire [7:0] signal_const_746;
    wire signal_eq_644;
    wire signal_or_114;
    wire [7:0] signal_const_747;
    wire signal_eq_645;
    wire [7:0] signal_const_748;
    wire signal_eq_646;
    wire signal_or_115;
    wire signal_eq_647;
    wire signal_eq_648;
    wire signal_eq_649;
    wire signal_eq_650;
    wire signal_and_633;
    reg [7:0] host_command;
    wire signal_eq_651;
    wire signal_or_116;
    wire signal_or_117;
    wire signal_or_118;
    wire signal_or_119;
    wire signal_or_120;
    wire signal_or_121;
    wire host_bad_command;
    wire [7:0] host_result;
    wire signal_eq_652;
    wire host_accepted;
    wire signal_and_634;
    reg host_do_write_owners;
    wire signal_and_635;
    wire signal_eq_653;
    wire host_execute;
    reg [7:0] host_data_low;
    wire [2:0] signal_mux_373;
    wire [2:0] signal_wire_79;
    reg [2:0] spi_byte_index;
    wire signal_eq_654;
    wire signal_wire_80;
    reg spi_byte_valid;
    wire signal_and_636;
    wire signal_select_476;
    reg signal_reg_304;
    reg host_mosi;
    wire [6:0] signal_select_477;
    wire [7:0] signal_cat_53;
    wire [2:0] signal_add_4;
    wire [2:0] signal_add_5;
    wire [2:0] signal_mux_374;
    wire [2:0] signal_mux_375;
    wire [2:0] signal_wire_81;
    reg [2:0] spi_bit_count;
    wire signal_eq_655;
    wire spi_byte_completed;
    wire [2:0] signal_mux_376;
    wire [2:0] signal_mux_377;
    wire [2:0] signal_wire_82;
    reg [2:0] spi_byte_count;
    wire spi_frame_full;
    wire signal_not_137;
    reg spi_sclk_prev;
    wire signal_not_138;
    wire signal_select_478;
    reg signal_reg_305;
    reg host_sclk;
    wire spi_selected;
    wire signal_and_637;
    wire spi_rise;
    wire spi_sample;
    wire [7:0] signal_mux_378;
    wire gnd;
    reg signal_reg_306;
    reg signal_reg_307;
    wire signal_and_638;
    wire signal_or_122;
    wire signal_wire_83;
    reg host_ready;
    wire signal_not_139;
    wire vdd;
    wire signal_wire_84;
    wire signal_not_140;
    wire signal_wire_85;
    wire [7:0] signal_wire_86;
    wire signal_select_479;
    reg signal_reg_308;
    reg host_cs_n;
    wire spi_cs_n;
    wire [7:0] signal_mux_379;
    wire [7:0] signal_wire_87;
    reg [7:0] spi_rx_shift;
    reg [7:0] host_data_high;
    wire [15:0] signal_cat_54;
    reg [15:0] host_uo_owners;
    wire [1:0] signal_select_480;
    reg signal_mux_380;
    wire [7:0] signal_cat_55;
    wire signal_select_481;
    wire [7:0] signal_cat_56;
    assign signal_select = signal_wire_12[0:0];
    assign signal_select_1 = signal_wire_13[0:0];
    assign signal_select_2 = signal_wire_14[0:0];
    assign signal_select_3 = signal_wire_15[0:0];
    assign signal_select_4 = host_uio_owners[1:0];
    always @* begin
        case (signal_select_4)
        0:
            signal_mux <= signal_select_3;
        1:
            signal_mux <= signal_select_2;
        2:
            signal_mux <= signal_select_1;
        default:
            signal_mux <= signal_select;
        endcase
    end
    assign signal_select_5 = signal_wire_12[1:1];
    assign signal_select_6 = signal_wire_13[1:1];
    assign signal_select_7 = signal_wire_14[1:1];
    assign signal_select_8 = signal_wire_15[1:1];
    assign signal_select_9 = host_uio_owners[3:2];
    always @* begin
        case (signal_select_9)
        0:
            signal_mux_1 <= signal_select_8;
        1:
            signal_mux_1 <= signal_select_7;
        2:
            signal_mux_1 <= signal_select_6;
        default:
            signal_mux_1 <= signal_select_5;
        endcase
    end
    assign signal_select_10 = signal_wire_12[2:2];
    assign signal_select_11 = signal_wire_13[2:2];
    assign signal_select_12 = signal_wire_14[2:2];
    assign signal_select_13 = signal_wire_15[2:2];
    assign signal_select_14 = host_uio_owners[5:4];
    always @* begin
        case (signal_select_14)
        0:
            signal_mux_2 <= signal_select_13;
        1:
            signal_mux_2 <= signal_select_12;
        2:
            signal_mux_2 <= signal_select_11;
        default:
            signal_mux_2 <= signal_select_10;
        endcase
    end
    assign signal_select_15 = signal_wire_12[3:3];
    assign signal_select_16 = signal_wire_13[3:3];
    assign signal_select_17 = signal_wire_14[3:3];
    assign signal_select_18 = signal_wire_15[3:3];
    assign signal_select_19 = host_uio_owners[7:6];
    always @* begin
        case (signal_select_19)
        0:
            signal_mux_3 <= signal_select_18;
        1:
            signal_mux_3 <= signal_select_17;
        2:
            signal_mux_3 <= signal_select_16;
        default:
            signal_mux_3 <= signal_select_15;
        endcase
    end
    assign signal_select_20 = signal_wire_12[4:4];
    assign signal_select_21 = signal_wire_13[4:4];
    assign signal_select_22 = signal_wire_14[4:4];
    assign signal_select_23 = signal_wire_15[4:4];
    assign signal_select_24 = host_uio_owners[9:8];
    always @* begin
        case (signal_select_24)
        0:
            signal_mux_4 <= signal_select_23;
        1:
            signal_mux_4 <= signal_select_22;
        2:
            signal_mux_4 <= signal_select_21;
        default:
            signal_mux_4 <= signal_select_20;
        endcase
    end
    assign signal_select_25 = signal_wire_12[5:5];
    assign signal_select_26 = signal_wire_13[5:5];
    assign signal_select_27 = signal_wire_14[5:5];
    assign signal_select_28 = signal_wire_15[5:5];
    assign signal_select_29 = host_uio_owners[11:10];
    always @* begin
        case (signal_select_29)
        0:
            signal_mux_5 <= signal_select_28;
        1:
            signal_mux_5 <= signal_select_27;
        2:
            signal_mux_5 <= signal_select_26;
        default:
            signal_mux_5 <= signal_select_25;
        endcase
    end
    assign signal_select_30 = signal_wire_12[6:6];
    assign signal_select_31 = signal_wire_13[6:6];
    assign signal_select_32 = signal_wire_14[6:6];
    assign signal_select_33 = signal_wire_15[6:6];
    assign signal_select_34 = host_uio_owners[13:12];
    always @* begin
        case (signal_select_34)
        0:
            signal_mux_6 <= signal_select_33;
        1:
            signal_mux_6 <= signal_select_32;
        2:
            signal_mux_6 <= signal_select_31;
        default:
            signal_mux_6 <= signal_select_30;
        endcase
    end
    assign signal_select_35 = signal_wire_12[7:7];
    assign signal_select_36 = signal_wire_13[7:7];
    assign signal_select_37 = signal_wire_14[7:7];
    assign signal_select_38 = signal_wire_15[7:7];
    assign signal_select_39 = host_uio_owners[15:14];
    always @* begin
        case (signal_select_39)
        0:
            signal_mux_7 <= signal_select_38;
        1:
            signal_mux_7 <= signal_select_37;
        2:
            signal_mux_7 <= signal_select_36;
        default:
            signal_mux_7 <= signal_select_35;
        endcase
    end
    assign signal_cat = { signal_mux_7,
                          signal_mux_6,
                          signal_mux_5,
                          signal_mux_4,
                          signal_mux_3,
                          signal_mux_2,
                          signal_mux_1,
                          signal_mux };
    assign signal_select_40 = signal_wire_16[0:0];
    assign signal_select_41 = signal_wire_17[0:0];
    assign signal_select_42 = signal_wire_18[0:0];
    assign signal_select_43 = signal_wire_19[0:0];
    assign signal_select_44 = host_uio_owners[1:0];
    always @* begin
        case (signal_select_44)
        0:
            signal_mux_8 <= signal_select_43;
        1:
            signal_mux_8 <= signal_select_42;
        2:
            signal_mux_8 <= signal_select_41;
        default:
            signal_mux_8 <= signal_select_40;
        endcase
    end
    assign signal_select_45 = signal_wire_16[1:1];
    assign signal_select_46 = signal_wire_17[1:1];
    assign signal_select_47 = signal_wire_18[1:1];
    assign signal_select_48 = signal_wire_19[1:1];
    assign signal_select_49 = host_uio_owners[3:2];
    always @* begin
        case (signal_select_49)
        0:
            signal_mux_9 <= signal_select_48;
        1:
            signal_mux_9 <= signal_select_47;
        2:
            signal_mux_9 <= signal_select_46;
        default:
            signal_mux_9 <= signal_select_45;
        endcase
    end
    assign signal_select_50 = signal_wire_16[2:2];
    assign signal_select_51 = signal_wire_17[2:2];
    assign signal_select_52 = signal_wire_18[2:2];
    assign signal_select_53 = signal_wire_19[2:2];
    assign signal_select_54 = host_uio_owners[5:4];
    always @* begin
        case (signal_select_54)
        0:
            signal_mux_10 <= signal_select_53;
        1:
            signal_mux_10 <= signal_select_52;
        2:
            signal_mux_10 <= signal_select_51;
        default:
            signal_mux_10 <= signal_select_50;
        endcase
    end
    assign signal_select_55 = signal_wire_16[3:3];
    assign signal_select_56 = signal_wire_17[3:3];
    assign signal_select_57 = signal_wire_18[3:3];
    assign signal_select_58 = signal_wire_19[3:3];
    assign signal_select_59 = host_uio_owners[7:6];
    always @* begin
        case (signal_select_59)
        0:
            signal_mux_11 <= signal_select_58;
        1:
            signal_mux_11 <= signal_select_57;
        2:
            signal_mux_11 <= signal_select_56;
        default:
            signal_mux_11 <= signal_select_55;
        endcase
    end
    assign signal_select_60 = signal_wire_16[4:4];
    assign signal_select_61 = signal_wire_17[4:4];
    assign signal_select_62 = signal_wire_18[4:4];
    assign signal_select_63 = signal_wire_19[4:4];
    assign signal_select_64 = host_uio_owners[9:8];
    always @* begin
        case (signal_select_64)
        0:
            signal_mux_12 <= signal_select_63;
        1:
            signal_mux_12 <= signal_select_62;
        2:
            signal_mux_12 <= signal_select_61;
        default:
            signal_mux_12 <= signal_select_60;
        endcase
    end
    assign signal_select_65 = signal_wire_16[5:5];
    assign signal_select_66 = signal_wire_17[5:5];
    assign signal_select_67 = signal_wire_18[5:5];
    assign signal_select_68 = signal_wire_19[5:5];
    assign signal_select_69 = host_uio_owners[11:10];
    always @* begin
        case (signal_select_69)
        0:
            signal_mux_13 <= signal_select_68;
        1:
            signal_mux_13 <= signal_select_67;
        2:
            signal_mux_13 <= signal_select_66;
        default:
            signal_mux_13 <= signal_select_65;
        endcase
    end
    assign signal_select_70 = signal_wire_16[6:6];
    assign signal_select_71 = signal_wire_17[6:6];
    assign signal_select_72 = signal_wire_18[6:6];
    assign signal_select_73 = signal_wire_19[6:6];
    assign signal_select_74 = host_uio_owners[13:12];
    always @* begin
        case (signal_select_74)
        0:
            signal_mux_14 <= signal_select_73;
        1:
            signal_mux_14 <= signal_select_72;
        2:
            signal_mux_14 <= signal_select_71;
        default:
            signal_mux_14 <= signal_select_70;
        endcase
    end
    assign signal_select_75 = signal_wire_16[7:7];
    assign signal_select_76 = signal_wire_17[7:7];
    assign signal_select_77 = signal_wire_18[7:7];
    assign signal_select_78 = signal_wire_19[7:7];
    assign signal_select_79 = host_uio_owners[15:14];
    always @* begin
        case (signal_select_79)
        0:
            signal_mux_15 <= signal_select_78;
        1:
            signal_mux_15 <= signal_select_77;
        2:
            signal_mux_15 <= signal_select_76;
        default:
            signal_mux_15 <= signal_select_75;
        endcase
    end
    assign signal_cat_1 = { signal_mux_15,
                            signal_mux_14,
                            signal_mux_13,
                            signal_mux_12,
                            signal_mux_11,
                            signal_mux_10,
                            signal_mux_9,
                            signal_mux_8 };
    assign signal_select_80 = signal_cat_55[0:0];
    assign signal_not = ~ spi_cs_n;
    assign signal_const = 8'b00000000;
    assign signal_select_81 = host_response[7:0];
    assign signal_const_2 = 16'b0000000000000000;
    assign signal_wire = signal_reg_73;
    assign signal_wire_1 = signal_reg_148;
    assign signal_wire_2 = signal_reg_223;
    assign signal_wire_3 = signal_reg_302;
    always @* begin
        case (host_core)
        0:
            signal_mux_16 <= signal_wire_3;
        1:
            signal_mux_16 <= signal_wire_2;
        2:
            signal_mux_16 <= signal_wire_1;
        default:
            signal_mux_16 <= signal_wire;
        endcase
    end
    assign signal_cat_2 = { host_selected_hold,
                            signal_mux_16 };
    assign signal_const_3 = 5'b00000;
    assign signal_cat_3 = { signal_const_3,
                            signal_cat_2 };
    assign signal_wire_4 = signal_reg_72;
    assign signal_wire_5 = signal_reg_147;
    assign signal_wire_6 = signal_reg_222;
    assign signal_wire_7 = signal_reg_301;
    always @* begin
        case (host_core)
        0:
            signal_mux_17 <= signal_wire_7;
        1:
            signal_mux_17 <= signal_wire_6;
        2:
            signal_mux_17 <= signal_wire_5;
        default:
            signal_mux_17 <= signal_wire_4;
        endcase
    end
    assign signal_cat_4 = { signal_mux_17,
                            signal_cat_3 };
    assign signal_const_4 = 2'b00;
    assign signal_cat_5 = { signal_const_4,
                            signal_cat_4 };
    assign signal_wire_8 = signal_mux_116;
    assign signal_wire_9 = signal_mux_196;
    assign signal_wire_10 = signal_mux_276;
    assign signal_wire_11 = signal_mux_356;
    always @* begin
        case (host_core)
        0:
            signal_mux_18 <= signal_wire_11;
        1:
            signal_mux_18 <= signal_wire_10;
        2:
            signal_mux_18 <= signal_wire_9;
        default:
            signal_mux_18 <= signal_wire_8;
        endcase
    end
    always @* begin
        case (host_core)
        0:
            signal_mux_19 <= signal_wire_74;
        1:
            signal_mux_19 <= signal_wire_63;
        2:
            signal_mux_19 <= signal_wire_53;
        default:
            signal_mux_19 <= signal_wire_43;
        endcase
    end
    assign signal_wire_12 = signal_reg_66;
    assign signal_wire_13 = signal_reg_141;
    assign signal_wire_14 = signal_reg_216;
    assign signal_wire_15 = signal_reg_291;
    always @* begin
        case (host_core)
        0:
            signal_mux_20 <= signal_wire_15;
        1:
            signal_mux_20 <= signal_wire_14;
        2:
            signal_mux_20 <= signal_wire_13;
        default:
            signal_mux_20 <= signal_wire_12;
        endcase
    end
    assign signal_wire_16 = signal_reg_67;
    assign signal_wire_17 = signal_reg_142;
    assign signal_wire_18 = signal_reg_217;
    assign signal_wire_19 = signal_reg_292;
    always @* begin
        case (host_core)
        0:
            signal_mux_21 <= signal_wire_19;
        1:
            signal_mux_21 <= signal_wire_18;
        2:
            signal_mux_21 <= signal_wire_17;
        default:
            signal_mux_21 <= signal_wire_16;
        endcase
    end
    assign signal_wire_20 = signal_reg_68;
    assign signal_wire_21 = signal_reg_143;
    assign signal_wire_22 = signal_reg_218;
    assign signal_wire_23 = signal_reg_293;
    always @* begin
        case (host_core)
        0:
            signal_mux_22 <= signal_wire_23;
        1:
            signal_mux_22 <= signal_wire_22;
        2:
            signal_mux_22 <= signal_wire_21;
        default:
            signal_mux_22 <= signal_wire_20;
        endcase
    end
    assign signal_wire_24 = signal_reg_69;
    assign signal_wire_25 = signal_reg_144;
    assign signal_wire_26 = signal_reg_219;
    assign signal_wire_27 = signal_reg_294;
    always @* begin
        case (host_core)
        0:
            signal_mux_23 <= signal_wire_27;
        1:
            signal_mux_23 <= signal_wire_26;
        2:
            signal_mux_23 <= signal_wire_25;
        default:
            signal_mux_23 <= signal_wire_24;
        endcase
    end
    assign signal_wire_28 = signal_reg_70;
    assign signal_wire_29 = signal_reg_145;
    assign signal_wire_30 = signal_reg_220;
    assign signal_wire_31 = signal_reg_299;
    always @* begin
        case (host_core)
        0:
            signal_mux_24 <= signal_wire_31;
        1:
            signal_mux_24 <= signal_wire_30;
        2:
            signal_mux_24 <= signal_wire_29;
        default:
            signal_mux_24 <= signal_wire_28;
        endcase
    end
    always @* begin
        case (host_state_sel)
        0:
            signal_mux_25 <= signal_mux_24;
        1:
            signal_mux_25 <= signal_mux_23;
        2:
            signal_mux_25 <= signal_mux_22;
        3:
            signal_mux_25 <= signal_mux_21;
        4:
            signal_mux_25 <= signal_mux_20;
        5:
            signal_mux_25 <= signal_mux_19;
        6:
            signal_mux_25 <= signal_const;
        default:
            signal_mux_25 <= signal_const;
        endcase
    end
    assign signal_cat_6 = { signal_const,
                            signal_mux_25 };
    assign signal_and = host_do_write_owners & host_action_bank;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_uio_owners <= signal_const_2;
        else
            if (signal_and)
                host_uio_owners <= signal_cat_54;
    end
    assign signal_select_82 = host_address[0:0];
    assign signal_mux_26 = signal_select_82 ? host_uio_owners : host_uo_owners;
    assign signal_mux_27 = signal_eq_641 ? signal_mux_26 : signal_const_2;
    assign signal_mux_28 = signal_eq_644 ? signal_cat_6 : signal_mux_27;
    assign signal_mux_29 = signal_eq_645 ? signal_mux_18 : signal_mux_28;
    assign signal_mux_30 = signal_eq_651 ? signal_cat_5 : signal_mux_29;
    assign signal_mux_31 = signal_eq_652 ? signal_mux_30 : signal_const_2;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_response <= signal_const_2;
        else
            if (host_execute)
                host_response <= signal_mux_31;
    end
    assign signal_select_83 = host_response[15:8];
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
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
            host_tx_byte <= signal_select_83;
        6:
            host_tx_byte <= signal_select_81;
        default:
            host_tx_byte <= signal_const;
        endcase
    end
    assign signal_wire_32 = host_tx_byte;
    assign signal_select_84 = spi_tx_shift[6:0];
    assign signal_cat_7 = { signal_select_84,
                            gnd };
    assign signal_const_16 = 3'b000;
    assign spi_tx_byte_boundary = spi_bit_count == signal_const_16;
    assign signal_mux_32 = spi_tx_byte_boundary ? signal_wire_32 : signal_cat_7;
    assign signal_not_1 = ~ spi_frame_full;
    assign signal_not_2 = ~ host_sclk;
    assign signal_and_1 = spi_selected & signal_not_2;
    assign spi_fall = signal_and_1 & spi_sclk_prev;
    assign signal_and_2 = spi_fall & signal_not_1;
    assign signal_mux_33 = signal_and_2 ? signal_mux_32 : spi_tx_shift;
    assign signal_mux_34 = spi_cs_n ? signal_wire_32 : signal_mux_33;
    assign signal_wire_33 = signal_mux_34;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            spi_tx_shift <= signal_const;
        else
            spi_tx_shift <= signal_wire_33;
    end
    assign signal_select_85 = spi_tx_shift[7:7];
    assign host_miso = signal_select_85 & signal_not;
    assign signal_select_86 = signal_cat_55[2:2];
    assign signal_select_87 = signal_cat_55[3:3];
    assign signal_select_88 = signal_cat_55[4:4];
    assign signal_select_89 = signal_cat_55[5:5];
    assign signal_select_90 = signal_cat_55[6:6];
    assign signal_select_91 = signal_wire_43[0:0];
    assign signal_select_92 = signal_wire_53[0:0];
    assign signal_select_93 = signal_wire_63[0:0];
    assign signal_select_94 = signal_wire_74[0:0];
    assign signal_select_95 = host_uo_owners[1:0];
    always @* begin
        case (signal_select_95)
        0:
            signal_mux_35 <= signal_select_94;
        1:
            signal_mux_35 <= signal_select_93;
        2:
            signal_mux_35 <= signal_select_92;
        default:
            signal_mux_35 <= signal_select_91;
        endcase
    end
    assign signal_select_96 = signal_wire_43[1:1];
    assign signal_select_97 = signal_wire_53[1:1];
    assign signal_select_98 = signal_wire_63[1:1];
    assign signal_select_99 = signal_wire_74[1:1];
    assign signal_select_100 = host_uo_owners[3:2];
    always @* begin
        case (signal_select_100)
        0:
            signal_mux_36 <= signal_select_99;
        1:
            signal_mux_36 <= signal_select_98;
        2:
            signal_mux_36 <= signal_select_97;
        default:
            signal_mux_36 <= signal_select_96;
        endcase
    end
    assign signal_select_101 = signal_wire_43[2:2];
    assign signal_select_102 = signal_wire_53[2:2];
    assign signal_select_103 = signal_wire_63[2:2];
    assign signal_select_104 = signal_wire_74[2:2];
    assign signal_select_105 = host_uo_owners[5:4];
    always @* begin
        case (signal_select_105)
        0:
            signal_mux_37 <= signal_select_104;
        1:
            signal_mux_37 <= signal_select_103;
        2:
            signal_mux_37 <= signal_select_102;
        default:
            signal_mux_37 <= signal_select_101;
        endcase
    end
    assign signal_select_106 = signal_wire_43[3:3];
    assign signal_select_107 = signal_wire_53[3:3];
    assign signal_select_108 = signal_wire_63[3:3];
    assign signal_select_109 = signal_wire_74[3:3];
    assign signal_select_110 = host_uo_owners[7:6];
    always @* begin
        case (signal_select_110)
        0:
            signal_mux_38 <= signal_select_109;
        1:
            signal_mux_38 <= signal_select_108;
        2:
            signal_mux_38 <= signal_select_107;
        default:
            signal_mux_38 <= signal_select_106;
        endcase
    end
    assign signal_select_111 = signal_wire_43[4:4];
    assign signal_select_112 = signal_wire_53[4:4];
    assign signal_select_113 = signal_wire_63[4:4];
    assign signal_select_114 = signal_wire_74[4:4];
    assign signal_select_115 = host_uo_owners[9:8];
    always @* begin
        case (signal_select_115)
        0:
            signal_mux_39 <= signal_select_114;
        1:
            signal_mux_39 <= signal_select_113;
        2:
            signal_mux_39 <= signal_select_112;
        default:
            signal_mux_39 <= signal_select_111;
        endcase
    end
    assign signal_select_116 = signal_wire_43[5:5];
    assign signal_select_117 = signal_wire_53[5:5];
    assign signal_select_118 = signal_wire_63[5:5];
    assign signal_select_119 = signal_wire_74[5:5];
    assign signal_select_120 = host_uo_owners[11:10];
    always @* begin
        case (signal_select_120)
        0:
            signal_mux_40 <= signal_select_119;
        1:
            signal_mux_40 <= signal_select_118;
        2:
            signal_mux_40 <= signal_select_117;
        default:
            signal_mux_40 <= signal_select_116;
        endcase
    end
    assign signal_select_121 = signal_wire_43[6:6];
    assign signal_select_122 = signal_wire_53[6:6];
    assign signal_select_123 = signal_wire_63[6:6];
    assign signal_select_124 = signal_wire_74[6:6];
    assign signal_select_125 = host_uo_owners[13:12];
    always @* begin
        case (signal_select_125)
        0:
            signal_mux_41 <= signal_select_124;
        1:
            signal_mux_41 <= signal_select_123;
        2:
            signal_mux_41 <= signal_select_122;
        default:
            signal_mux_41 <= signal_select_121;
        endcase
    end
    assign signal_xor = signal_reg_74 ^ signal_select_187;
    assign signal_not_3 = ~ signal_select_187;
    assign signal_and_3 = signal_reg_74 & signal_not_3;
    assign signal_or = signal_reg_74 | signal_select_187;
    always @* begin
        case (signal_select_175)
        0:
            signal_mux_42 <= signal_select_187;
        1:
            signal_mux_42 <= signal_or;
        2:
            signal_mux_42 <= signal_and_3;
        default:
            signal_mux_42 <= signal_xor;
        endcase
    end
    assign signal_select_126 = signal_reg_74[0:0];
    assign signal_eq = signal_select_209 == signal_const_16;
    assign signal_mux_43 = signal_eq ? signal_mux_83 : signal_select_126;
    assign signal_select_127 = signal_reg_74[1:1];
    assign signal_const_19 = 3'b001;
    assign signal_eq_1 = signal_select_209 == signal_const_19;
    assign signal_mux_44 = signal_eq_1 ? signal_mux_83 : signal_select_127;
    assign signal_select_128 = signal_reg_74[2:2];
    assign signal_const_20 = 3'b010;
    assign signal_eq_2 = signal_select_209 == signal_const_20;
    assign signal_mux_45 = signal_eq_2 ? signal_mux_83 : signal_select_128;
    assign signal_select_129 = signal_reg_74[3:3];
    assign signal_const_21 = 3'b011;
    assign signal_eq_3 = signal_select_209 == signal_const_21;
    assign signal_mux_46 = signal_eq_3 ? signal_mux_83 : signal_select_129;
    assign signal_select_130 = signal_reg_74[4:4];
    assign signal_const_22 = 3'b100;
    assign signal_eq_4 = signal_select_209 == signal_const_22;
    assign signal_mux_47 = signal_eq_4 ? signal_mux_83 : signal_select_130;
    assign signal_select_131 = signal_reg_74[5:5];
    assign signal_const_23 = 3'b101;
    assign signal_eq_5 = signal_select_209 == signal_const_23;
    assign signal_mux_48 = signal_eq_5 ? signal_mux_83 : signal_select_131;
    assign signal_select_132 = signal_reg_74[6:6];
    assign signal_const_24 = 3'b110;
    assign signal_eq_6 = signal_select_209 == signal_const_24;
    assign signal_mux_49 = signal_eq_6 ? signal_mux_83 : signal_select_132;
    assign signal_select_133 = signal_reg_74[7:7];
    assign signal_const_25 = 3'b111;
    assign signal_eq_7 = signal_select_209 == signal_const_25;
    assign signal_mux_50 = signal_eq_7 ? signal_mux_83 : signal_select_133;
    assign signal_cat_8 = { signal_mux_50,
                            signal_mux_49,
                            signal_mux_48,
                            signal_mux_47,
                            signal_mux_46,
                            signal_mux_45,
                            signal_mux_44,
                            signal_mux_43 };
    assign signal_and_4 = signal_eq_135 & signal_select_202;
    assign signal_and_5 = signal_and_150 & signal_and_4;
    assign signal_mux_51 = signal_and_5 ? signal_cat_8 : signal_reg_74;
    assign signal_eq_8 = signal_select_209 == signal_const_25;
    assign signal_and_6 = signal_eq_139 & signal_eq_8;
    assign signal_and_7 = signal_and_150 & signal_and_6;
    assign signal_mux_52 = signal_and_7 ? signal_mux_99 : signal_mux_51;
    assign signal_eq_9 = signal_select_209 == signal_const_23;
    assign signal_and_8 = signal_eq_141 & signal_eq_9;
    assign signal_not_4 = ~ signal_mux_117;
    assign signal_not_5 = ~ signal_not_31;
    assign signal_const_31 = 2'b10;
    assign signal_const_32 = 2'b01;
    assign signal_and_9 = signal_and_150 & signal_and_142;
    assign signal_mux_53 = signal_and_9 ? signal_const_32 : signal_reg_73;
    assign signal_const_33 = 10'b0000000000;
    assign signal_select_134 = signal_mux_116[9:0];
    assign signal_eq_10 = signal_select_134 == signal_const_33;
    assign signal_not_6 = ~ signal_eq_10;
    assign signal_eq_11 = signal_select_135 == signal_const_19;
    assign signal_select_135 = signal_mux_116[12:10];
    assign signal_eq_12 = signal_select_135 == signal_const_16;
    assign signal_or_1 = signal_eq_12 | signal_eq_11;
    assign signal_not_7 = ~ signal_or_1;
    assign signal_or_2 = signal_not_7 | signal_not_6;
    assign signal_const_36 = 7'b0000000;
    assign signal_select_136 = signal_mux_116[9:3];
    assign signal_eq_13 = signal_select_136 == signal_const_36;
    assign signal_not_8 = ~ signal_eq_13;
    assign signal_eq_14 = signal_select_137 == signal_const_22;
    assign signal_select_137 = signal_mux_116[12:10];
    assign signal_eq_15 = signal_select_137 == signal_const_21;
    assign signal_or_3 = signal_eq_15 | signal_eq_14;
    assign signal_or_4 = signal_or_3 | signal_not_8;
    assign signal_const_39 = 4'b0000;
    assign signal_select_138 = signal_mux_116[9:6];
    assign signal_eq_16 = signal_select_138 == signal_const_39;
    assign signal_not_9 = ~ signal_eq_16;
    assign signal_eq_17 = signal_select_139 == signal_const_24;
    assign signal_eq_18 = signal_select_139 == signal_const_23;
    assign signal_or_5 = signal_eq_18 | signal_eq_17;
    assign signal_not_10 = ~ signal_or_5;
    assign signal_and_10 = signal_not_10 & signal_not_9;
    assign signal_select_139 = signal_mux_116[12:10];
    assign signal_eq_19 = signal_select_139 == signal_const_25;
    assign signal_or_6 = signal_eq_19 | signal_and_10;
    assign signal_select_140 = signal_mux_116[3:3];
    assign signal_select_141 = signal_mux_116[2:2];
    assign signal_and_11 = signal_select_141 & signal_select_140;
    assign signal_const_43 = 6'b000000;
    assign signal_select_142 = signal_mux_116[9:4];
    assign signal_eq_20 = signal_select_142 == signal_const_43;
    assign signal_not_11 = ~ signal_eq_20;
    assign signal_or_7 = signal_not_11 | signal_and_11;
    assign signal_select_143 = signal_mux_116[9:3];
    assign signal_eq_21 = signal_select_143 == signal_const_36;
    assign signal_not_12 = ~ signal_eq_21;
    assign signal_select_144 = signal_mux_116[9:3];
    assign signal_eq_22 = signal_select_144 == signal_const_36;
    assign signal_not_13 = ~ signal_eq_22;
    assign signal_select_145 = signal_mux_116[9:8];
    assign signal_eq_23 = signal_select_145 == signal_const_4;
    assign signal_not_14 = ~ signal_eq_23;
    assign signal_eq_24 = signal_select_146 == signal_const_20;
    assign signal_eq_25 = signal_select_146 == signal_const_19;
    assign signal_eq_26 = signal_select_146 == signal_const_16;
    assign signal_or_8 = signal_eq_26 | signal_eq_25;
    assign signal_or_9 = signal_or_8 | signal_eq_24;
    assign signal_and_12 = signal_or_9 & signal_not_14;
    assign signal_eq_27 = signal_select_146 == signal_const_25;
    assign signal_select_146 = signal_mux_116[12:10];
    assign signal_eq_28 = signal_select_146 == signal_const_24;
    assign signal_or_10 = signal_eq_28 | signal_eq_27;
    assign signal_or_11 = signal_or_10 | signal_and_12;
    assign signal_const_52 = 6'b111111;
    assign signal_eq_29 = host_word_addr == signal_const_52;
    assign signal_and_13 = signal_and_147 & signal_eq_29;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg <= signal_const_116;
        else
            if (signal_and_13)
                signal_reg <= signal_cat_54;
    end
    assign signal_const_53 = 6'b111110;
    assign signal_eq_30 = host_word_addr == signal_const_53;
    assign signal_and_14 = signal_and_147 & signal_eq_30;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_1 <= signal_const_116;
        else
            if (signal_and_14)
                signal_reg_1 <= signal_cat_54;
    end
    assign signal_const_54 = 6'b111101;
    assign signal_eq_31 = host_word_addr == signal_const_54;
    assign signal_and_15 = signal_and_147 & signal_eq_31;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_2 <= signal_const_116;
        else
            if (signal_and_15)
                signal_reg_2 <= signal_cat_54;
    end
    assign signal_const_55 = 6'b111100;
    assign signal_eq_32 = host_word_addr == signal_const_55;
    assign signal_and_16 = signal_and_147 & signal_eq_32;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_3 <= signal_const_116;
        else
            if (signal_and_16)
                signal_reg_3 <= signal_cat_54;
    end
    assign signal_const_56 = 6'b111011;
    assign signal_eq_33 = host_word_addr == signal_const_56;
    assign signal_and_17 = signal_and_147 & signal_eq_33;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_4 <= signal_const_116;
        else
            if (signal_and_17)
                signal_reg_4 <= signal_cat_54;
    end
    assign signal_const_57 = 6'b111010;
    assign signal_eq_34 = host_word_addr == signal_const_57;
    assign signal_and_18 = signal_and_147 & signal_eq_34;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_5 <= signal_const_116;
        else
            if (signal_and_18)
                signal_reg_5 <= signal_cat_54;
    end
    assign signal_const_58 = 6'b111001;
    assign signal_eq_35 = host_word_addr == signal_const_58;
    assign signal_and_19 = signal_and_147 & signal_eq_35;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_6 <= signal_const_116;
        else
            if (signal_and_19)
                signal_reg_6 <= signal_cat_54;
    end
    assign signal_const_59 = 6'b111000;
    assign signal_eq_36 = host_word_addr == signal_const_59;
    assign signal_and_20 = signal_and_147 & signal_eq_36;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_7 <= signal_const_116;
        else
            if (signal_and_20)
                signal_reg_7 <= signal_cat_54;
    end
    assign signal_const_60 = 6'b110111;
    assign signal_eq_37 = host_word_addr == signal_const_60;
    assign signal_and_21 = signal_and_147 & signal_eq_37;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_8 <= signal_const_116;
        else
            if (signal_and_21)
                signal_reg_8 <= signal_cat_54;
    end
    assign signal_const_61 = 6'b110110;
    assign signal_eq_38 = host_word_addr == signal_const_61;
    assign signal_and_22 = signal_and_147 & signal_eq_38;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_9 <= signal_const_116;
        else
            if (signal_and_22)
                signal_reg_9 <= signal_cat_54;
    end
    assign signal_const_62 = 6'b110101;
    assign signal_eq_39 = host_word_addr == signal_const_62;
    assign signal_and_23 = signal_and_147 & signal_eq_39;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_10 <= signal_const_116;
        else
            if (signal_and_23)
                signal_reg_10 <= signal_cat_54;
    end
    assign signal_const_63 = 6'b110100;
    assign signal_eq_40 = host_word_addr == signal_const_63;
    assign signal_and_24 = signal_and_147 & signal_eq_40;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_11 <= signal_const_116;
        else
            if (signal_and_24)
                signal_reg_11 <= signal_cat_54;
    end
    assign signal_const_64 = 6'b110011;
    assign signal_eq_41 = host_word_addr == signal_const_64;
    assign signal_and_25 = signal_and_147 & signal_eq_41;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_12 <= signal_const_116;
        else
            if (signal_and_25)
                signal_reg_12 <= signal_cat_54;
    end
    assign signal_const_65 = 6'b110010;
    assign signal_eq_42 = host_word_addr == signal_const_65;
    assign signal_and_26 = signal_and_147 & signal_eq_42;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_13 <= signal_const_116;
        else
            if (signal_and_26)
                signal_reg_13 <= signal_cat_54;
    end
    assign signal_const_66 = 6'b110001;
    assign signal_eq_43 = host_word_addr == signal_const_66;
    assign signal_and_27 = signal_and_147 & signal_eq_43;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_14 <= signal_const_116;
        else
            if (signal_and_27)
                signal_reg_14 <= signal_cat_54;
    end
    assign signal_const_67 = 6'b110000;
    assign signal_eq_44 = host_word_addr == signal_const_67;
    assign signal_and_28 = signal_and_147 & signal_eq_44;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_15 <= signal_const_116;
        else
            if (signal_and_28)
                signal_reg_15 <= signal_cat_54;
    end
    assign signal_const_68 = 6'b101111;
    assign signal_eq_45 = host_word_addr == signal_const_68;
    assign signal_and_29 = signal_and_147 & signal_eq_45;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_16 <= signal_const_116;
        else
            if (signal_and_29)
                signal_reg_16 <= signal_cat_54;
    end
    assign signal_const_69 = 6'b101110;
    assign signal_eq_46 = host_word_addr == signal_const_69;
    assign signal_and_30 = signal_and_147 & signal_eq_46;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_17 <= signal_const_116;
        else
            if (signal_and_30)
                signal_reg_17 <= signal_cat_54;
    end
    assign signal_const_70 = 6'b101101;
    assign signal_eq_47 = host_word_addr == signal_const_70;
    assign signal_and_31 = signal_and_147 & signal_eq_47;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_18 <= signal_const_116;
        else
            if (signal_and_31)
                signal_reg_18 <= signal_cat_54;
    end
    assign signal_const_71 = 6'b101100;
    assign signal_eq_48 = host_word_addr == signal_const_71;
    assign signal_and_32 = signal_and_147 & signal_eq_48;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_19 <= signal_const_116;
        else
            if (signal_and_32)
                signal_reg_19 <= signal_cat_54;
    end
    assign signal_const_72 = 6'b101011;
    assign signal_eq_49 = host_word_addr == signal_const_72;
    assign signal_and_33 = signal_and_147 & signal_eq_49;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_20 <= signal_const_116;
        else
            if (signal_and_33)
                signal_reg_20 <= signal_cat_54;
    end
    assign signal_const_73 = 6'b101010;
    assign signal_eq_50 = host_word_addr == signal_const_73;
    assign signal_and_34 = signal_and_147 & signal_eq_50;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_21 <= signal_const_116;
        else
            if (signal_and_34)
                signal_reg_21 <= signal_cat_54;
    end
    assign signal_const_74 = 6'b101001;
    assign signal_eq_51 = host_word_addr == signal_const_74;
    assign signal_and_35 = signal_and_147 & signal_eq_51;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_22 <= signal_const_116;
        else
            if (signal_and_35)
                signal_reg_22 <= signal_cat_54;
    end
    assign signal_const_75 = 6'b101000;
    assign signal_eq_52 = host_word_addr == signal_const_75;
    assign signal_and_36 = signal_and_147 & signal_eq_52;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_23 <= signal_const_116;
        else
            if (signal_and_36)
                signal_reg_23 <= signal_cat_54;
    end
    assign signal_const_76 = 6'b100111;
    assign signal_eq_53 = host_word_addr == signal_const_76;
    assign signal_and_37 = signal_and_147 & signal_eq_53;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_24 <= signal_const_116;
        else
            if (signal_and_37)
                signal_reg_24 <= signal_cat_54;
    end
    assign signal_const_77 = 6'b100110;
    assign signal_eq_54 = host_word_addr == signal_const_77;
    assign signal_and_38 = signal_and_147 & signal_eq_54;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_25 <= signal_const_116;
        else
            if (signal_and_38)
                signal_reg_25 <= signal_cat_54;
    end
    assign signal_const_78 = 6'b100101;
    assign signal_eq_55 = host_word_addr == signal_const_78;
    assign signal_and_39 = signal_and_147 & signal_eq_55;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_26 <= signal_const_116;
        else
            if (signal_and_39)
                signal_reg_26 <= signal_cat_54;
    end
    assign signal_const_79 = 6'b100100;
    assign signal_eq_56 = host_word_addr == signal_const_79;
    assign signal_and_40 = signal_and_147 & signal_eq_56;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_27 <= signal_const_116;
        else
            if (signal_and_40)
                signal_reg_27 <= signal_cat_54;
    end
    assign signal_const_80 = 6'b100011;
    assign signal_eq_57 = host_word_addr == signal_const_80;
    assign signal_and_41 = signal_and_147 & signal_eq_57;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_28 <= signal_const_116;
        else
            if (signal_and_41)
                signal_reg_28 <= signal_cat_54;
    end
    assign signal_const_81 = 6'b100010;
    assign signal_eq_58 = host_word_addr == signal_const_81;
    assign signal_and_42 = signal_and_147 & signal_eq_58;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_29 <= signal_const_116;
        else
            if (signal_and_42)
                signal_reg_29 <= signal_cat_54;
    end
    assign signal_const_82 = 6'b100001;
    assign signal_eq_59 = host_word_addr == signal_const_82;
    assign signal_and_43 = signal_and_147 & signal_eq_59;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_30 <= signal_const_116;
        else
            if (signal_and_43)
                signal_reg_30 <= signal_cat_54;
    end
    assign signal_const_83 = 6'b100000;
    assign signal_eq_60 = host_word_addr == signal_const_83;
    assign signal_and_44 = signal_and_147 & signal_eq_60;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_31 <= signal_const_116;
        else
            if (signal_and_44)
                signal_reg_31 <= signal_cat_54;
    end
    assign signal_const_84 = 6'b011111;
    assign signal_eq_61 = host_word_addr == signal_const_84;
    assign signal_and_45 = signal_and_147 & signal_eq_61;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_32 <= signal_const_116;
        else
            if (signal_and_45)
                signal_reg_32 <= signal_cat_54;
    end
    assign signal_const_85 = 6'b011110;
    assign signal_eq_62 = host_word_addr == signal_const_85;
    assign signal_and_46 = signal_and_147 & signal_eq_62;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_33 <= signal_const_116;
        else
            if (signal_and_46)
                signal_reg_33 <= signal_cat_54;
    end
    assign signal_const_86 = 6'b011101;
    assign signal_eq_63 = host_word_addr == signal_const_86;
    assign signal_and_47 = signal_and_147 & signal_eq_63;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_34 <= signal_const_116;
        else
            if (signal_and_47)
                signal_reg_34 <= signal_cat_54;
    end
    assign signal_const_87 = 6'b011100;
    assign signal_eq_64 = host_word_addr == signal_const_87;
    assign signal_and_48 = signal_and_147 & signal_eq_64;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_35 <= signal_const_116;
        else
            if (signal_and_48)
                signal_reg_35 <= signal_cat_54;
    end
    assign signal_const_88 = 6'b011011;
    assign signal_eq_65 = host_word_addr == signal_const_88;
    assign signal_and_49 = signal_and_147 & signal_eq_65;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_36 <= signal_const_116;
        else
            if (signal_and_49)
                signal_reg_36 <= signal_cat_54;
    end
    assign signal_const_89 = 6'b011010;
    assign signal_eq_66 = host_word_addr == signal_const_89;
    assign signal_and_50 = signal_and_147 & signal_eq_66;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_37 <= signal_const_116;
        else
            if (signal_and_50)
                signal_reg_37 <= signal_cat_54;
    end
    assign signal_const_90 = 6'b011001;
    assign signal_eq_67 = host_word_addr == signal_const_90;
    assign signal_and_51 = signal_and_147 & signal_eq_67;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_38 <= signal_const_116;
        else
            if (signal_and_51)
                signal_reg_38 <= signal_cat_54;
    end
    assign signal_const_91 = 6'b011000;
    assign signal_eq_68 = host_word_addr == signal_const_91;
    assign signal_and_52 = signal_and_147 & signal_eq_68;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_39 <= signal_const_116;
        else
            if (signal_and_52)
                signal_reg_39 <= signal_cat_54;
    end
    assign signal_const_92 = 6'b010111;
    assign signal_eq_69 = host_word_addr == signal_const_92;
    assign signal_and_53 = signal_and_147 & signal_eq_69;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_40 <= signal_const_116;
        else
            if (signal_and_53)
                signal_reg_40 <= signal_cat_54;
    end
    assign signal_const_93 = 6'b010110;
    assign signal_eq_70 = host_word_addr == signal_const_93;
    assign signal_and_54 = signal_and_147 & signal_eq_70;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_41 <= signal_const_116;
        else
            if (signal_and_54)
                signal_reg_41 <= signal_cat_54;
    end
    assign signal_const_94 = 6'b010101;
    assign signal_eq_71 = host_word_addr == signal_const_94;
    assign signal_and_55 = signal_and_147 & signal_eq_71;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_42 <= signal_const_116;
        else
            if (signal_and_55)
                signal_reg_42 <= signal_cat_54;
    end
    assign signal_const_95 = 6'b010100;
    assign signal_eq_72 = host_word_addr == signal_const_95;
    assign signal_and_56 = signal_and_147 & signal_eq_72;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_43 <= signal_const_116;
        else
            if (signal_and_56)
                signal_reg_43 <= signal_cat_54;
    end
    assign signal_const_96 = 6'b010011;
    assign signal_eq_73 = host_word_addr == signal_const_96;
    assign signal_and_57 = signal_and_147 & signal_eq_73;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_44 <= signal_const_116;
        else
            if (signal_and_57)
                signal_reg_44 <= signal_cat_54;
    end
    assign signal_const_97 = 6'b010010;
    assign signal_eq_74 = host_word_addr == signal_const_97;
    assign signal_and_58 = signal_and_147 & signal_eq_74;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_45 <= signal_const_116;
        else
            if (signal_and_58)
                signal_reg_45 <= signal_cat_54;
    end
    assign signal_const_98 = 6'b010001;
    assign signal_eq_75 = host_word_addr == signal_const_98;
    assign signal_and_59 = signal_and_147 & signal_eq_75;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_46 <= signal_const_116;
        else
            if (signal_and_59)
                signal_reg_46 <= signal_cat_54;
    end
    assign signal_const_99 = 6'b010000;
    assign signal_eq_76 = host_word_addr == signal_const_99;
    assign signal_and_60 = signal_and_147 & signal_eq_76;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_47 <= signal_const_116;
        else
            if (signal_and_60)
                signal_reg_47 <= signal_cat_54;
    end
    assign signal_const_100 = 6'b001111;
    assign signal_eq_77 = host_word_addr == signal_const_100;
    assign signal_and_61 = signal_and_147 & signal_eq_77;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_48 <= signal_const_116;
        else
            if (signal_and_61)
                signal_reg_48 <= signal_cat_54;
    end
    assign signal_const_101 = 6'b001110;
    assign signal_eq_78 = host_word_addr == signal_const_101;
    assign signal_and_62 = signal_and_147 & signal_eq_78;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_49 <= signal_const_116;
        else
            if (signal_and_62)
                signal_reg_49 <= signal_cat_54;
    end
    assign signal_const_102 = 6'b001101;
    assign signal_eq_79 = host_word_addr == signal_const_102;
    assign signal_and_63 = signal_and_147 & signal_eq_79;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_50 <= signal_const_116;
        else
            if (signal_and_63)
                signal_reg_50 <= signal_cat_54;
    end
    assign signal_const_103 = 6'b001100;
    assign signal_eq_80 = host_word_addr == signal_const_103;
    assign signal_and_64 = signal_and_147 & signal_eq_80;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_51 <= signal_const_116;
        else
            if (signal_and_64)
                signal_reg_51 <= signal_cat_54;
    end
    assign signal_const_104 = 6'b001011;
    assign signal_eq_81 = host_word_addr == signal_const_104;
    assign signal_and_65 = signal_and_147 & signal_eq_81;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_52 <= signal_const_116;
        else
            if (signal_and_65)
                signal_reg_52 <= signal_cat_54;
    end
    assign signal_const_105 = 6'b001010;
    assign signal_eq_82 = host_word_addr == signal_const_105;
    assign signal_and_66 = signal_and_147 & signal_eq_82;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_53 <= signal_const_116;
        else
            if (signal_and_66)
                signal_reg_53 <= signal_cat_54;
    end
    assign signal_const_106 = 6'b001001;
    assign signal_eq_83 = host_word_addr == signal_const_106;
    assign signal_and_67 = signal_and_147 & signal_eq_83;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_54 <= signal_const_116;
        else
            if (signal_and_67)
                signal_reg_54 <= signal_cat_54;
    end
    assign signal_const_107 = 6'b001000;
    assign signal_eq_84 = host_word_addr == signal_const_107;
    assign signal_and_68 = signal_and_147 & signal_eq_84;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_55 <= signal_const_116;
        else
            if (signal_and_68)
                signal_reg_55 <= signal_cat_54;
    end
    assign signal_const_108 = 6'b000111;
    assign signal_eq_85 = host_word_addr == signal_const_108;
    assign signal_and_69 = signal_and_147 & signal_eq_85;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_56 <= signal_const_116;
        else
            if (signal_and_69)
                signal_reg_56 <= signal_cat_54;
    end
    assign signal_const_109 = 6'b000110;
    assign signal_eq_86 = host_word_addr == signal_const_109;
    assign signal_and_70 = signal_and_147 & signal_eq_86;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_57 <= signal_const_116;
        else
            if (signal_and_70)
                signal_reg_57 <= signal_cat_54;
    end
    assign signal_const_110 = 6'b000101;
    assign signal_eq_87 = host_word_addr == signal_const_110;
    assign signal_and_71 = signal_and_147 & signal_eq_87;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_58 <= signal_const_116;
        else
            if (signal_and_71)
                signal_reg_58 <= signal_cat_54;
    end
    assign signal_const_111 = 6'b000100;
    assign signal_eq_88 = host_word_addr == signal_const_111;
    assign signal_and_72 = signal_and_147 & signal_eq_88;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_59 <= signal_const_116;
        else
            if (signal_and_72)
                signal_reg_59 <= signal_cat_54;
    end
    assign signal_const_112 = 6'b000011;
    assign signal_eq_89 = host_word_addr == signal_const_112;
    assign signal_and_73 = signal_and_147 & signal_eq_89;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_60 <= signal_const_116;
        else
            if (signal_and_73)
                signal_reg_60 <= signal_cat_54;
    end
    assign signal_const_113 = 6'b000010;
    assign signal_eq_90 = host_word_addr == signal_const_113;
    assign signal_and_74 = signal_and_147 & signal_eq_90;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_61 <= signal_const_116;
        else
            if (signal_and_74)
                signal_reg_61 <= signal_cat_54;
    end
    assign signal_const_114 = 6'b000001;
    assign signal_eq_91 = host_word_addr == signal_const_114;
    assign signal_and_75 = signal_and_147 & signal_eq_91;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_62 <= signal_const_116;
        else
            if (signal_and_75)
                signal_reg_62 <= signal_cat_54;
    end
    assign signal_eq_92 = host_word_addr == signal_const_43;
    assign signal_and_76 = signal_and_147 & signal_eq_92;
    assign signal_const_116 = 16'b1110000000000000;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_63 <= signal_const_116;
        else
            if (signal_and_76)
                signal_reg_63 <= signal_cat_54;
    end
    assign signal_select_147 = signal_mux_116[5:0];
    assign signal_not_15 = ~ signal_mux_101;
    assign signal_and_77 = signal_mux_55 & signal_not_15;
    assign signal_select_148 = signal_mux_54[7:7];
    assign signal_select_149 = signal_mux_54[6:6];
    assign signal_select_150 = signal_mux_54[5:5];
    assign signal_select_151 = signal_mux_54[4:4];
    assign signal_select_152 = signal_mux_54[3:3];
    assign signal_select_153 = signal_mux_54[2:2];
    assign signal_select_154 = signal_mux_54[1:1];
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_64 <= signal_const;
        else
            signal_reg_64 <= signal_and_577;
    end
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_65 <= signal_const;
        else
            signal_reg_65 <= signal_reg_298;
    end
    assign signal_const_120 = 1'b1;
    assign signal_eq_93 = signal_select_202 == signal_const_120;
    assign signal_mux_54 = signal_eq_93 ? signal_reg_64 : signal_reg_65;
    assign signal_select_155 = signal_mux_54[0:0];
    always @* begin
        case (signal_select_209)
        0:
            signal_mux_55 <= signal_select_155;
        1:
            signal_mux_55 <= signal_select_154;
        2:
            signal_mux_55 <= signal_select_153;
        3:
            signal_mux_55 <= signal_select_152;
        4:
            signal_mux_55 <= signal_select_151;
        5:
            signal_mux_55 <= signal_select_150;
        6:
            signal_mux_55 <= signal_select_149;
        default:
            signal_mux_55 <= signal_select_148;
        endcase
    end
    assign signal_not_16 = ~ signal_mux_55;
    assign signal_and_78 = signal_not_16 & signal_mux_101;
    assign signal_not_17 = ~ signal_mux_101;
    assign signal_select_156 = signal_mux_116[1:0];
    always @* begin
        case (signal_select_156)
        0:
            signal_mux_56 <= signal_not_17;
        1:
            signal_mux_56 <= signal_mux_101;
        2:
            signal_mux_56 <= signal_and_78;
        default:
            signal_mux_56 <= signal_and_77;
        endcase
    end
    assign signal_not_18 = ~ signal_mux_56;
    assign signal_eq_94 = signal_select_210 == signal_const_19;
    assign signal_and_79 = signal_eq_94 & signal_not_18;
    assign signal_or_12 = signal_and_138 | signal_and_79;
    assign signal_mux_57 = signal_or_12 ? signal_reg_72 : signal_add;
    assign signal_eq_95 = signal_select_209 == signal_const_24;
    assign signal_and_80 = signal_eq_146 & signal_eq_95;
    assign signal_and_81 = signal_and_80 & signal_mux_59;
    assign signal_select_157 = signal_mux_58[7:7];
    assign signal_select_158 = signal_mux_58[6:6];
    assign signal_select_159 = signal_mux_58[5:5];
    assign signal_select_160 = signal_mux_58[4:4];
    assign signal_select_161 = signal_mux_58[3:3];
    assign signal_select_162 = signal_mux_58[2:2];
    assign signal_select_163 = signal_mux_58[1:1];
    assign signal_select_164 = signal_mux_116[9:9];
    assign signal_eq_96 = signal_select_164 == signal_const_120;
    assign signal_mux_58 = signal_eq_96 ? signal_and_577 : signal_reg_298;
    assign signal_select_165 = signal_mux_58[0:0];
    assign signal_select_166 = signal_mux_116[8:6];
    always @* begin
        case (signal_select_166)
        0:
            signal_mux_59 <= signal_select_165;
        1:
            signal_mux_59 <= signal_select_163;
        2:
            signal_mux_59 <= signal_select_162;
        3:
            signal_mux_59 <= signal_select_161;
        4:
            signal_mux_59 <= signal_select_160;
        5:
            signal_mux_59 <= signal_select_159;
        6:
            signal_mux_59 <= signal_select_158;
        default:
            signal_mux_59 <= signal_select_157;
        endcase
    end
    assign signal_not_19 = ~ signal_mux_59;
    assign signal_eq_97 = signal_select_209 == signal_const_23;
    assign signal_and_82 = signal_eq_146 & signal_eq_97;
    assign signal_and_83 = signal_and_82 & signal_not_19;
    assign signal_eq_98 = signal_sub == signal_const;
    assign signal_not_20 = ~ signal_eq_98;
    assign signal_and_84 = signal_and_107 & signal_not_27;
    assign signal_and_85 = signal_and_84 & signal_not_20;
    assign signal_eq_99 = signal_reg_68 == signal_const;
    assign signal_eq_100 = signal_select_209 == signal_const_21;
    assign signal_and_86 = signal_eq_146 & signal_eq_100;
    assign signal_and_87 = signal_and_86 & signal_eq_99;
    assign signal_eq_101 = signal_reg_69 == signal_const;
    assign signal_eq_102 = signal_select_209 == signal_const_20;
    assign signal_and_88 = signal_eq_146 & signal_eq_102;
    assign signal_and_89 = signal_and_88 & signal_eq_101;
    assign signal_xor_1 = signal_reg_66 ^ signal_select_187;
    assign signal_not_21 = ~ signal_select_187;
    assign signal_and_90 = signal_reg_66 & signal_not_21;
    assign signal_or_13 = signal_reg_66 | signal_select_187;
    always @* begin
        case (signal_select_175)
        0:
            signal_mux_60 <= signal_select_187;
        1:
            signal_mux_60 <= signal_or_13;
        2:
            signal_mux_60 <= signal_and_90;
        default:
            signal_mux_60 <= signal_xor_1;
        endcase
    end
    assign signal_select_167 = signal_reg_66[0:0];
    assign signal_eq_103 = signal_select_209 == signal_const_16;
    assign signal_mux_61 = signal_eq_103 ? signal_not_22 : signal_select_167;
    assign signal_select_168 = signal_reg_66[1:1];
    assign signal_eq_104 = signal_select_209 == signal_const_19;
    assign signal_mux_62 = signal_eq_104 ? signal_not_22 : signal_select_168;
    assign signal_select_169 = signal_reg_66[2:2];
    assign signal_eq_105 = signal_select_209 == signal_const_20;
    assign signal_mux_63 = signal_eq_105 ? signal_not_22 : signal_select_169;
    assign signal_select_170 = signal_reg_66[3:3];
    assign signal_eq_106 = signal_select_209 == signal_const_21;
    assign signal_mux_64 = signal_eq_106 ? signal_not_22 : signal_select_170;
    assign signal_select_171 = signal_reg_66[4:4];
    assign signal_eq_107 = signal_select_209 == signal_const_22;
    assign signal_mux_65 = signal_eq_107 ? signal_not_22 : signal_select_171;
    assign signal_select_172 = signal_reg_66[5:5];
    assign signal_eq_108 = signal_select_209 == signal_const_23;
    assign signal_mux_66 = signal_eq_108 ? signal_not_22 : signal_select_172;
    assign signal_select_173 = signal_reg_66[6:6];
    assign signal_eq_109 = signal_select_209 == signal_const_24;
    assign signal_mux_67 = signal_eq_109 ? signal_not_22 : signal_select_173;
    assign signal_not_22 = ~ signal_mux_83;
    assign signal_select_174 = signal_reg_66[7:7];
    assign signal_eq_110 = signal_select_209 == signal_const_25;
    assign signal_mux_68 = signal_eq_110 ? signal_not_22 : signal_select_174;
    assign signal_cat_9 = { signal_mux_68,
                            signal_mux_67,
                            signal_mux_66,
                            signal_mux_65,
                            signal_mux_64,
                            signal_mux_63,
                            signal_mux_62,
                            signal_mux_61 };
    assign signal_and_91 = signal_and_99 & signal_select_186;
    assign signal_and_92 = signal_and_150 & signal_and_91;
    assign signal_mux_69 = signal_and_92 ? signal_cat_9 : signal_reg_66;
    assign signal_eq_111 = signal_select_209 == signal_const_24;
    assign signal_and_93 = signal_eq_139 & signal_eq_111;
    assign signal_and_94 = signal_and_150 & signal_and_93;
    assign signal_mux_70 = signal_and_94 ? signal_mux_99 : signal_mux_69;
    assign signal_eq_112 = signal_select_209 == signal_const_22;
    assign signal_and_95 = signal_eq_141 & signal_eq_112;
    assign signal_and_96 = signal_and_150 & signal_and_95;
    assign signal_mux_71 = signal_and_96 ? signal_mux_60 : signal_mux_70;
    assign signal_eq_113 = host_state_sel == signal_const_22;
    assign signal_and_97 = signal_and_152 & signal_eq_113;
    assign signal_mux_72 = signal_and_97 ? host_data_low : signal_mux_71;
    assign signal_wire_34 = signal_mux_72;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_66 <= signal_const;
        else
            signal_reg_66 <= signal_wire_34;
    end
    assign signal_xor_2 = signal_reg_67 ^ signal_select_187;
    assign signal_not_23 = ~ signal_select_187;
    assign signal_and_98 = signal_reg_67 & signal_not_23;
    assign signal_or_14 = signal_reg_67 | signal_select_187;
    assign signal_select_175 = signal_mux_116[9:8];
    always @* begin
        case (signal_select_175)
        0:
            signal_mux_73 <= signal_select_187;
        1:
            signal_mux_73 <= signal_or_14;
        2:
            signal_mux_73 <= signal_and_98;
        default:
            signal_mux_73 <= signal_xor_2;
        endcase
    end
    assign signal_select_176 = signal_reg_67[0:0];
    assign signal_eq_114 = signal_select_209 == signal_const_16;
    assign signal_mux_74 = signal_eq_114 ? signal_mux_83 : signal_select_176;
    assign signal_select_177 = signal_reg_67[1:1];
    assign signal_eq_115 = signal_select_209 == signal_const_19;
    assign signal_mux_75 = signal_eq_115 ? signal_mux_83 : signal_select_177;
    assign signal_select_178 = signal_reg_67[2:2];
    assign signal_eq_116 = signal_select_209 == signal_const_20;
    assign signal_mux_76 = signal_eq_116 ? signal_mux_83 : signal_select_178;
    assign signal_select_179 = signal_reg_67[3:3];
    assign signal_eq_117 = signal_select_209 == signal_const_21;
    assign signal_mux_77 = signal_eq_117 ? signal_mux_83 : signal_select_179;
    assign signal_select_180 = signal_reg_67[4:4];
    assign signal_eq_118 = signal_select_209 == signal_const_22;
    assign signal_mux_78 = signal_eq_118 ? signal_mux_83 : signal_select_180;
    assign signal_select_181 = signal_reg_67[5:5];
    assign signal_eq_119 = signal_select_209 == signal_const_23;
    assign signal_mux_79 = signal_eq_119 ? signal_mux_83 : signal_select_181;
    assign signal_select_182 = signal_reg_67[6:6];
    assign signal_eq_120 = signal_select_209 == signal_const_24;
    assign signal_mux_80 = signal_eq_120 ? signal_mux_83 : signal_select_182;
    assign signal_select_183 = signal_reg_67[7:7];
    assign signal_eq_121 = signal_select_209 == signal_const_25;
    assign signal_mux_81 = signal_eq_121 ? signal_mux_83 : signal_select_183;
    assign signal_cat_10 = { signal_mux_81,
                             signal_mux_80,
                             signal_mux_79,
                             signal_mux_78,
                             signal_mux_77,
                             signal_mux_76,
                             signal_mux_75,
                             signal_mux_74 };
    assign signal_select_184 = signal_mux_82[7:7];
    assign signal_mux_82 = signal_eq_136 ? signal_reg_69 : signal_reg_70;
    assign signal_select_185 = signal_mux_82[0:0];
    assign signal_mux_83 = signal_eq_134 ? signal_select_184 : signal_select_185;
    assign signal_not_24 = ~ signal_mux_83;
    assign signal_select_186 = signal_mux_116[3:3];
    assign signal_not_25 = ~ signal_select_186;
    assign signal_or_15 = signal_not_25 | signal_not_24;
    assign signal_not_26 = ~ signal_select_202;
    assign signal_and_99 = signal_eq_135 & signal_not_26;
    assign signal_and_100 = signal_and_99 & signal_or_15;
    assign signal_and_101 = signal_and_150 & signal_and_100;
    assign signal_mux_84 = signal_and_101 ? signal_cat_10 : signal_reg_67;
    assign signal_eq_122 = signal_select_209 == signal_const_23;
    assign signal_and_102 = signal_eq_139 & signal_eq_122;
    assign signal_and_103 = signal_and_150 & signal_and_102;
    assign signal_mux_85 = signal_and_103 ? signal_mux_99 : signal_mux_84;
    assign signal_eq_123 = signal_select_209 == signal_const_21;
    assign signal_and_104 = signal_eq_141 & signal_eq_123;
    assign signal_and_105 = signal_and_150 & signal_and_104;
    assign signal_mux_86 = signal_and_105 ? signal_mux_73 : signal_mux_85;
    assign signal_eq_124 = host_state_sel == signal_const_21;
    assign signal_and_106 = signal_and_152 & signal_eq_124;
    assign signal_mux_87 = signal_and_106 ? host_data_low : signal_mux_86;
    assign signal_wire_35 = signal_mux_87;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_67 <= signal_const;
        else
            signal_reg_67 <= signal_wire_35;
    end
    assign signal_const_157 = 8'b00000001;
    assign signal_sub = signal_reg_68 - signal_const_157;
    assign signal_eq_125 = signal_reg_68 == signal_const;
    assign signal_not_27 = ~ signal_eq_125;
    assign signal_eq_126 = signal_select_209 == signal_const_22;
    assign signal_and_107 = signal_eq_146 & signal_eq_126;
    assign signal_and_108 = signal_and_150 & signal_and_107;
    assign signal_and_109 = signal_and_108 & signal_not_27;
    assign signal_mux_88 = signal_and_109 ? signal_sub : signal_reg_68;
    assign signal_eq_127 = signal_select_209 == signal_const_20;
    assign signal_and_110 = signal_eq_139 & signal_eq_127;
    assign signal_and_111 = signal_and_150 & signal_and_110;
    assign signal_mux_89 = signal_and_111 ? signal_mux_99 : signal_mux_88;
    assign signal_eq_128 = signal_select_209 == signal_const_20;
    assign signal_and_112 = signal_eq_141 & signal_eq_128;
    assign signal_and_113 = signal_and_150 & signal_and_112;
    assign signal_mux_90 = signal_and_113 ? signal_select_187 : signal_mux_89;
    assign signal_eq_129 = host_state_sel == signal_const_20;
    assign signal_and_114 = signal_and_152 & signal_eq_129;
    assign signal_mux_91 = signal_and_114 ? host_data_low : signal_mux_90;
    assign signal_wire_36 = signal_mux_91;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_68 <= signal_const;
        else
            signal_reg_68 <= signal_wire_36;
    end
    assign signal_select_187 = signal_mux_116[7:0];
    assign signal_select_188 = signal_reg_69[6:0];
    assign signal_cat_11 = { signal_select_188,
                             signal_mux_101 };
    assign signal_select_189 = signal_reg_69[7:1];
    assign signal_cat_12 = { signal_mux_101,
                             signal_select_189 };
    assign signal_mux_92 = signal_eq_134 ? signal_cat_11 : signal_cat_12;
    assign signal_select_190 = signal_reg_69[6:0];
    assign signal_cat_13 = { signal_select_190,
                             gnd };
    assign signal_select_191 = signal_reg_69[7:1];
    assign signal_cat_14 = { gnd,
                             signal_select_191 };
    assign signal_mux_93 = signal_eq_134 ? signal_cat_13 : signal_cat_14;
    assign signal_and_115 = signal_eq_135 & signal_eq_136;
    assign signal_and_116 = signal_and_150 & signal_and_115;
    assign signal_mux_94 = signal_and_116 ? signal_mux_93 : signal_reg_69;
    assign signal_and_117 = signal_eq_137 & signal_eq_136;
    assign signal_and_118 = signal_and_150 & signal_and_117;
    assign signal_mux_95 = signal_and_118 ? signal_mux_92 : signal_mux_94;
    assign signal_eq_130 = signal_select_209 == signal_const_19;
    assign signal_and_119 = signal_eq_139 & signal_eq_130;
    assign signal_and_120 = signal_and_150 & signal_and_119;
    assign signal_mux_96 = signal_and_120 ? signal_mux_99 : signal_mux_95;
    assign signal_eq_131 = signal_select_209 == signal_const_19;
    assign signal_and_121 = signal_eq_141 & signal_eq_131;
    assign signal_and_122 = signal_and_150 & signal_and_121;
    assign signal_mux_97 = signal_and_122 ? signal_select_187 : signal_mux_96;
    assign signal_eq_132 = host_state_sel == signal_const_19;
    assign signal_and_123 = signal_and_152 & signal_eq_132;
    assign signal_mux_98 = signal_and_123 ? host_data_low : signal_mux_97;
    assign signal_wire_37 = signal_mux_98;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_69 <= signal_const;
        else
            signal_reg_69 <= signal_wire_37;
    end
    assign signal_select_192 = signal_mux_116[2:0];
    always @* begin
        case (signal_select_192)
        0:
            signal_mux_99 <= signal_reg_70;
        1:
            signal_mux_99 <= signal_reg_69;
        2:
            signal_mux_99 <= signal_reg_68;
        3:
            signal_mux_99 <= signal_and_577;
        4:
            signal_mux_99 <= signal_reg_298;
        5:
            signal_mux_99 <= signal_reg_67;
        6:
            signal_mux_99 <= signal_reg_66;
        default:
            signal_mux_99 <= signal_reg_74;
        endcase
    end
    assign signal_select_193 = signal_reg_70[6:0];
    assign signal_cat_15 = { signal_select_193,
                             signal_mux_101 };
    assign signal_select_194 = signal_reg_70[7:1];
    assign signal_select_195 = signal_mux_100[7:7];
    assign signal_select_196 = signal_mux_100[6:6];
    assign signal_select_197 = signal_mux_100[5:5];
    assign signal_select_198 = signal_mux_100[4:4];
    assign signal_select_199 = signal_mux_100[3:3];
    assign signal_select_200 = signal_mux_100[2:2];
    assign signal_select_201 = signal_mux_100[1:1];
    assign signal_select_202 = signal_mux_116[2:2];
    assign signal_eq_133 = signal_select_202 == signal_const_120;
    assign signal_mux_100 = signal_eq_133 ? signal_and_577 : signal_reg_298;
    assign signal_select_203 = signal_mux_100[0:0];
    always @* begin
        case (signal_select_209)
        0:
            signal_mux_101 <= signal_select_203;
        1:
            signal_mux_101 <= signal_select_201;
        2:
            signal_mux_101 <= signal_select_200;
        3:
            signal_mux_101 <= signal_select_199;
        4:
            signal_mux_101 <= signal_select_198;
        5:
            signal_mux_101 <= signal_select_197;
        6:
            signal_mux_101 <= signal_select_196;
        default:
            signal_mux_101 <= signal_select_195;
        endcase
    end
    assign signal_cat_16 = { signal_mux_101,
                             signal_select_194 };
    assign signal_mux_102 = signal_eq_134 ? signal_cat_15 : signal_cat_16;
    assign signal_select_204 = signal_reg_70[6:0];
    assign signal_cat_17 = { signal_select_204,
                             gnd };
    assign signal_select_205 = signal_reg_70[7:1];
    assign signal_cat_18 = { gnd,
                             signal_select_205 };
    assign signal_select_206 = signal_mux_116[1:1];
    assign signal_eq_134 = signal_select_206 == signal_const_120;
    assign signal_mux_103 = signal_eq_134 ? signal_cat_17 : signal_cat_18;
    assign signal_not_28 = ~ signal_eq_136;
    assign signal_eq_135 = signal_select_210 == signal_const_21;
    assign signal_and_124 = signal_eq_135 & signal_not_28;
    assign signal_and_125 = signal_and_150 & signal_and_124;
    assign signal_mux_104 = signal_and_125 ? signal_mux_103 : signal_reg_70;
    assign signal_select_207 = signal_mux_116[0:0];
    assign signal_eq_136 = signal_select_207 == signal_const_120;
    assign signal_not_29 = ~ signal_eq_136;
    assign signal_eq_137 = signal_select_210 == signal_const_20;
    assign signal_and_126 = signal_eq_137 & signal_not_29;
    assign signal_and_127 = signal_and_150 & signal_and_126;
    assign signal_mux_105 = signal_and_127 ? signal_mux_102 : signal_mux_104;
    assign signal_eq_138 = signal_select_209 == signal_const_16;
    assign signal_eq_139 = signal_select_210 == signal_const_23;
    assign signal_and_128 = signal_eq_139 & signal_eq_138;
    assign signal_and_129 = signal_and_150 & signal_and_128;
    assign signal_mux_106 = signal_and_129 ? signal_mux_99 : signal_mux_105;
    assign signal_eq_140 = signal_select_209 == signal_const_16;
    assign signal_eq_141 = signal_select_210 == signal_const_16;
    assign signal_and_130 = signal_eq_141 & signal_eq_140;
    assign signal_and_131 = signal_and_150 & signal_and_130;
    assign signal_mux_107 = signal_and_131 ? signal_select_187 : signal_mux_106;
    assign signal_eq_142 = host_state_sel == signal_const_16;
    assign signal_and_132 = signal_and_152 & signal_eq_142;
    assign signal_mux_108 = signal_and_132 ? host_data_low : signal_mux_107;
    assign signal_wire_38 = signal_mux_108;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_70 <= signal_const;
        else
            signal_reg_70 <= signal_wire_38;
    end
    assign signal_eq_143 = signal_reg_70 == signal_const;
    assign signal_eq_144 = signal_select_209 == signal_const_19;
    assign signal_and_133 = signal_eq_146 & signal_eq_144;
    assign signal_and_134 = signal_and_133 & signal_eq_143;
    assign signal_eq_145 = signal_select_209 == signal_const_16;
    assign signal_eq_146 = signal_select_210 == signal_const_22;
    assign signal_and_135 = signal_eq_146 & signal_eq_145;
    assign signal_or_16 = signal_and_135 | signal_and_134;
    assign signal_or_17 = signal_or_16 | signal_and_89;
    assign signal_or_18 = signal_or_17 | signal_and_87;
    assign signal_or_19 = signal_or_18 | signal_and_85;
    assign signal_or_20 = signal_or_19 | signal_and_83;
    assign signal_or_21 = signal_or_20 | signal_and_81;
    assign signal_mux_109 = signal_or_21 ? signal_select_147 : signal_mux_57;
    assign signal_add = signal_reg_72 + signal_const_114;
    assign signal_const_181 = 13'b0000000000001;
    assign signal_eq_147 = signal_reg_71 == signal_const_181;
    assign signal_const_182 = 13'b0000000000000;
    assign signal_and_136 = host_do_restart & signal_eq_156;
    assign signal_or_22 = signal_not_140 | signal_and_136;
    assign signal_sub_1 = signal_reg_71 - signal_const_181;
    assign signal_select_208 = signal_mux_116[12:0];
    assign signal_eq_148 = signal_select_208 == signal_const_182;
    assign signal_not_30 = ~ signal_eq_148;
    assign signal_eq_149 = signal_select_210 == signal_const_24;
    assign signal_and_137 = signal_and_150 & signal_eq_149;
    assign signal_and_138 = signal_and_137 & signal_not_30;
    assign signal_mux_110 = signal_and_138 ? signal_select_208 : signal_reg_71;
    assign signal_mux_111 = signal_and_140 ? signal_sub_1 : signal_mux_110;
    assign signal_wire_39 = signal_mux_111;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_71 <= signal_const_182;
        else
            signal_reg_71 <= signal_wire_39;
    end
    assign signal_eq_150 = signal_reg_71 == signal_const_182;
    assign signal_not_31 = ~ signal_eq_150;
    assign signal_not_32 = ~ signal_or_23;
    assign signal_and_139 = signal_not_32 & signal_eq_154;
    assign signal_and_140 = signal_and_139 & signal_not_31;
    assign signal_and_141 = signal_and_140 & signal_eq_147;
    assign signal_mux_112 = signal_and_141 ? signal_add : signal_reg_72;
    assign signal_select_209 = signal_mux_116[12:10];
    assign signal_eq_151 = signal_select_209 == signal_const_16;
    assign signal_select_210 = signal_mux_116[15:13];
    assign signal_eq_152 = signal_select_210 == signal_const_25;
    assign signal_and_142 = signal_eq_152 & signal_eq_151;
    assign signal_not_33 = ~ signal_and_142;
    assign signal_and_143 = signal_and_150 & signal_not_33;
    assign signal_mux_113 = signal_and_143 ? signal_mux_109 : signal_mux_112;
    assign signal_mux_114 = signal_and_146 ? signal_add : signal_mux_113;
    assign signal_wire_40 = signal_mux_114;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_72 <= signal_const_43;
        else
            signal_reg_72 <= signal_wire_40;
    end
    assign signal_mux_115 = host_hold_3 ? host_word_addr : signal_reg_72;
    always @* begin
        case (signal_mux_115)
        0:
            signal_mux_116 <= signal_reg_63;
        1:
            signal_mux_116 <= signal_reg_62;
        2:
            signal_mux_116 <= signal_reg_61;
        3:
            signal_mux_116 <= signal_reg_60;
        4:
            signal_mux_116 <= signal_reg_59;
        5:
            signal_mux_116 <= signal_reg_58;
        6:
            signal_mux_116 <= signal_reg_57;
        7:
            signal_mux_116 <= signal_reg_56;
        8:
            signal_mux_116 <= signal_reg_55;
        9:
            signal_mux_116 <= signal_reg_54;
        10:
            signal_mux_116 <= signal_reg_53;
        11:
            signal_mux_116 <= signal_reg_52;
        12:
            signal_mux_116 <= signal_reg_51;
        13:
            signal_mux_116 <= signal_reg_50;
        14:
            signal_mux_116 <= signal_reg_49;
        15:
            signal_mux_116 <= signal_reg_48;
        16:
            signal_mux_116 <= signal_reg_47;
        17:
            signal_mux_116 <= signal_reg_46;
        18:
            signal_mux_116 <= signal_reg_45;
        19:
            signal_mux_116 <= signal_reg_44;
        20:
            signal_mux_116 <= signal_reg_43;
        21:
            signal_mux_116 <= signal_reg_42;
        22:
            signal_mux_116 <= signal_reg_41;
        23:
            signal_mux_116 <= signal_reg_40;
        24:
            signal_mux_116 <= signal_reg_39;
        25:
            signal_mux_116 <= signal_reg_38;
        26:
            signal_mux_116 <= signal_reg_37;
        27:
            signal_mux_116 <= signal_reg_36;
        28:
            signal_mux_116 <= signal_reg_35;
        29:
            signal_mux_116 <= signal_reg_34;
        30:
            signal_mux_116 <= signal_reg_33;
        31:
            signal_mux_116 <= signal_reg_32;
        32:
            signal_mux_116 <= signal_reg_31;
        33:
            signal_mux_116 <= signal_reg_30;
        34:
            signal_mux_116 <= signal_reg_29;
        35:
            signal_mux_116 <= signal_reg_28;
        36:
            signal_mux_116 <= signal_reg_27;
        37:
            signal_mux_116 <= signal_reg_26;
        38:
            signal_mux_116 <= signal_reg_25;
        39:
            signal_mux_116 <= signal_reg_24;
        40:
            signal_mux_116 <= signal_reg_23;
        41:
            signal_mux_116 <= signal_reg_22;
        42:
            signal_mux_116 <= signal_reg_21;
        43:
            signal_mux_116 <= signal_reg_20;
        44:
            signal_mux_116 <= signal_reg_19;
        45:
            signal_mux_116 <= signal_reg_18;
        46:
            signal_mux_116 <= signal_reg_17;
        47:
            signal_mux_116 <= signal_reg_16;
        48:
            signal_mux_116 <= signal_reg_15;
        49:
            signal_mux_116 <= signal_reg_14;
        50:
            signal_mux_116 <= signal_reg_13;
        51:
            signal_mux_116 <= signal_reg_12;
        52:
            signal_mux_116 <= signal_reg_11;
        53:
            signal_mux_116 <= signal_reg_10;
        54:
            signal_mux_116 <= signal_reg_9;
        55:
            signal_mux_116 <= signal_reg_8;
        56:
            signal_mux_116 <= signal_reg_7;
        57:
            signal_mux_116 <= signal_reg_6;
        58:
            signal_mux_116 <= signal_reg_5;
        59:
            signal_mux_116 <= signal_reg_4;
        60:
            signal_mux_116 <= signal_reg_3;
        61:
            signal_mux_116 <= signal_reg_2;
        62:
            signal_mux_116 <= signal_reg_1;
        default:
            signal_mux_116 <= signal_reg;
        endcase
    end
    assign signal_select_211 = signal_mux_116[15:13];
    always @* begin
        case (signal_select_211)
        0:
            signal_mux_117 <= signal_or_11;
        1:
            signal_mux_117 <= signal_not_13;
        2:
            signal_mux_117 <= signal_not_12;
        3:
            signal_mux_117 <= signal_or_7;
        4:
            signal_mux_117 <= signal_or_6;
        5:
            signal_mux_117 <= signal_or_4;
        6:
            signal_mux_117 <= gnd;
        default:
            signal_mux_117 <= signal_or_2;
        endcase
    end
    assign signal_and_144 = signal_and_149 & signal_mux_117;
    assign signal_mux_118 = signal_and_144 ? signal_const_31 : signal_mux_53;
    assign signal_eq_153 = signal_reg_73 == signal_const_32;
    assign signal_and_145 = host_do_resume & signal_eq_156;
    assign signal_and_146 = signal_and_145 & signal_eq_153;
    assign signal_mux_119 = signal_and_146 ? signal_const_4 : signal_mux_118;
    assign signal_wire_41 = signal_mux_119;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_73 <= signal_const_4;
        else
            signal_reg_73 <= signal_wire_41;
    end
    assign signal_eq_154 = signal_reg_73 == signal_const_4;
    assign signal_and_147 = host_do_write_instr & signal_eq_156;
    assign signal_or_23 = signal_and_147 | host_hold_3;
    assign signal_not_34 = ~ signal_or_23;
    assign signal_and_148 = signal_not_34 & signal_eq_154;
    assign signal_and_149 = signal_and_148 & signal_not_5;
    assign signal_and_150 = signal_and_149 & signal_not_4;
    assign signal_and_151 = signal_and_150 & signal_and_8;
    assign signal_mux_120 = signal_and_151 ? signal_mux_42 : signal_mux_52;
    assign signal_eq_155 = host_state_sel == signal_const_23;
    assign signal_const_191 = 2'b11;
    assign signal_eq_156 = host_action_core == signal_const_191;
    assign signal_and_152 = host_do_write_state & signal_eq_156;
    assign signal_and_153 = signal_and_152 & signal_eq_155;
    assign signal_mux_121 = signal_and_153 ? host_data_low : signal_mux_120;
    assign signal_wire_42 = signal_mux_121;
    always @(posedge signal_wire_85) begin
        if (signal_or_22)
            signal_reg_74 <= signal_const;
        else
            signal_reg_74 <= signal_wire_42;
    end
    assign signal_wire_43 = signal_reg_74;
    assign signal_select_212 = signal_wire_43[7:7];
    assign signal_xor_3 = signal_reg_149 ^ signal_select_274;
    assign signal_not_35 = ~ signal_select_274;
    assign signal_and_154 = signal_reg_149 & signal_not_35;
    assign signal_or_24 = signal_reg_149 | signal_select_274;
    always @* begin
        case (signal_select_262)
        0:
            signal_mux_122 <= signal_select_274;
        1:
            signal_mux_122 <= signal_or_24;
        2:
            signal_mux_122 <= signal_and_154;
        default:
            signal_mux_122 <= signal_xor_3;
        endcase
    end
    assign signal_select_213 = signal_reg_149[0:0];
    assign signal_eq_157 = signal_select_296 == signal_const_16;
    assign signal_mux_123 = signal_eq_157 ? signal_mux_163 : signal_select_213;
    assign signal_select_214 = signal_reg_149[1:1];
    assign signal_eq_158 = signal_select_296 == signal_const_19;
    assign signal_mux_124 = signal_eq_158 ? signal_mux_163 : signal_select_214;
    assign signal_select_215 = signal_reg_149[2:2];
    assign signal_eq_159 = signal_select_296 == signal_const_20;
    assign signal_mux_125 = signal_eq_159 ? signal_mux_163 : signal_select_215;
    assign signal_select_216 = signal_reg_149[3:3];
    assign signal_eq_160 = signal_select_296 == signal_const_21;
    assign signal_mux_126 = signal_eq_160 ? signal_mux_163 : signal_select_216;
    assign signal_select_217 = signal_reg_149[4:4];
    assign signal_eq_161 = signal_select_296 == signal_const_22;
    assign signal_mux_127 = signal_eq_161 ? signal_mux_163 : signal_select_217;
    assign signal_select_218 = signal_reg_149[5:5];
    assign signal_eq_162 = signal_select_296 == signal_const_23;
    assign signal_mux_128 = signal_eq_162 ? signal_mux_163 : signal_select_218;
    assign signal_select_219 = signal_reg_149[6:6];
    assign signal_eq_163 = signal_select_296 == signal_const_24;
    assign signal_mux_129 = signal_eq_163 ? signal_mux_163 : signal_select_219;
    assign signal_select_220 = signal_reg_149[7:7];
    assign signal_eq_164 = signal_select_296 == signal_const_25;
    assign signal_mux_130 = signal_eq_164 ? signal_mux_163 : signal_select_220;
    assign signal_cat_19 = { signal_mux_130,
                             signal_mux_129,
                             signal_mux_128,
                             signal_mux_127,
                             signal_mux_126,
                             signal_mux_125,
                             signal_mux_124,
                             signal_mux_123 };
    assign signal_and_155 = signal_eq_292 & signal_select_289;
    assign signal_and_156 = signal_and_301 & signal_and_155;
    assign signal_mux_131 = signal_and_156 ? signal_cat_19 : signal_reg_149;
    assign signal_eq_165 = signal_select_296 == signal_const_25;
    assign signal_and_157 = signal_eq_296 & signal_eq_165;
    assign signal_and_158 = signal_and_301 & signal_and_157;
    assign signal_mux_132 = signal_and_158 ? signal_mux_179 : signal_mux_131;
    assign signal_eq_166 = signal_select_296 == signal_const_23;
    assign signal_and_159 = signal_eq_298 & signal_eq_166;
    assign signal_not_36 = ~ signal_mux_197;
    assign signal_not_37 = ~ signal_not_63;
    assign signal_and_160 = signal_and_301 & signal_and_293;
    assign signal_mux_133 = signal_and_160 ? signal_const_32 : signal_reg_148;
    assign signal_select_221 = signal_mux_196[9:0];
    assign signal_eq_167 = signal_select_221 == signal_const_33;
    assign signal_not_38 = ~ signal_eq_167;
    assign signal_eq_168 = signal_select_222 == signal_const_19;
    assign signal_select_222 = signal_mux_196[12:10];
    assign signal_eq_169 = signal_select_222 == signal_const_16;
    assign signal_or_25 = signal_eq_169 | signal_eq_168;
    assign signal_not_39 = ~ signal_or_25;
    assign signal_or_26 = signal_not_39 | signal_not_38;
    assign signal_select_223 = signal_mux_196[9:3];
    assign signal_eq_170 = signal_select_223 == signal_const_36;
    assign signal_not_40 = ~ signal_eq_170;
    assign signal_eq_171 = signal_select_224 == signal_const_22;
    assign signal_select_224 = signal_mux_196[12:10];
    assign signal_eq_172 = signal_select_224 == signal_const_21;
    assign signal_or_27 = signal_eq_172 | signal_eq_171;
    assign signal_or_28 = signal_or_27 | signal_not_40;
    assign signal_select_225 = signal_mux_196[9:6];
    assign signal_eq_173 = signal_select_225 == signal_const_39;
    assign signal_not_41 = ~ signal_eq_173;
    assign signal_eq_174 = signal_select_226 == signal_const_24;
    assign signal_eq_175 = signal_select_226 == signal_const_23;
    assign signal_or_29 = signal_eq_175 | signal_eq_174;
    assign signal_not_42 = ~ signal_or_29;
    assign signal_and_161 = signal_not_42 & signal_not_41;
    assign signal_select_226 = signal_mux_196[12:10];
    assign signal_eq_176 = signal_select_226 == signal_const_25;
    assign signal_or_30 = signal_eq_176 | signal_and_161;
    assign signal_select_227 = signal_mux_196[3:3];
    assign signal_select_228 = signal_mux_196[2:2];
    assign signal_and_162 = signal_select_228 & signal_select_227;
    assign signal_select_229 = signal_mux_196[9:4];
    assign signal_eq_177 = signal_select_229 == signal_const_43;
    assign signal_not_43 = ~ signal_eq_177;
    assign signal_or_31 = signal_not_43 | signal_and_162;
    assign signal_select_230 = signal_mux_196[9:3];
    assign signal_eq_178 = signal_select_230 == signal_const_36;
    assign signal_not_44 = ~ signal_eq_178;
    assign signal_select_231 = signal_mux_196[9:3];
    assign signal_eq_179 = signal_select_231 == signal_const_36;
    assign signal_not_45 = ~ signal_eq_179;
    assign signal_select_232 = signal_mux_196[9:8];
    assign signal_eq_180 = signal_select_232 == signal_const_4;
    assign signal_not_46 = ~ signal_eq_180;
    assign signal_eq_181 = signal_select_233 == signal_const_20;
    assign signal_eq_182 = signal_select_233 == signal_const_19;
    assign signal_eq_183 = signal_select_233 == signal_const_16;
    assign signal_or_32 = signal_eq_183 | signal_eq_182;
    assign signal_or_33 = signal_or_32 | signal_eq_181;
    assign signal_and_163 = signal_or_33 & signal_not_46;
    assign signal_eq_184 = signal_select_233 == signal_const_25;
    assign signal_select_233 = signal_mux_196[12:10];
    assign signal_eq_185 = signal_select_233 == signal_const_24;
    assign signal_or_34 = signal_eq_185 | signal_eq_184;
    assign signal_or_35 = signal_or_34 | signal_and_163;
    assign signal_eq_186 = host_word_addr == signal_const_52;
    assign signal_and_164 = signal_and_298 & signal_eq_186;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_75 <= signal_const_116;
        else
            if (signal_and_164)
                signal_reg_75 <= signal_cat_54;
    end
    assign signal_eq_187 = host_word_addr == signal_const_53;
    assign signal_and_165 = signal_and_298 & signal_eq_187;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_76 <= signal_const_116;
        else
            if (signal_and_165)
                signal_reg_76 <= signal_cat_54;
    end
    assign signal_eq_188 = host_word_addr == signal_const_54;
    assign signal_and_166 = signal_and_298 & signal_eq_188;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_77 <= signal_const_116;
        else
            if (signal_and_166)
                signal_reg_77 <= signal_cat_54;
    end
    assign signal_eq_189 = host_word_addr == signal_const_55;
    assign signal_and_167 = signal_and_298 & signal_eq_189;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_78 <= signal_const_116;
        else
            if (signal_and_167)
                signal_reg_78 <= signal_cat_54;
    end
    assign signal_eq_190 = host_word_addr == signal_const_56;
    assign signal_and_168 = signal_and_298 & signal_eq_190;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_79 <= signal_const_116;
        else
            if (signal_and_168)
                signal_reg_79 <= signal_cat_54;
    end
    assign signal_eq_191 = host_word_addr == signal_const_57;
    assign signal_and_169 = signal_and_298 & signal_eq_191;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_80 <= signal_const_116;
        else
            if (signal_and_169)
                signal_reg_80 <= signal_cat_54;
    end
    assign signal_eq_192 = host_word_addr == signal_const_58;
    assign signal_and_170 = signal_and_298 & signal_eq_192;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_81 <= signal_const_116;
        else
            if (signal_and_170)
                signal_reg_81 <= signal_cat_54;
    end
    assign signal_eq_193 = host_word_addr == signal_const_59;
    assign signal_and_171 = signal_and_298 & signal_eq_193;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_82 <= signal_const_116;
        else
            if (signal_and_171)
                signal_reg_82 <= signal_cat_54;
    end
    assign signal_eq_194 = host_word_addr == signal_const_60;
    assign signal_and_172 = signal_and_298 & signal_eq_194;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_83 <= signal_const_116;
        else
            if (signal_and_172)
                signal_reg_83 <= signal_cat_54;
    end
    assign signal_eq_195 = host_word_addr == signal_const_61;
    assign signal_and_173 = signal_and_298 & signal_eq_195;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_84 <= signal_const_116;
        else
            if (signal_and_173)
                signal_reg_84 <= signal_cat_54;
    end
    assign signal_eq_196 = host_word_addr == signal_const_62;
    assign signal_and_174 = signal_and_298 & signal_eq_196;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_85 <= signal_const_116;
        else
            if (signal_and_174)
                signal_reg_85 <= signal_cat_54;
    end
    assign signal_eq_197 = host_word_addr == signal_const_63;
    assign signal_and_175 = signal_and_298 & signal_eq_197;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_86 <= signal_const_116;
        else
            if (signal_and_175)
                signal_reg_86 <= signal_cat_54;
    end
    assign signal_eq_198 = host_word_addr == signal_const_64;
    assign signal_and_176 = signal_and_298 & signal_eq_198;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_87 <= signal_const_116;
        else
            if (signal_and_176)
                signal_reg_87 <= signal_cat_54;
    end
    assign signal_eq_199 = host_word_addr == signal_const_65;
    assign signal_and_177 = signal_and_298 & signal_eq_199;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_88 <= signal_const_116;
        else
            if (signal_and_177)
                signal_reg_88 <= signal_cat_54;
    end
    assign signal_eq_200 = host_word_addr == signal_const_66;
    assign signal_and_178 = signal_and_298 & signal_eq_200;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_89 <= signal_const_116;
        else
            if (signal_and_178)
                signal_reg_89 <= signal_cat_54;
    end
    assign signal_eq_201 = host_word_addr == signal_const_67;
    assign signal_and_179 = signal_and_298 & signal_eq_201;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_90 <= signal_const_116;
        else
            if (signal_and_179)
                signal_reg_90 <= signal_cat_54;
    end
    assign signal_eq_202 = host_word_addr == signal_const_68;
    assign signal_and_180 = signal_and_298 & signal_eq_202;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_91 <= signal_const_116;
        else
            if (signal_and_180)
                signal_reg_91 <= signal_cat_54;
    end
    assign signal_eq_203 = host_word_addr == signal_const_69;
    assign signal_and_181 = signal_and_298 & signal_eq_203;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_92 <= signal_const_116;
        else
            if (signal_and_181)
                signal_reg_92 <= signal_cat_54;
    end
    assign signal_eq_204 = host_word_addr == signal_const_70;
    assign signal_and_182 = signal_and_298 & signal_eq_204;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_93 <= signal_const_116;
        else
            if (signal_and_182)
                signal_reg_93 <= signal_cat_54;
    end
    assign signal_eq_205 = host_word_addr == signal_const_71;
    assign signal_and_183 = signal_and_298 & signal_eq_205;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_94 <= signal_const_116;
        else
            if (signal_and_183)
                signal_reg_94 <= signal_cat_54;
    end
    assign signal_eq_206 = host_word_addr == signal_const_72;
    assign signal_and_184 = signal_and_298 & signal_eq_206;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_95 <= signal_const_116;
        else
            if (signal_and_184)
                signal_reg_95 <= signal_cat_54;
    end
    assign signal_eq_207 = host_word_addr == signal_const_73;
    assign signal_and_185 = signal_and_298 & signal_eq_207;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_96 <= signal_const_116;
        else
            if (signal_and_185)
                signal_reg_96 <= signal_cat_54;
    end
    assign signal_eq_208 = host_word_addr == signal_const_74;
    assign signal_and_186 = signal_and_298 & signal_eq_208;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_97 <= signal_const_116;
        else
            if (signal_and_186)
                signal_reg_97 <= signal_cat_54;
    end
    assign signal_eq_209 = host_word_addr == signal_const_75;
    assign signal_and_187 = signal_and_298 & signal_eq_209;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_98 <= signal_const_116;
        else
            if (signal_and_187)
                signal_reg_98 <= signal_cat_54;
    end
    assign signal_eq_210 = host_word_addr == signal_const_76;
    assign signal_and_188 = signal_and_298 & signal_eq_210;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_99 <= signal_const_116;
        else
            if (signal_and_188)
                signal_reg_99 <= signal_cat_54;
    end
    assign signal_eq_211 = host_word_addr == signal_const_77;
    assign signal_and_189 = signal_and_298 & signal_eq_211;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_100 <= signal_const_116;
        else
            if (signal_and_189)
                signal_reg_100 <= signal_cat_54;
    end
    assign signal_eq_212 = host_word_addr == signal_const_78;
    assign signal_and_190 = signal_and_298 & signal_eq_212;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_101 <= signal_const_116;
        else
            if (signal_and_190)
                signal_reg_101 <= signal_cat_54;
    end
    assign signal_eq_213 = host_word_addr == signal_const_79;
    assign signal_and_191 = signal_and_298 & signal_eq_213;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_102 <= signal_const_116;
        else
            if (signal_and_191)
                signal_reg_102 <= signal_cat_54;
    end
    assign signal_eq_214 = host_word_addr == signal_const_80;
    assign signal_and_192 = signal_and_298 & signal_eq_214;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_103 <= signal_const_116;
        else
            if (signal_and_192)
                signal_reg_103 <= signal_cat_54;
    end
    assign signal_eq_215 = host_word_addr == signal_const_81;
    assign signal_and_193 = signal_and_298 & signal_eq_215;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_104 <= signal_const_116;
        else
            if (signal_and_193)
                signal_reg_104 <= signal_cat_54;
    end
    assign signal_eq_216 = host_word_addr == signal_const_82;
    assign signal_and_194 = signal_and_298 & signal_eq_216;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_105 <= signal_const_116;
        else
            if (signal_and_194)
                signal_reg_105 <= signal_cat_54;
    end
    assign signal_eq_217 = host_word_addr == signal_const_83;
    assign signal_and_195 = signal_and_298 & signal_eq_217;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_106 <= signal_const_116;
        else
            if (signal_and_195)
                signal_reg_106 <= signal_cat_54;
    end
    assign signal_eq_218 = host_word_addr == signal_const_84;
    assign signal_and_196 = signal_and_298 & signal_eq_218;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_107 <= signal_const_116;
        else
            if (signal_and_196)
                signal_reg_107 <= signal_cat_54;
    end
    assign signal_eq_219 = host_word_addr == signal_const_85;
    assign signal_and_197 = signal_and_298 & signal_eq_219;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_108 <= signal_const_116;
        else
            if (signal_and_197)
                signal_reg_108 <= signal_cat_54;
    end
    assign signal_eq_220 = host_word_addr == signal_const_86;
    assign signal_and_198 = signal_and_298 & signal_eq_220;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_109 <= signal_const_116;
        else
            if (signal_and_198)
                signal_reg_109 <= signal_cat_54;
    end
    assign signal_eq_221 = host_word_addr == signal_const_87;
    assign signal_and_199 = signal_and_298 & signal_eq_221;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_110 <= signal_const_116;
        else
            if (signal_and_199)
                signal_reg_110 <= signal_cat_54;
    end
    assign signal_eq_222 = host_word_addr == signal_const_88;
    assign signal_and_200 = signal_and_298 & signal_eq_222;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_111 <= signal_const_116;
        else
            if (signal_and_200)
                signal_reg_111 <= signal_cat_54;
    end
    assign signal_eq_223 = host_word_addr == signal_const_89;
    assign signal_and_201 = signal_and_298 & signal_eq_223;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_112 <= signal_const_116;
        else
            if (signal_and_201)
                signal_reg_112 <= signal_cat_54;
    end
    assign signal_eq_224 = host_word_addr == signal_const_90;
    assign signal_and_202 = signal_and_298 & signal_eq_224;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_113 <= signal_const_116;
        else
            if (signal_and_202)
                signal_reg_113 <= signal_cat_54;
    end
    assign signal_eq_225 = host_word_addr == signal_const_91;
    assign signal_and_203 = signal_and_298 & signal_eq_225;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_114 <= signal_const_116;
        else
            if (signal_and_203)
                signal_reg_114 <= signal_cat_54;
    end
    assign signal_eq_226 = host_word_addr == signal_const_92;
    assign signal_and_204 = signal_and_298 & signal_eq_226;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_115 <= signal_const_116;
        else
            if (signal_and_204)
                signal_reg_115 <= signal_cat_54;
    end
    assign signal_eq_227 = host_word_addr == signal_const_93;
    assign signal_and_205 = signal_and_298 & signal_eq_227;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_116 <= signal_const_116;
        else
            if (signal_and_205)
                signal_reg_116 <= signal_cat_54;
    end
    assign signal_eq_228 = host_word_addr == signal_const_94;
    assign signal_and_206 = signal_and_298 & signal_eq_228;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_117 <= signal_const_116;
        else
            if (signal_and_206)
                signal_reg_117 <= signal_cat_54;
    end
    assign signal_eq_229 = host_word_addr == signal_const_95;
    assign signal_and_207 = signal_and_298 & signal_eq_229;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_118 <= signal_const_116;
        else
            if (signal_and_207)
                signal_reg_118 <= signal_cat_54;
    end
    assign signal_eq_230 = host_word_addr == signal_const_96;
    assign signal_and_208 = signal_and_298 & signal_eq_230;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_119 <= signal_const_116;
        else
            if (signal_and_208)
                signal_reg_119 <= signal_cat_54;
    end
    assign signal_eq_231 = host_word_addr == signal_const_97;
    assign signal_and_209 = signal_and_298 & signal_eq_231;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_120 <= signal_const_116;
        else
            if (signal_and_209)
                signal_reg_120 <= signal_cat_54;
    end
    assign signal_eq_232 = host_word_addr == signal_const_98;
    assign signal_and_210 = signal_and_298 & signal_eq_232;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_121 <= signal_const_116;
        else
            if (signal_and_210)
                signal_reg_121 <= signal_cat_54;
    end
    assign signal_eq_233 = host_word_addr == signal_const_99;
    assign signal_and_211 = signal_and_298 & signal_eq_233;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_122 <= signal_const_116;
        else
            if (signal_and_211)
                signal_reg_122 <= signal_cat_54;
    end
    assign signal_eq_234 = host_word_addr == signal_const_100;
    assign signal_and_212 = signal_and_298 & signal_eq_234;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_123 <= signal_const_116;
        else
            if (signal_and_212)
                signal_reg_123 <= signal_cat_54;
    end
    assign signal_eq_235 = host_word_addr == signal_const_101;
    assign signal_and_213 = signal_and_298 & signal_eq_235;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_124 <= signal_const_116;
        else
            if (signal_and_213)
                signal_reg_124 <= signal_cat_54;
    end
    assign signal_eq_236 = host_word_addr == signal_const_102;
    assign signal_and_214 = signal_and_298 & signal_eq_236;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_125 <= signal_const_116;
        else
            if (signal_and_214)
                signal_reg_125 <= signal_cat_54;
    end
    assign signal_eq_237 = host_word_addr == signal_const_103;
    assign signal_and_215 = signal_and_298 & signal_eq_237;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_126 <= signal_const_116;
        else
            if (signal_and_215)
                signal_reg_126 <= signal_cat_54;
    end
    assign signal_eq_238 = host_word_addr == signal_const_104;
    assign signal_and_216 = signal_and_298 & signal_eq_238;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_127 <= signal_const_116;
        else
            if (signal_and_216)
                signal_reg_127 <= signal_cat_54;
    end
    assign signal_eq_239 = host_word_addr == signal_const_105;
    assign signal_and_217 = signal_and_298 & signal_eq_239;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_128 <= signal_const_116;
        else
            if (signal_and_217)
                signal_reg_128 <= signal_cat_54;
    end
    assign signal_eq_240 = host_word_addr == signal_const_106;
    assign signal_and_218 = signal_and_298 & signal_eq_240;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_129 <= signal_const_116;
        else
            if (signal_and_218)
                signal_reg_129 <= signal_cat_54;
    end
    assign signal_eq_241 = host_word_addr == signal_const_107;
    assign signal_and_219 = signal_and_298 & signal_eq_241;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_130 <= signal_const_116;
        else
            if (signal_and_219)
                signal_reg_130 <= signal_cat_54;
    end
    assign signal_eq_242 = host_word_addr == signal_const_108;
    assign signal_and_220 = signal_and_298 & signal_eq_242;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_131 <= signal_const_116;
        else
            if (signal_and_220)
                signal_reg_131 <= signal_cat_54;
    end
    assign signal_eq_243 = host_word_addr == signal_const_109;
    assign signal_and_221 = signal_and_298 & signal_eq_243;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_132 <= signal_const_116;
        else
            if (signal_and_221)
                signal_reg_132 <= signal_cat_54;
    end
    assign signal_eq_244 = host_word_addr == signal_const_110;
    assign signal_and_222 = signal_and_298 & signal_eq_244;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_133 <= signal_const_116;
        else
            if (signal_and_222)
                signal_reg_133 <= signal_cat_54;
    end
    assign signal_eq_245 = host_word_addr == signal_const_111;
    assign signal_and_223 = signal_and_298 & signal_eq_245;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_134 <= signal_const_116;
        else
            if (signal_and_223)
                signal_reg_134 <= signal_cat_54;
    end
    assign signal_eq_246 = host_word_addr == signal_const_112;
    assign signal_and_224 = signal_and_298 & signal_eq_246;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_135 <= signal_const_116;
        else
            if (signal_and_224)
                signal_reg_135 <= signal_cat_54;
    end
    assign signal_eq_247 = host_word_addr == signal_const_113;
    assign signal_and_225 = signal_and_298 & signal_eq_247;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_136 <= signal_const_116;
        else
            if (signal_and_225)
                signal_reg_136 <= signal_cat_54;
    end
    assign signal_eq_248 = host_word_addr == signal_const_114;
    assign signal_and_226 = signal_and_298 & signal_eq_248;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_137 <= signal_const_116;
        else
            if (signal_and_226)
                signal_reg_137 <= signal_cat_54;
    end
    assign signal_eq_249 = host_word_addr == signal_const_43;
    assign signal_and_227 = signal_and_298 & signal_eq_249;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_138 <= signal_const_116;
        else
            if (signal_and_227)
                signal_reg_138 <= signal_cat_54;
    end
    assign signal_select_234 = signal_mux_196[5:0];
    assign signal_not_47 = ~ signal_mux_181;
    assign signal_and_228 = signal_mux_135 & signal_not_47;
    assign signal_select_235 = signal_mux_134[7:7];
    assign signal_select_236 = signal_mux_134[6:6];
    assign signal_select_237 = signal_mux_134[5:5];
    assign signal_select_238 = signal_mux_134[4:4];
    assign signal_select_239 = signal_mux_134[3:3];
    assign signal_select_240 = signal_mux_134[2:2];
    assign signal_select_241 = signal_mux_134[1:1];
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_139 <= signal_const;
        else
            signal_reg_139 <= signal_and_577;
    end
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_140 <= signal_const;
        else
            signal_reg_140 <= signal_reg_298;
    end
    assign signal_eq_250 = signal_select_289 == signal_const_120;
    assign signal_mux_134 = signal_eq_250 ? signal_reg_139 : signal_reg_140;
    assign signal_select_242 = signal_mux_134[0:0];
    always @* begin
        case (signal_select_296)
        0:
            signal_mux_135 <= signal_select_242;
        1:
            signal_mux_135 <= signal_select_241;
        2:
            signal_mux_135 <= signal_select_240;
        3:
            signal_mux_135 <= signal_select_239;
        4:
            signal_mux_135 <= signal_select_238;
        5:
            signal_mux_135 <= signal_select_237;
        6:
            signal_mux_135 <= signal_select_236;
        default:
            signal_mux_135 <= signal_select_235;
        endcase
    end
    assign signal_not_48 = ~ signal_mux_135;
    assign signal_and_229 = signal_not_48 & signal_mux_181;
    assign signal_not_49 = ~ signal_mux_181;
    assign signal_select_243 = signal_mux_196[1:0];
    always @* begin
        case (signal_select_243)
        0:
            signal_mux_136 <= signal_not_49;
        1:
            signal_mux_136 <= signal_mux_181;
        2:
            signal_mux_136 <= signal_and_229;
        default:
            signal_mux_136 <= signal_and_228;
        endcase
    end
    assign signal_not_50 = ~ signal_mux_136;
    assign signal_eq_251 = signal_select_297 == signal_const_19;
    assign signal_and_230 = signal_eq_251 & signal_not_50;
    assign signal_or_36 = signal_and_289 | signal_and_230;
    assign signal_mux_137 = signal_or_36 ? signal_reg_147 : signal_add_1;
    assign signal_eq_252 = signal_select_296 == signal_const_24;
    assign signal_and_231 = signal_eq_303 & signal_eq_252;
    assign signal_and_232 = signal_and_231 & signal_mux_139;
    assign signal_select_244 = signal_mux_138[7:7];
    assign signal_select_245 = signal_mux_138[6:6];
    assign signal_select_246 = signal_mux_138[5:5];
    assign signal_select_247 = signal_mux_138[4:4];
    assign signal_select_248 = signal_mux_138[3:3];
    assign signal_select_249 = signal_mux_138[2:2];
    assign signal_select_250 = signal_mux_138[1:1];
    assign signal_select_251 = signal_mux_196[9:9];
    assign signal_eq_253 = signal_select_251 == signal_const_120;
    assign signal_mux_138 = signal_eq_253 ? signal_and_577 : signal_reg_298;
    assign signal_select_252 = signal_mux_138[0:0];
    assign signal_select_253 = signal_mux_196[8:6];
    always @* begin
        case (signal_select_253)
        0:
            signal_mux_139 <= signal_select_252;
        1:
            signal_mux_139 <= signal_select_250;
        2:
            signal_mux_139 <= signal_select_249;
        3:
            signal_mux_139 <= signal_select_248;
        4:
            signal_mux_139 <= signal_select_247;
        5:
            signal_mux_139 <= signal_select_246;
        6:
            signal_mux_139 <= signal_select_245;
        default:
            signal_mux_139 <= signal_select_244;
        endcase
    end
    assign signal_not_51 = ~ signal_mux_139;
    assign signal_eq_254 = signal_select_296 == signal_const_23;
    assign signal_and_233 = signal_eq_303 & signal_eq_254;
    assign signal_and_234 = signal_and_233 & signal_not_51;
    assign signal_eq_255 = signal_sub_2 == signal_const;
    assign signal_not_52 = ~ signal_eq_255;
    assign signal_and_235 = signal_and_258 & signal_not_59;
    assign signal_and_236 = signal_and_235 & signal_not_52;
    assign signal_eq_256 = signal_reg_143 == signal_const;
    assign signal_eq_257 = signal_select_296 == signal_const_21;
    assign signal_and_237 = signal_eq_303 & signal_eq_257;
    assign signal_and_238 = signal_and_237 & signal_eq_256;
    assign signal_eq_258 = signal_reg_144 == signal_const;
    assign signal_eq_259 = signal_select_296 == signal_const_20;
    assign signal_and_239 = signal_eq_303 & signal_eq_259;
    assign signal_and_240 = signal_and_239 & signal_eq_258;
    assign signal_xor_4 = signal_reg_141 ^ signal_select_274;
    assign signal_not_53 = ~ signal_select_274;
    assign signal_and_241 = signal_reg_141 & signal_not_53;
    assign signal_or_37 = signal_reg_141 | signal_select_274;
    always @* begin
        case (signal_select_262)
        0:
            signal_mux_140 <= signal_select_274;
        1:
            signal_mux_140 <= signal_or_37;
        2:
            signal_mux_140 <= signal_and_241;
        default:
            signal_mux_140 <= signal_xor_4;
        endcase
    end
    assign signal_select_254 = signal_reg_141[0:0];
    assign signal_eq_260 = signal_select_296 == signal_const_16;
    assign signal_mux_141 = signal_eq_260 ? signal_not_54 : signal_select_254;
    assign signal_select_255 = signal_reg_141[1:1];
    assign signal_eq_261 = signal_select_296 == signal_const_19;
    assign signal_mux_142 = signal_eq_261 ? signal_not_54 : signal_select_255;
    assign signal_select_256 = signal_reg_141[2:2];
    assign signal_eq_262 = signal_select_296 == signal_const_20;
    assign signal_mux_143 = signal_eq_262 ? signal_not_54 : signal_select_256;
    assign signal_select_257 = signal_reg_141[3:3];
    assign signal_eq_263 = signal_select_296 == signal_const_21;
    assign signal_mux_144 = signal_eq_263 ? signal_not_54 : signal_select_257;
    assign signal_select_258 = signal_reg_141[4:4];
    assign signal_eq_264 = signal_select_296 == signal_const_22;
    assign signal_mux_145 = signal_eq_264 ? signal_not_54 : signal_select_258;
    assign signal_select_259 = signal_reg_141[5:5];
    assign signal_eq_265 = signal_select_296 == signal_const_23;
    assign signal_mux_146 = signal_eq_265 ? signal_not_54 : signal_select_259;
    assign signal_select_260 = signal_reg_141[6:6];
    assign signal_eq_266 = signal_select_296 == signal_const_24;
    assign signal_mux_147 = signal_eq_266 ? signal_not_54 : signal_select_260;
    assign signal_not_54 = ~ signal_mux_163;
    assign signal_select_261 = signal_reg_141[7:7];
    assign signal_eq_267 = signal_select_296 == signal_const_25;
    assign signal_mux_148 = signal_eq_267 ? signal_not_54 : signal_select_261;
    assign signal_cat_20 = { signal_mux_148,
                             signal_mux_147,
                             signal_mux_146,
                             signal_mux_145,
                             signal_mux_144,
                             signal_mux_143,
                             signal_mux_142,
                             signal_mux_141 };
    assign signal_and_242 = signal_and_250 & signal_select_273;
    assign signal_and_243 = signal_and_301 & signal_and_242;
    assign signal_mux_149 = signal_and_243 ? signal_cat_20 : signal_reg_141;
    assign signal_eq_268 = signal_select_296 == signal_const_24;
    assign signal_and_244 = signal_eq_296 & signal_eq_268;
    assign signal_and_245 = signal_and_301 & signal_and_244;
    assign signal_mux_150 = signal_and_245 ? signal_mux_179 : signal_mux_149;
    assign signal_eq_269 = signal_select_296 == signal_const_22;
    assign signal_and_246 = signal_eq_298 & signal_eq_269;
    assign signal_and_247 = signal_and_301 & signal_and_246;
    assign signal_mux_151 = signal_and_247 ? signal_mux_140 : signal_mux_150;
    assign signal_eq_270 = host_state_sel == signal_const_22;
    assign signal_and_248 = signal_and_303 & signal_eq_270;
    assign signal_mux_152 = signal_and_248 ? host_data_low : signal_mux_151;
    assign signal_wire_44 = signal_mux_152;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_141 <= signal_const;
        else
            signal_reg_141 <= signal_wire_44;
    end
    assign signal_xor_5 = signal_reg_142 ^ signal_select_274;
    assign signal_not_55 = ~ signal_select_274;
    assign signal_and_249 = signal_reg_142 & signal_not_55;
    assign signal_or_38 = signal_reg_142 | signal_select_274;
    assign signal_select_262 = signal_mux_196[9:8];
    always @* begin
        case (signal_select_262)
        0:
            signal_mux_153 <= signal_select_274;
        1:
            signal_mux_153 <= signal_or_38;
        2:
            signal_mux_153 <= signal_and_249;
        default:
            signal_mux_153 <= signal_xor_5;
        endcase
    end
    assign signal_select_263 = signal_reg_142[0:0];
    assign signal_eq_271 = signal_select_296 == signal_const_16;
    assign signal_mux_154 = signal_eq_271 ? signal_mux_163 : signal_select_263;
    assign signal_select_264 = signal_reg_142[1:1];
    assign signal_eq_272 = signal_select_296 == signal_const_19;
    assign signal_mux_155 = signal_eq_272 ? signal_mux_163 : signal_select_264;
    assign signal_select_265 = signal_reg_142[2:2];
    assign signal_eq_273 = signal_select_296 == signal_const_20;
    assign signal_mux_156 = signal_eq_273 ? signal_mux_163 : signal_select_265;
    assign signal_select_266 = signal_reg_142[3:3];
    assign signal_eq_274 = signal_select_296 == signal_const_21;
    assign signal_mux_157 = signal_eq_274 ? signal_mux_163 : signal_select_266;
    assign signal_select_267 = signal_reg_142[4:4];
    assign signal_eq_275 = signal_select_296 == signal_const_22;
    assign signal_mux_158 = signal_eq_275 ? signal_mux_163 : signal_select_267;
    assign signal_select_268 = signal_reg_142[5:5];
    assign signal_eq_276 = signal_select_296 == signal_const_23;
    assign signal_mux_159 = signal_eq_276 ? signal_mux_163 : signal_select_268;
    assign signal_select_269 = signal_reg_142[6:6];
    assign signal_eq_277 = signal_select_296 == signal_const_24;
    assign signal_mux_160 = signal_eq_277 ? signal_mux_163 : signal_select_269;
    assign signal_select_270 = signal_reg_142[7:7];
    assign signal_eq_278 = signal_select_296 == signal_const_25;
    assign signal_mux_161 = signal_eq_278 ? signal_mux_163 : signal_select_270;
    assign signal_cat_21 = { signal_mux_161,
                             signal_mux_160,
                             signal_mux_159,
                             signal_mux_158,
                             signal_mux_157,
                             signal_mux_156,
                             signal_mux_155,
                             signal_mux_154 };
    assign signal_select_271 = signal_mux_162[7:7];
    assign signal_mux_162 = signal_eq_293 ? signal_reg_144 : signal_reg_145;
    assign signal_select_272 = signal_mux_162[0:0];
    assign signal_mux_163 = signal_eq_291 ? signal_select_271 : signal_select_272;
    assign signal_not_56 = ~ signal_mux_163;
    assign signal_select_273 = signal_mux_196[3:3];
    assign signal_not_57 = ~ signal_select_273;
    assign signal_or_39 = signal_not_57 | signal_not_56;
    assign signal_not_58 = ~ signal_select_289;
    assign signal_and_250 = signal_eq_292 & signal_not_58;
    assign signal_and_251 = signal_and_250 & signal_or_39;
    assign signal_and_252 = signal_and_301 & signal_and_251;
    assign signal_mux_164 = signal_and_252 ? signal_cat_21 : signal_reg_142;
    assign signal_eq_279 = signal_select_296 == signal_const_23;
    assign signal_and_253 = signal_eq_296 & signal_eq_279;
    assign signal_and_254 = signal_and_301 & signal_and_253;
    assign signal_mux_165 = signal_and_254 ? signal_mux_179 : signal_mux_164;
    assign signal_eq_280 = signal_select_296 == signal_const_21;
    assign signal_and_255 = signal_eq_298 & signal_eq_280;
    assign signal_and_256 = signal_and_301 & signal_and_255;
    assign signal_mux_166 = signal_and_256 ? signal_mux_153 : signal_mux_165;
    assign signal_eq_281 = host_state_sel == signal_const_21;
    assign signal_and_257 = signal_and_303 & signal_eq_281;
    assign signal_mux_167 = signal_and_257 ? host_data_low : signal_mux_166;
    assign signal_wire_45 = signal_mux_167;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_142 <= signal_const;
        else
            signal_reg_142 <= signal_wire_45;
    end
    assign signal_sub_2 = signal_reg_143 - signal_const_157;
    assign signal_eq_282 = signal_reg_143 == signal_const;
    assign signal_not_59 = ~ signal_eq_282;
    assign signal_eq_283 = signal_select_296 == signal_const_22;
    assign signal_and_258 = signal_eq_303 & signal_eq_283;
    assign signal_and_259 = signal_and_301 & signal_and_258;
    assign signal_and_260 = signal_and_259 & signal_not_59;
    assign signal_mux_168 = signal_and_260 ? signal_sub_2 : signal_reg_143;
    assign signal_eq_284 = signal_select_296 == signal_const_20;
    assign signal_and_261 = signal_eq_296 & signal_eq_284;
    assign signal_and_262 = signal_and_301 & signal_and_261;
    assign signal_mux_169 = signal_and_262 ? signal_mux_179 : signal_mux_168;
    assign signal_eq_285 = signal_select_296 == signal_const_20;
    assign signal_and_263 = signal_eq_298 & signal_eq_285;
    assign signal_and_264 = signal_and_301 & signal_and_263;
    assign signal_mux_170 = signal_and_264 ? signal_select_274 : signal_mux_169;
    assign signal_eq_286 = host_state_sel == signal_const_20;
    assign signal_and_265 = signal_and_303 & signal_eq_286;
    assign signal_mux_171 = signal_and_265 ? host_data_low : signal_mux_170;
    assign signal_wire_46 = signal_mux_171;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_143 <= signal_const;
        else
            signal_reg_143 <= signal_wire_46;
    end
    assign signal_select_274 = signal_mux_196[7:0];
    assign signal_select_275 = signal_reg_144[6:0];
    assign signal_cat_22 = { signal_select_275,
                             signal_mux_181 };
    assign signal_select_276 = signal_reg_144[7:1];
    assign signal_cat_23 = { signal_mux_181,
                             signal_select_276 };
    assign signal_mux_172 = signal_eq_291 ? signal_cat_22 : signal_cat_23;
    assign signal_select_277 = signal_reg_144[6:0];
    assign signal_cat_24 = { signal_select_277,
                             gnd };
    assign signal_select_278 = signal_reg_144[7:1];
    assign signal_cat_25 = { gnd,
                             signal_select_278 };
    assign signal_mux_173 = signal_eq_291 ? signal_cat_24 : signal_cat_25;
    assign signal_and_266 = signal_eq_292 & signal_eq_293;
    assign signal_and_267 = signal_and_301 & signal_and_266;
    assign signal_mux_174 = signal_and_267 ? signal_mux_173 : signal_reg_144;
    assign signal_and_268 = signal_eq_294 & signal_eq_293;
    assign signal_and_269 = signal_and_301 & signal_and_268;
    assign signal_mux_175 = signal_and_269 ? signal_mux_172 : signal_mux_174;
    assign signal_eq_287 = signal_select_296 == signal_const_19;
    assign signal_and_270 = signal_eq_296 & signal_eq_287;
    assign signal_and_271 = signal_and_301 & signal_and_270;
    assign signal_mux_176 = signal_and_271 ? signal_mux_179 : signal_mux_175;
    assign signal_eq_288 = signal_select_296 == signal_const_19;
    assign signal_and_272 = signal_eq_298 & signal_eq_288;
    assign signal_and_273 = signal_and_301 & signal_and_272;
    assign signal_mux_177 = signal_and_273 ? signal_select_274 : signal_mux_176;
    assign signal_eq_289 = host_state_sel == signal_const_19;
    assign signal_and_274 = signal_and_303 & signal_eq_289;
    assign signal_mux_178 = signal_and_274 ? host_data_low : signal_mux_177;
    assign signal_wire_47 = signal_mux_178;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_144 <= signal_const;
        else
            signal_reg_144 <= signal_wire_47;
    end
    assign signal_select_279 = signal_mux_196[2:0];
    always @* begin
        case (signal_select_279)
        0:
            signal_mux_179 <= signal_reg_145;
        1:
            signal_mux_179 <= signal_reg_144;
        2:
            signal_mux_179 <= signal_reg_143;
        3:
            signal_mux_179 <= signal_and_577;
        4:
            signal_mux_179 <= signal_reg_298;
        5:
            signal_mux_179 <= signal_reg_142;
        6:
            signal_mux_179 <= signal_reg_141;
        default:
            signal_mux_179 <= signal_reg_149;
        endcase
    end
    assign signal_select_280 = signal_reg_145[6:0];
    assign signal_cat_26 = { signal_select_280,
                             signal_mux_181 };
    assign signal_select_281 = signal_reg_145[7:1];
    assign signal_select_282 = signal_mux_180[7:7];
    assign signal_select_283 = signal_mux_180[6:6];
    assign signal_select_284 = signal_mux_180[5:5];
    assign signal_select_285 = signal_mux_180[4:4];
    assign signal_select_286 = signal_mux_180[3:3];
    assign signal_select_287 = signal_mux_180[2:2];
    assign signal_select_288 = signal_mux_180[1:1];
    assign signal_select_289 = signal_mux_196[2:2];
    assign signal_eq_290 = signal_select_289 == signal_const_120;
    assign signal_mux_180 = signal_eq_290 ? signal_and_577 : signal_reg_298;
    assign signal_select_290 = signal_mux_180[0:0];
    always @* begin
        case (signal_select_296)
        0:
            signal_mux_181 <= signal_select_290;
        1:
            signal_mux_181 <= signal_select_288;
        2:
            signal_mux_181 <= signal_select_287;
        3:
            signal_mux_181 <= signal_select_286;
        4:
            signal_mux_181 <= signal_select_285;
        5:
            signal_mux_181 <= signal_select_284;
        6:
            signal_mux_181 <= signal_select_283;
        default:
            signal_mux_181 <= signal_select_282;
        endcase
    end
    assign signal_cat_27 = { signal_mux_181,
                             signal_select_281 };
    assign signal_mux_182 = signal_eq_291 ? signal_cat_26 : signal_cat_27;
    assign signal_select_291 = signal_reg_145[6:0];
    assign signal_cat_28 = { signal_select_291,
                             gnd };
    assign signal_select_292 = signal_reg_145[7:1];
    assign signal_cat_29 = { gnd,
                             signal_select_292 };
    assign signal_select_293 = signal_mux_196[1:1];
    assign signal_eq_291 = signal_select_293 == signal_const_120;
    assign signal_mux_183 = signal_eq_291 ? signal_cat_28 : signal_cat_29;
    assign signal_not_60 = ~ signal_eq_293;
    assign signal_eq_292 = signal_select_297 == signal_const_21;
    assign signal_and_275 = signal_eq_292 & signal_not_60;
    assign signal_and_276 = signal_and_301 & signal_and_275;
    assign signal_mux_184 = signal_and_276 ? signal_mux_183 : signal_reg_145;
    assign signal_select_294 = signal_mux_196[0:0];
    assign signal_eq_293 = signal_select_294 == signal_const_120;
    assign signal_not_61 = ~ signal_eq_293;
    assign signal_eq_294 = signal_select_297 == signal_const_20;
    assign signal_and_277 = signal_eq_294 & signal_not_61;
    assign signal_and_278 = signal_and_301 & signal_and_277;
    assign signal_mux_185 = signal_and_278 ? signal_mux_182 : signal_mux_184;
    assign signal_eq_295 = signal_select_296 == signal_const_16;
    assign signal_eq_296 = signal_select_297 == signal_const_23;
    assign signal_and_279 = signal_eq_296 & signal_eq_295;
    assign signal_and_280 = signal_and_301 & signal_and_279;
    assign signal_mux_186 = signal_and_280 ? signal_mux_179 : signal_mux_185;
    assign signal_eq_297 = signal_select_296 == signal_const_16;
    assign signal_eq_298 = signal_select_297 == signal_const_16;
    assign signal_and_281 = signal_eq_298 & signal_eq_297;
    assign signal_and_282 = signal_and_301 & signal_and_281;
    assign signal_mux_187 = signal_and_282 ? signal_select_274 : signal_mux_186;
    assign signal_eq_299 = host_state_sel == signal_const_16;
    assign signal_and_283 = signal_and_303 & signal_eq_299;
    assign signal_mux_188 = signal_and_283 ? host_data_low : signal_mux_187;
    assign signal_wire_48 = signal_mux_188;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_145 <= signal_const;
        else
            signal_reg_145 <= signal_wire_48;
    end
    assign signal_eq_300 = signal_reg_145 == signal_const;
    assign signal_eq_301 = signal_select_296 == signal_const_19;
    assign signal_and_284 = signal_eq_303 & signal_eq_301;
    assign signal_and_285 = signal_and_284 & signal_eq_300;
    assign signal_eq_302 = signal_select_296 == signal_const_16;
    assign signal_eq_303 = signal_select_297 == signal_const_22;
    assign signal_and_286 = signal_eq_303 & signal_eq_302;
    assign signal_or_40 = signal_and_286 | signal_and_285;
    assign signal_or_41 = signal_or_40 | signal_and_240;
    assign signal_or_42 = signal_or_41 | signal_and_238;
    assign signal_or_43 = signal_or_42 | signal_and_236;
    assign signal_or_44 = signal_or_43 | signal_and_234;
    assign signal_or_45 = signal_or_44 | signal_and_232;
    assign signal_mux_189 = signal_or_45 ? signal_select_234 : signal_mux_137;
    assign signal_add_1 = signal_reg_147 + signal_const_114;
    assign signal_eq_304 = signal_reg_146 == signal_const_181;
    assign signal_and_287 = host_do_restart & signal_eq_313;
    assign signal_or_46 = signal_not_140 | signal_and_287;
    assign signal_sub_3 = signal_reg_146 - signal_const_181;
    assign signal_select_295 = signal_mux_196[12:0];
    assign signal_eq_305 = signal_select_295 == signal_const_182;
    assign signal_not_62 = ~ signal_eq_305;
    assign signal_eq_306 = signal_select_297 == signal_const_24;
    assign signal_and_288 = signal_and_301 & signal_eq_306;
    assign signal_and_289 = signal_and_288 & signal_not_62;
    assign signal_mux_190 = signal_and_289 ? signal_select_295 : signal_reg_146;
    assign signal_mux_191 = signal_and_291 ? signal_sub_3 : signal_mux_190;
    assign signal_wire_49 = signal_mux_191;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_146 <= signal_const_182;
        else
            signal_reg_146 <= signal_wire_49;
    end
    assign signal_eq_307 = signal_reg_146 == signal_const_182;
    assign signal_not_63 = ~ signal_eq_307;
    assign signal_not_64 = ~ signal_or_47;
    assign signal_and_290 = signal_not_64 & signal_eq_311;
    assign signal_and_291 = signal_and_290 & signal_not_63;
    assign signal_and_292 = signal_and_291 & signal_eq_304;
    assign signal_mux_192 = signal_and_292 ? signal_add_1 : signal_reg_147;
    assign signal_select_296 = signal_mux_196[12:10];
    assign signal_eq_308 = signal_select_296 == signal_const_16;
    assign signal_select_297 = signal_mux_196[15:13];
    assign signal_eq_309 = signal_select_297 == signal_const_25;
    assign signal_and_293 = signal_eq_309 & signal_eq_308;
    assign signal_not_65 = ~ signal_and_293;
    assign signal_and_294 = signal_and_301 & signal_not_65;
    assign signal_mux_193 = signal_and_294 ? signal_mux_189 : signal_mux_192;
    assign signal_mux_194 = signal_and_297 ? signal_add_1 : signal_mux_193;
    assign signal_wire_50 = signal_mux_194;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_147 <= signal_const_43;
        else
            signal_reg_147 <= signal_wire_50;
    end
    assign signal_mux_195 = host_hold_2 ? host_word_addr : signal_reg_147;
    always @* begin
        case (signal_mux_195)
        0:
            signal_mux_196 <= signal_reg_138;
        1:
            signal_mux_196 <= signal_reg_137;
        2:
            signal_mux_196 <= signal_reg_136;
        3:
            signal_mux_196 <= signal_reg_135;
        4:
            signal_mux_196 <= signal_reg_134;
        5:
            signal_mux_196 <= signal_reg_133;
        6:
            signal_mux_196 <= signal_reg_132;
        7:
            signal_mux_196 <= signal_reg_131;
        8:
            signal_mux_196 <= signal_reg_130;
        9:
            signal_mux_196 <= signal_reg_129;
        10:
            signal_mux_196 <= signal_reg_128;
        11:
            signal_mux_196 <= signal_reg_127;
        12:
            signal_mux_196 <= signal_reg_126;
        13:
            signal_mux_196 <= signal_reg_125;
        14:
            signal_mux_196 <= signal_reg_124;
        15:
            signal_mux_196 <= signal_reg_123;
        16:
            signal_mux_196 <= signal_reg_122;
        17:
            signal_mux_196 <= signal_reg_121;
        18:
            signal_mux_196 <= signal_reg_120;
        19:
            signal_mux_196 <= signal_reg_119;
        20:
            signal_mux_196 <= signal_reg_118;
        21:
            signal_mux_196 <= signal_reg_117;
        22:
            signal_mux_196 <= signal_reg_116;
        23:
            signal_mux_196 <= signal_reg_115;
        24:
            signal_mux_196 <= signal_reg_114;
        25:
            signal_mux_196 <= signal_reg_113;
        26:
            signal_mux_196 <= signal_reg_112;
        27:
            signal_mux_196 <= signal_reg_111;
        28:
            signal_mux_196 <= signal_reg_110;
        29:
            signal_mux_196 <= signal_reg_109;
        30:
            signal_mux_196 <= signal_reg_108;
        31:
            signal_mux_196 <= signal_reg_107;
        32:
            signal_mux_196 <= signal_reg_106;
        33:
            signal_mux_196 <= signal_reg_105;
        34:
            signal_mux_196 <= signal_reg_104;
        35:
            signal_mux_196 <= signal_reg_103;
        36:
            signal_mux_196 <= signal_reg_102;
        37:
            signal_mux_196 <= signal_reg_101;
        38:
            signal_mux_196 <= signal_reg_100;
        39:
            signal_mux_196 <= signal_reg_99;
        40:
            signal_mux_196 <= signal_reg_98;
        41:
            signal_mux_196 <= signal_reg_97;
        42:
            signal_mux_196 <= signal_reg_96;
        43:
            signal_mux_196 <= signal_reg_95;
        44:
            signal_mux_196 <= signal_reg_94;
        45:
            signal_mux_196 <= signal_reg_93;
        46:
            signal_mux_196 <= signal_reg_92;
        47:
            signal_mux_196 <= signal_reg_91;
        48:
            signal_mux_196 <= signal_reg_90;
        49:
            signal_mux_196 <= signal_reg_89;
        50:
            signal_mux_196 <= signal_reg_88;
        51:
            signal_mux_196 <= signal_reg_87;
        52:
            signal_mux_196 <= signal_reg_86;
        53:
            signal_mux_196 <= signal_reg_85;
        54:
            signal_mux_196 <= signal_reg_84;
        55:
            signal_mux_196 <= signal_reg_83;
        56:
            signal_mux_196 <= signal_reg_82;
        57:
            signal_mux_196 <= signal_reg_81;
        58:
            signal_mux_196 <= signal_reg_80;
        59:
            signal_mux_196 <= signal_reg_79;
        60:
            signal_mux_196 <= signal_reg_78;
        61:
            signal_mux_196 <= signal_reg_77;
        62:
            signal_mux_196 <= signal_reg_76;
        default:
            signal_mux_196 <= signal_reg_75;
        endcase
    end
    assign signal_select_298 = signal_mux_196[15:13];
    always @* begin
        case (signal_select_298)
        0:
            signal_mux_197 <= signal_or_35;
        1:
            signal_mux_197 <= signal_not_45;
        2:
            signal_mux_197 <= signal_not_44;
        3:
            signal_mux_197 <= signal_or_31;
        4:
            signal_mux_197 <= signal_or_30;
        5:
            signal_mux_197 <= signal_or_28;
        6:
            signal_mux_197 <= gnd;
        default:
            signal_mux_197 <= signal_or_26;
        endcase
    end
    assign signal_and_295 = signal_and_300 & signal_mux_197;
    assign signal_mux_198 = signal_and_295 ? signal_const_31 : signal_mux_133;
    assign signal_eq_310 = signal_reg_148 == signal_const_32;
    assign signal_and_296 = host_do_resume & signal_eq_313;
    assign signal_and_297 = signal_and_296 & signal_eq_310;
    assign signal_mux_199 = signal_and_297 ? signal_const_4 : signal_mux_198;
    assign signal_wire_51 = signal_mux_199;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_148 <= signal_const_4;
        else
            signal_reg_148 <= signal_wire_51;
    end
    assign signal_eq_311 = signal_reg_148 == signal_const_4;
    assign signal_and_298 = host_do_write_instr & signal_eq_313;
    assign signal_or_47 = signal_and_298 | host_hold_2;
    assign signal_not_66 = ~ signal_or_47;
    assign signal_and_299 = signal_not_66 & signal_eq_311;
    assign signal_and_300 = signal_and_299 & signal_not_37;
    assign signal_and_301 = signal_and_300 & signal_not_36;
    assign signal_and_302 = signal_and_301 & signal_and_159;
    assign signal_mux_200 = signal_and_302 ? signal_mux_122 : signal_mux_132;
    assign signal_eq_312 = host_state_sel == signal_const_23;
    assign signal_eq_313 = host_action_core == signal_const_31;
    assign signal_and_303 = host_do_write_state & signal_eq_313;
    assign signal_and_304 = signal_and_303 & signal_eq_312;
    assign signal_mux_201 = signal_and_304 ? host_data_low : signal_mux_200;
    assign signal_wire_52 = signal_mux_201;
    always @(posedge signal_wire_85) begin
        if (signal_or_46)
            signal_reg_149 <= signal_const;
        else
            signal_reg_149 <= signal_wire_52;
    end
    assign signal_wire_53 = signal_reg_149;
    assign signal_select_299 = signal_wire_53[7:7];
    assign signal_xor_6 = signal_reg_224 ^ signal_select_361;
    assign signal_not_67 = ~ signal_select_361;
    assign signal_and_305 = signal_reg_224 & signal_not_67;
    assign signal_or_48 = signal_reg_224 | signal_select_361;
    always @* begin
        case (signal_select_349)
        0:
            signal_mux_202 <= signal_select_361;
        1:
            signal_mux_202 <= signal_or_48;
        2:
            signal_mux_202 <= signal_and_305;
        default:
            signal_mux_202 <= signal_xor_6;
        endcase
    end
    assign signal_select_300 = signal_reg_224[0:0];
    assign signal_eq_314 = signal_select_383 == signal_const_16;
    assign signal_mux_203 = signal_eq_314 ? signal_mux_243 : signal_select_300;
    assign signal_select_301 = signal_reg_224[1:1];
    assign signal_eq_315 = signal_select_383 == signal_const_19;
    assign signal_mux_204 = signal_eq_315 ? signal_mux_243 : signal_select_301;
    assign signal_select_302 = signal_reg_224[2:2];
    assign signal_eq_316 = signal_select_383 == signal_const_20;
    assign signal_mux_205 = signal_eq_316 ? signal_mux_243 : signal_select_302;
    assign signal_select_303 = signal_reg_224[3:3];
    assign signal_eq_317 = signal_select_383 == signal_const_21;
    assign signal_mux_206 = signal_eq_317 ? signal_mux_243 : signal_select_303;
    assign signal_select_304 = signal_reg_224[4:4];
    assign signal_eq_318 = signal_select_383 == signal_const_22;
    assign signal_mux_207 = signal_eq_318 ? signal_mux_243 : signal_select_304;
    assign signal_select_305 = signal_reg_224[5:5];
    assign signal_eq_319 = signal_select_383 == signal_const_23;
    assign signal_mux_208 = signal_eq_319 ? signal_mux_243 : signal_select_305;
    assign signal_select_306 = signal_reg_224[6:6];
    assign signal_eq_320 = signal_select_383 == signal_const_24;
    assign signal_mux_209 = signal_eq_320 ? signal_mux_243 : signal_select_306;
    assign signal_select_307 = signal_reg_224[7:7];
    assign signal_eq_321 = signal_select_383 == signal_const_25;
    assign signal_mux_210 = signal_eq_321 ? signal_mux_243 : signal_select_307;
    assign signal_cat_30 = { signal_mux_210,
                             signal_mux_209,
                             signal_mux_208,
                             signal_mux_207,
                             signal_mux_206,
                             signal_mux_205,
                             signal_mux_204,
                             signal_mux_203 };
    assign signal_and_306 = signal_eq_449 & signal_select_376;
    assign signal_and_307 = signal_and_452 & signal_and_306;
    assign signal_mux_211 = signal_and_307 ? signal_cat_30 : signal_reg_224;
    assign signal_eq_322 = signal_select_383 == signal_const_25;
    assign signal_and_308 = signal_eq_453 & signal_eq_322;
    assign signal_and_309 = signal_and_452 & signal_and_308;
    assign signal_mux_212 = signal_and_309 ? signal_mux_259 : signal_mux_211;
    assign signal_eq_323 = signal_select_383 == signal_const_23;
    assign signal_and_310 = signal_eq_455 & signal_eq_323;
    assign signal_not_68 = ~ signal_mux_277;
    assign signal_not_69 = ~ signal_not_95;
    assign signal_and_311 = signal_and_452 & signal_and_444;
    assign signal_mux_213 = signal_and_311 ? signal_const_32 : signal_reg_223;
    assign signal_select_308 = signal_mux_276[9:0];
    assign signal_eq_324 = signal_select_308 == signal_const_33;
    assign signal_not_70 = ~ signal_eq_324;
    assign signal_eq_325 = signal_select_309 == signal_const_19;
    assign signal_select_309 = signal_mux_276[12:10];
    assign signal_eq_326 = signal_select_309 == signal_const_16;
    assign signal_or_49 = signal_eq_326 | signal_eq_325;
    assign signal_not_71 = ~ signal_or_49;
    assign signal_or_50 = signal_not_71 | signal_not_70;
    assign signal_select_310 = signal_mux_276[9:3];
    assign signal_eq_327 = signal_select_310 == signal_const_36;
    assign signal_not_72 = ~ signal_eq_327;
    assign signal_eq_328 = signal_select_311 == signal_const_22;
    assign signal_select_311 = signal_mux_276[12:10];
    assign signal_eq_329 = signal_select_311 == signal_const_21;
    assign signal_or_51 = signal_eq_329 | signal_eq_328;
    assign signal_or_52 = signal_or_51 | signal_not_72;
    assign signal_select_312 = signal_mux_276[9:6];
    assign signal_eq_330 = signal_select_312 == signal_const_39;
    assign signal_not_73 = ~ signal_eq_330;
    assign signal_eq_331 = signal_select_313 == signal_const_24;
    assign signal_eq_332 = signal_select_313 == signal_const_23;
    assign signal_or_53 = signal_eq_332 | signal_eq_331;
    assign signal_not_74 = ~ signal_or_53;
    assign signal_and_312 = signal_not_74 & signal_not_73;
    assign signal_select_313 = signal_mux_276[12:10];
    assign signal_eq_333 = signal_select_313 == signal_const_25;
    assign signal_or_54 = signal_eq_333 | signal_and_312;
    assign signal_select_314 = signal_mux_276[3:3];
    assign signal_select_315 = signal_mux_276[2:2];
    assign signal_and_313 = signal_select_315 & signal_select_314;
    assign signal_select_316 = signal_mux_276[9:4];
    assign signal_eq_334 = signal_select_316 == signal_const_43;
    assign signal_not_75 = ~ signal_eq_334;
    assign signal_or_55 = signal_not_75 | signal_and_313;
    assign signal_select_317 = signal_mux_276[9:3];
    assign signal_eq_335 = signal_select_317 == signal_const_36;
    assign signal_not_76 = ~ signal_eq_335;
    assign signal_select_318 = signal_mux_276[9:3];
    assign signal_eq_336 = signal_select_318 == signal_const_36;
    assign signal_not_77 = ~ signal_eq_336;
    assign signal_select_319 = signal_mux_276[9:8];
    assign signal_eq_337 = signal_select_319 == signal_const_4;
    assign signal_not_78 = ~ signal_eq_337;
    assign signal_eq_338 = signal_select_320 == signal_const_20;
    assign signal_eq_339 = signal_select_320 == signal_const_19;
    assign signal_eq_340 = signal_select_320 == signal_const_16;
    assign signal_or_56 = signal_eq_340 | signal_eq_339;
    assign signal_or_57 = signal_or_56 | signal_eq_338;
    assign signal_and_314 = signal_or_57 & signal_not_78;
    assign signal_eq_341 = signal_select_320 == signal_const_25;
    assign signal_select_320 = signal_mux_276[12:10];
    assign signal_eq_342 = signal_select_320 == signal_const_24;
    assign signal_or_58 = signal_eq_342 | signal_eq_341;
    assign signal_or_59 = signal_or_58 | signal_and_314;
    assign signal_eq_343 = host_word_addr == signal_const_52;
    assign signal_and_315 = signal_and_449 & signal_eq_343;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_150 <= signal_const_116;
        else
            if (signal_and_315)
                signal_reg_150 <= signal_cat_54;
    end
    assign signal_eq_344 = host_word_addr == signal_const_53;
    assign signal_and_316 = signal_and_449 & signal_eq_344;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_151 <= signal_const_116;
        else
            if (signal_and_316)
                signal_reg_151 <= signal_cat_54;
    end
    assign signal_eq_345 = host_word_addr == signal_const_54;
    assign signal_and_317 = signal_and_449 & signal_eq_345;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_152 <= signal_const_116;
        else
            if (signal_and_317)
                signal_reg_152 <= signal_cat_54;
    end
    assign signal_eq_346 = host_word_addr == signal_const_55;
    assign signal_and_318 = signal_and_449 & signal_eq_346;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_153 <= signal_const_116;
        else
            if (signal_and_318)
                signal_reg_153 <= signal_cat_54;
    end
    assign signal_eq_347 = host_word_addr == signal_const_56;
    assign signal_and_319 = signal_and_449 & signal_eq_347;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_154 <= signal_const_116;
        else
            if (signal_and_319)
                signal_reg_154 <= signal_cat_54;
    end
    assign signal_eq_348 = host_word_addr == signal_const_57;
    assign signal_and_320 = signal_and_449 & signal_eq_348;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_155 <= signal_const_116;
        else
            if (signal_and_320)
                signal_reg_155 <= signal_cat_54;
    end
    assign signal_eq_349 = host_word_addr == signal_const_58;
    assign signal_and_321 = signal_and_449 & signal_eq_349;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_156 <= signal_const_116;
        else
            if (signal_and_321)
                signal_reg_156 <= signal_cat_54;
    end
    assign signal_eq_350 = host_word_addr == signal_const_59;
    assign signal_and_322 = signal_and_449 & signal_eq_350;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_157 <= signal_const_116;
        else
            if (signal_and_322)
                signal_reg_157 <= signal_cat_54;
    end
    assign signal_eq_351 = host_word_addr == signal_const_60;
    assign signal_and_323 = signal_and_449 & signal_eq_351;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_158 <= signal_const_116;
        else
            if (signal_and_323)
                signal_reg_158 <= signal_cat_54;
    end
    assign signal_eq_352 = host_word_addr == signal_const_61;
    assign signal_and_324 = signal_and_449 & signal_eq_352;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_159 <= signal_const_116;
        else
            if (signal_and_324)
                signal_reg_159 <= signal_cat_54;
    end
    assign signal_eq_353 = host_word_addr == signal_const_62;
    assign signal_and_325 = signal_and_449 & signal_eq_353;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_160 <= signal_const_116;
        else
            if (signal_and_325)
                signal_reg_160 <= signal_cat_54;
    end
    assign signal_eq_354 = host_word_addr == signal_const_63;
    assign signal_and_326 = signal_and_449 & signal_eq_354;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_161 <= signal_const_116;
        else
            if (signal_and_326)
                signal_reg_161 <= signal_cat_54;
    end
    assign signal_eq_355 = host_word_addr == signal_const_64;
    assign signal_and_327 = signal_and_449 & signal_eq_355;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_162 <= signal_const_116;
        else
            if (signal_and_327)
                signal_reg_162 <= signal_cat_54;
    end
    assign signal_eq_356 = host_word_addr == signal_const_65;
    assign signal_and_328 = signal_and_449 & signal_eq_356;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_163 <= signal_const_116;
        else
            if (signal_and_328)
                signal_reg_163 <= signal_cat_54;
    end
    assign signal_eq_357 = host_word_addr == signal_const_66;
    assign signal_and_329 = signal_and_449 & signal_eq_357;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_164 <= signal_const_116;
        else
            if (signal_and_329)
                signal_reg_164 <= signal_cat_54;
    end
    assign signal_eq_358 = host_word_addr == signal_const_67;
    assign signal_and_330 = signal_and_449 & signal_eq_358;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_165 <= signal_const_116;
        else
            if (signal_and_330)
                signal_reg_165 <= signal_cat_54;
    end
    assign signal_eq_359 = host_word_addr == signal_const_68;
    assign signal_and_331 = signal_and_449 & signal_eq_359;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_166 <= signal_const_116;
        else
            if (signal_and_331)
                signal_reg_166 <= signal_cat_54;
    end
    assign signal_eq_360 = host_word_addr == signal_const_69;
    assign signal_and_332 = signal_and_449 & signal_eq_360;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_167 <= signal_const_116;
        else
            if (signal_and_332)
                signal_reg_167 <= signal_cat_54;
    end
    assign signal_eq_361 = host_word_addr == signal_const_70;
    assign signal_and_333 = signal_and_449 & signal_eq_361;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_168 <= signal_const_116;
        else
            if (signal_and_333)
                signal_reg_168 <= signal_cat_54;
    end
    assign signal_eq_362 = host_word_addr == signal_const_71;
    assign signal_and_334 = signal_and_449 & signal_eq_362;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_169 <= signal_const_116;
        else
            if (signal_and_334)
                signal_reg_169 <= signal_cat_54;
    end
    assign signal_eq_363 = host_word_addr == signal_const_72;
    assign signal_and_335 = signal_and_449 & signal_eq_363;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_170 <= signal_const_116;
        else
            if (signal_and_335)
                signal_reg_170 <= signal_cat_54;
    end
    assign signal_eq_364 = host_word_addr == signal_const_73;
    assign signal_and_336 = signal_and_449 & signal_eq_364;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_171 <= signal_const_116;
        else
            if (signal_and_336)
                signal_reg_171 <= signal_cat_54;
    end
    assign signal_eq_365 = host_word_addr == signal_const_74;
    assign signal_and_337 = signal_and_449 & signal_eq_365;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_172 <= signal_const_116;
        else
            if (signal_and_337)
                signal_reg_172 <= signal_cat_54;
    end
    assign signal_eq_366 = host_word_addr == signal_const_75;
    assign signal_and_338 = signal_and_449 & signal_eq_366;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_173 <= signal_const_116;
        else
            if (signal_and_338)
                signal_reg_173 <= signal_cat_54;
    end
    assign signal_eq_367 = host_word_addr == signal_const_76;
    assign signal_and_339 = signal_and_449 & signal_eq_367;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_174 <= signal_const_116;
        else
            if (signal_and_339)
                signal_reg_174 <= signal_cat_54;
    end
    assign signal_eq_368 = host_word_addr == signal_const_77;
    assign signal_and_340 = signal_and_449 & signal_eq_368;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_175 <= signal_const_116;
        else
            if (signal_and_340)
                signal_reg_175 <= signal_cat_54;
    end
    assign signal_eq_369 = host_word_addr == signal_const_78;
    assign signal_and_341 = signal_and_449 & signal_eq_369;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_176 <= signal_const_116;
        else
            if (signal_and_341)
                signal_reg_176 <= signal_cat_54;
    end
    assign signal_eq_370 = host_word_addr == signal_const_79;
    assign signal_and_342 = signal_and_449 & signal_eq_370;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_177 <= signal_const_116;
        else
            if (signal_and_342)
                signal_reg_177 <= signal_cat_54;
    end
    assign signal_eq_371 = host_word_addr == signal_const_80;
    assign signal_and_343 = signal_and_449 & signal_eq_371;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_178 <= signal_const_116;
        else
            if (signal_and_343)
                signal_reg_178 <= signal_cat_54;
    end
    assign signal_eq_372 = host_word_addr == signal_const_81;
    assign signal_and_344 = signal_and_449 & signal_eq_372;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_179 <= signal_const_116;
        else
            if (signal_and_344)
                signal_reg_179 <= signal_cat_54;
    end
    assign signal_eq_373 = host_word_addr == signal_const_82;
    assign signal_and_345 = signal_and_449 & signal_eq_373;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_180 <= signal_const_116;
        else
            if (signal_and_345)
                signal_reg_180 <= signal_cat_54;
    end
    assign signal_eq_374 = host_word_addr == signal_const_83;
    assign signal_and_346 = signal_and_449 & signal_eq_374;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_181 <= signal_const_116;
        else
            if (signal_and_346)
                signal_reg_181 <= signal_cat_54;
    end
    assign signal_eq_375 = host_word_addr == signal_const_84;
    assign signal_and_347 = signal_and_449 & signal_eq_375;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_182 <= signal_const_116;
        else
            if (signal_and_347)
                signal_reg_182 <= signal_cat_54;
    end
    assign signal_eq_376 = host_word_addr == signal_const_85;
    assign signal_and_348 = signal_and_449 & signal_eq_376;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_183 <= signal_const_116;
        else
            if (signal_and_348)
                signal_reg_183 <= signal_cat_54;
    end
    assign signal_eq_377 = host_word_addr == signal_const_86;
    assign signal_and_349 = signal_and_449 & signal_eq_377;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_184 <= signal_const_116;
        else
            if (signal_and_349)
                signal_reg_184 <= signal_cat_54;
    end
    assign signal_eq_378 = host_word_addr == signal_const_87;
    assign signal_and_350 = signal_and_449 & signal_eq_378;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_185 <= signal_const_116;
        else
            if (signal_and_350)
                signal_reg_185 <= signal_cat_54;
    end
    assign signal_eq_379 = host_word_addr == signal_const_88;
    assign signal_and_351 = signal_and_449 & signal_eq_379;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_186 <= signal_const_116;
        else
            if (signal_and_351)
                signal_reg_186 <= signal_cat_54;
    end
    assign signal_eq_380 = host_word_addr == signal_const_89;
    assign signal_and_352 = signal_and_449 & signal_eq_380;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_187 <= signal_const_116;
        else
            if (signal_and_352)
                signal_reg_187 <= signal_cat_54;
    end
    assign signal_eq_381 = host_word_addr == signal_const_90;
    assign signal_and_353 = signal_and_449 & signal_eq_381;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_188 <= signal_const_116;
        else
            if (signal_and_353)
                signal_reg_188 <= signal_cat_54;
    end
    assign signal_eq_382 = host_word_addr == signal_const_91;
    assign signal_and_354 = signal_and_449 & signal_eq_382;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_189 <= signal_const_116;
        else
            if (signal_and_354)
                signal_reg_189 <= signal_cat_54;
    end
    assign signal_eq_383 = host_word_addr == signal_const_92;
    assign signal_and_355 = signal_and_449 & signal_eq_383;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_190 <= signal_const_116;
        else
            if (signal_and_355)
                signal_reg_190 <= signal_cat_54;
    end
    assign signal_eq_384 = host_word_addr == signal_const_93;
    assign signal_and_356 = signal_and_449 & signal_eq_384;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_191 <= signal_const_116;
        else
            if (signal_and_356)
                signal_reg_191 <= signal_cat_54;
    end
    assign signal_eq_385 = host_word_addr == signal_const_94;
    assign signal_and_357 = signal_and_449 & signal_eq_385;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_192 <= signal_const_116;
        else
            if (signal_and_357)
                signal_reg_192 <= signal_cat_54;
    end
    assign signal_eq_386 = host_word_addr == signal_const_95;
    assign signal_and_358 = signal_and_449 & signal_eq_386;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_193 <= signal_const_116;
        else
            if (signal_and_358)
                signal_reg_193 <= signal_cat_54;
    end
    assign signal_eq_387 = host_word_addr == signal_const_96;
    assign signal_and_359 = signal_and_449 & signal_eq_387;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_194 <= signal_const_116;
        else
            if (signal_and_359)
                signal_reg_194 <= signal_cat_54;
    end
    assign signal_eq_388 = host_word_addr == signal_const_97;
    assign signal_and_360 = signal_and_449 & signal_eq_388;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_195 <= signal_const_116;
        else
            if (signal_and_360)
                signal_reg_195 <= signal_cat_54;
    end
    assign signal_eq_389 = host_word_addr == signal_const_98;
    assign signal_and_361 = signal_and_449 & signal_eq_389;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_196 <= signal_const_116;
        else
            if (signal_and_361)
                signal_reg_196 <= signal_cat_54;
    end
    assign signal_eq_390 = host_word_addr == signal_const_99;
    assign signal_and_362 = signal_and_449 & signal_eq_390;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_197 <= signal_const_116;
        else
            if (signal_and_362)
                signal_reg_197 <= signal_cat_54;
    end
    assign signal_eq_391 = host_word_addr == signal_const_100;
    assign signal_and_363 = signal_and_449 & signal_eq_391;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_198 <= signal_const_116;
        else
            if (signal_and_363)
                signal_reg_198 <= signal_cat_54;
    end
    assign signal_eq_392 = host_word_addr == signal_const_101;
    assign signal_and_364 = signal_and_449 & signal_eq_392;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_199 <= signal_const_116;
        else
            if (signal_and_364)
                signal_reg_199 <= signal_cat_54;
    end
    assign signal_eq_393 = host_word_addr == signal_const_102;
    assign signal_and_365 = signal_and_449 & signal_eq_393;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_200 <= signal_const_116;
        else
            if (signal_and_365)
                signal_reg_200 <= signal_cat_54;
    end
    assign signal_eq_394 = host_word_addr == signal_const_103;
    assign signal_and_366 = signal_and_449 & signal_eq_394;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_201 <= signal_const_116;
        else
            if (signal_and_366)
                signal_reg_201 <= signal_cat_54;
    end
    assign signal_eq_395 = host_word_addr == signal_const_104;
    assign signal_and_367 = signal_and_449 & signal_eq_395;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_202 <= signal_const_116;
        else
            if (signal_and_367)
                signal_reg_202 <= signal_cat_54;
    end
    assign signal_eq_396 = host_word_addr == signal_const_105;
    assign signal_and_368 = signal_and_449 & signal_eq_396;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_203 <= signal_const_116;
        else
            if (signal_and_368)
                signal_reg_203 <= signal_cat_54;
    end
    assign signal_eq_397 = host_word_addr == signal_const_106;
    assign signal_and_369 = signal_and_449 & signal_eq_397;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_204 <= signal_const_116;
        else
            if (signal_and_369)
                signal_reg_204 <= signal_cat_54;
    end
    assign signal_eq_398 = host_word_addr == signal_const_107;
    assign signal_and_370 = signal_and_449 & signal_eq_398;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_205 <= signal_const_116;
        else
            if (signal_and_370)
                signal_reg_205 <= signal_cat_54;
    end
    assign signal_eq_399 = host_word_addr == signal_const_108;
    assign signal_and_371 = signal_and_449 & signal_eq_399;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_206 <= signal_const_116;
        else
            if (signal_and_371)
                signal_reg_206 <= signal_cat_54;
    end
    assign signal_eq_400 = host_word_addr == signal_const_109;
    assign signal_and_372 = signal_and_449 & signal_eq_400;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_207 <= signal_const_116;
        else
            if (signal_and_372)
                signal_reg_207 <= signal_cat_54;
    end
    assign signal_eq_401 = host_word_addr == signal_const_110;
    assign signal_and_373 = signal_and_449 & signal_eq_401;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_208 <= signal_const_116;
        else
            if (signal_and_373)
                signal_reg_208 <= signal_cat_54;
    end
    assign signal_eq_402 = host_word_addr == signal_const_111;
    assign signal_and_374 = signal_and_449 & signal_eq_402;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_209 <= signal_const_116;
        else
            if (signal_and_374)
                signal_reg_209 <= signal_cat_54;
    end
    assign signal_eq_403 = host_word_addr == signal_const_112;
    assign signal_and_375 = signal_and_449 & signal_eq_403;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_210 <= signal_const_116;
        else
            if (signal_and_375)
                signal_reg_210 <= signal_cat_54;
    end
    assign signal_eq_404 = host_word_addr == signal_const_113;
    assign signal_and_376 = signal_and_449 & signal_eq_404;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_211 <= signal_const_116;
        else
            if (signal_and_376)
                signal_reg_211 <= signal_cat_54;
    end
    assign signal_eq_405 = host_word_addr == signal_const_114;
    assign signal_and_377 = signal_and_449 & signal_eq_405;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_212 <= signal_const_116;
        else
            if (signal_and_377)
                signal_reg_212 <= signal_cat_54;
    end
    assign signal_eq_406 = host_word_addr == signal_const_43;
    assign signal_and_378 = signal_and_449 & signal_eq_406;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_213 <= signal_const_116;
        else
            if (signal_and_378)
                signal_reg_213 <= signal_cat_54;
    end
    assign signal_select_321 = signal_mux_276[5:0];
    assign signal_not_79 = ~ signal_mux_261;
    assign signal_and_379 = signal_mux_215 & signal_not_79;
    assign signal_select_322 = signal_mux_214[7:7];
    assign signal_select_323 = signal_mux_214[6:6];
    assign signal_select_324 = signal_mux_214[5:5];
    assign signal_select_325 = signal_mux_214[4:4];
    assign signal_select_326 = signal_mux_214[3:3];
    assign signal_select_327 = signal_mux_214[2:2];
    assign signal_select_328 = signal_mux_214[1:1];
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_214 <= signal_const;
        else
            signal_reg_214 <= signal_and_577;
    end
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_215 <= signal_const;
        else
            signal_reg_215 <= signal_reg_298;
    end
    assign signal_eq_407 = signal_select_376 == signal_const_120;
    assign signal_mux_214 = signal_eq_407 ? signal_reg_214 : signal_reg_215;
    assign signal_select_329 = signal_mux_214[0:0];
    always @* begin
        case (signal_select_383)
        0:
            signal_mux_215 <= signal_select_329;
        1:
            signal_mux_215 <= signal_select_328;
        2:
            signal_mux_215 <= signal_select_327;
        3:
            signal_mux_215 <= signal_select_326;
        4:
            signal_mux_215 <= signal_select_325;
        5:
            signal_mux_215 <= signal_select_324;
        6:
            signal_mux_215 <= signal_select_323;
        default:
            signal_mux_215 <= signal_select_322;
        endcase
    end
    assign signal_not_80 = ~ signal_mux_215;
    assign signal_and_380 = signal_not_80 & signal_mux_261;
    assign signal_not_81 = ~ signal_mux_261;
    assign signal_select_330 = signal_mux_276[1:0];
    always @* begin
        case (signal_select_330)
        0:
            signal_mux_216 <= signal_not_81;
        1:
            signal_mux_216 <= signal_mux_261;
        2:
            signal_mux_216 <= signal_and_380;
        default:
            signal_mux_216 <= signal_and_379;
        endcase
    end
    assign signal_not_82 = ~ signal_mux_216;
    assign signal_eq_408 = signal_select_384 == signal_const_19;
    assign signal_and_381 = signal_eq_408 & signal_not_82;
    assign signal_or_60 = signal_and_440 | signal_and_381;
    assign signal_mux_217 = signal_or_60 ? signal_reg_222 : signal_add_2;
    assign signal_eq_409 = signal_select_383 == signal_const_24;
    assign signal_and_382 = signal_eq_460 & signal_eq_409;
    assign signal_and_383 = signal_and_382 & signal_mux_219;
    assign signal_select_331 = signal_mux_218[7:7];
    assign signal_select_332 = signal_mux_218[6:6];
    assign signal_select_333 = signal_mux_218[5:5];
    assign signal_select_334 = signal_mux_218[4:4];
    assign signal_select_335 = signal_mux_218[3:3];
    assign signal_select_336 = signal_mux_218[2:2];
    assign signal_select_337 = signal_mux_218[1:1];
    assign signal_select_338 = signal_mux_276[9:9];
    assign signal_eq_410 = signal_select_338 == signal_const_120;
    assign signal_mux_218 = signal_eq_410 ? signal_and_577 : signal_reg_298;
    assign signal_select_339 = signal_mux_218[0:0];
    assign signal_select_340 = signal_mux_276[8:6];
    always @* begin
        case (signal_select_340)
        0:
            signal_mux_219 <= signal_select_339;
        1:
            signal_mux_219 <= signal_select_337;
        2:
            signal_mux_219 <= signal_select_336;
        3:
            signal_mux_219 <= signal_select_335;
        4:
            signal_mux_219 <= signal_select_334;
        5:
            signal_mux_219 <= signal_select_333;
        6:
            signal_mux_219 <= signal_select_332;
        default:
            signal_mux_219 <= signal_select_331;
        endcase
    end
    assign signal_not_83 = ~ signal_mux_219;
    assign signal_eq_411 = signal_select_383 == signal_const_23;
    assign signal_and_384 = signal_eq_460 & signal_eq_411;
    assign signal_and_385 = signal_and_384 & signal_not_83;
    assign signal_eq_412 = signal_sub_4 == signal_const;
    assign signal_not_84 = ~ signal_eq_412;
    assign signal_and_386 = signal_and_409 & signal_not_91;
    assign signal_and_387 = signal_and_386 & signal_not_84;
    assign signal_eq_413 = signal_reg_218 == signal_const;
    assign signal_eq_414 = signal_select_383 == signal_const_21;
    assign signal_and_388 = signal_eq_460 & signal_eq_414;
    assign signal_and_389 = signal_and_388 & signal_eq_413;
    assign signal_eq_415 = signal_reg_219 == signal_const;
    assign signal_eq_416 = signal_select_383 == signal_const_20;
    assign signal_and_390 = signal_eq_460 & signal_eq_416;
    assign signal_and_391 = signal_and_390 & signal_eq_415;
    assign signal_xor_7 = signal_reg_216 ^ signal_select_361;
    assign signal_not_85 = ~ signal_select_361;
    assign signal_and_392 = signal_reg_216 & signal_not_85;
    assign signal_or_61 = signal_reg_216 | signal_select_361;
    always @* begin
        case (signal_select_349)
        0:
            signal_mux_220 <= signal_select_361;
        1:
            signal_mux_220 <= signal_or_61;
        2:
            signal_mux_220 <= signal_and_392;
        default:
            signal_mux_220 <= signal_xor_7;
        endcase
    end
    assign signal_select_341 = signal_reg_216[0:0];
    assign signal_eq_417 = signal_select_383 == signal_const_16;
    assign signal_mux_221 = signal_eq_417 ? signal_not_86 : signal_select_341;
    assign signal_select_342 = signal_reg_216[1:1];
    assign signal_eq_418 = signal_select_383 == signal_const_19;
    assign signal_mux_222 = signal_eq_418 ? signal_not_86 : signal_select_342;
    assign signal_select_343 = signal_reg_216[2:2];
    assign signal_eq_419 = signal_select_383 == signal_const_20;
    assign signal_mux_223 = signal_eq_419 ? signal_not_86 : signal_select_343;
    assign signal_select_344 = signal_reg_216[3:3];
    assign signal_eq_420 = signal_select_383 == signal_const_21;
    assign signal_mux_224 = signal_eq_420 ? signal_not_86 : signal_select_344;
    assign signal_select_345 = signal_reg_216[4:4];
    assign signal_eq_421 = signal_select_383 == signal_const_22;
    assign signal_mux_225 = signal_eq_421 ? signal_not_86 : signal_select_345;
    assign signal_select_346 = signal_reg_216[5:5];
    assign signal_eq_422 = signal_select_383 == signal_const_23;
    assign signal_mux_226 = signal_eq_422 ? signal_not_86 : signal_select_346;
    assign signal_select_347 = signal_reg_216[6:6];
    assign signal_eq_423 = signal_select_383 == signal_const_24;
    assign signal_mux_227 = signal_eq_423 ? signal_not_86 : signal_select_347;
    assign signal_not_86 = ~ signal_mux_243;
    assign signal_select_348 = signal_reg_216[7:7];
    assign signal_eq_424 = signal_select_383 == signal_const_25;
    assign signal_mux_228 = signal_eq_424 ? signal_not_86 : signal_select_348;
    assign signal_cat_31 = { signal_mux_228,
                             signal_mux_227,
                             signal_mux_226,
                             signal_mux_225,
                             signal_mux_224,
                             signal_mux_223,
                             signal_mux_222,
                             signal_mux_221 };
    assign signal_and_393 = signal_and_401 & signal_select_360;
    assign signal_and_394 = signal_and_452 & signal_and_393;
    assign signal_mux_229 = signal_and_394 ? signal_cat_31 : signal_reg_216;
    assign signal_eq_425 = signal_select_383 == signal_const_24;
    assign signal_and_395 = signal_eq_453 & signal_eq_425;
    assign signal_and_396 = signal_and_452 & signal_and_395;
    assign signal_mux_230 = signal_and_396 ? signal_mux_259 : signal_mux_229;
    assign signal_eq_426 = signal_select_383 == signal_const_22;
    assign signal_and_397 = signal_eq_455 & signal_eq_426;
    assign signal_and_398 = signal_and_452 & signal_and_397;
    assign signal_mux_231 = signal_and_398 ? signal_mux_220 : signal_mux_230;
    assign signal_eq_427 = host_state_sel == signal_const_22;
    assign signal_and_399 = signal_and_454 & signal_eq_427;
    assign signal_mux_232 = signal_and_399 ? host_data_low : signal_mux_231;
    assign signal_wire_54 = signal_mux_232;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_216 <= signal_const;
        else
            signal_reg_216 <= signal_wire_54;
    end
    assign signal_xor_8 = signal_reg_217 ^ signal_select_361;
    assign signal_not_87 = ~ signal_select_361;
    assign signal_and_400 = signal_reg_217 & signal_not_87;
    assign signal_or_62 = signal_reg_217 | signal_select_361;
    assign signal_select_349 = signal_mux_276[9:8];
    always @* begin
        case (signal_select_349)
        0:
            signal_mux_233 <= signal_select_361;
        1:
            signal_mux_233 <= signal_or_62;
        2:
            signal_mux_233 <= signal_and_400;
        default:
            signal_mux_233 <= signal_xor_8;
        endcase
    end
    assign signal_select_350 = signal_reg_217[0:0];
    assign signal_eq_428 = signal_select_383 == signal_const_16;
    assign signal_mux_234 = signal_eq_428 ? signal_mux_243 : signal_select_350;
    assign signal_select_351 = signal_reg_217[1:1];
    assign signal_eq_429 = signal_select_383 == signal_const_19;
    assign signal_mux_235 = signal_eq_429 ? signal_mux_243 : signal_select_351;
    assign signal_select_352 = signal_reg_217[2:2];
    assign signal_eq_430 = signal_select_383 == signal_const_20;
    assign signal_mux_236 = signal_eq_430 ? signal_mux_243 : signal_select_352;
    assign signal_select_353 = signal_reg_217[3:3];
    assign signal_eq_431 = signal_select_383 == signal_const_21;
    assign signal_mux_237 = signal_eq_431 ? signal_mux_243 : signal_select_353;
    assign signal_select_354 = signal_reg_217[4:4];
    assign signal_eq_432 = signal_select_383 == signal_const_22;
    assign signal_mux_238 = signal_eq_432 ? signal_mux_243 : signal_select_354;
    assign signal_select_355 = signal_reg_217[5:5];
    assign signal_eq_433 = signal_select_383 == signal_const_23;
    assign signal_mux_239 = signal_eq_433 ? signal_mux_243 : signal_select_355;
    assign signal_select_356 = signal_reg_217[6:6];
    assign signal_eq_434 = signal_select_383 == signal_const_24;
    assign signal_mux_240 = signal_eq_434 ? signal_mux_243 : signal_select_356;
    assign signal_select_357 = signal_reg_217[7:7];
    assign signal_eq_435 = signal_select_383 == signal_const_25;
    assign signal_mux_241 = signal_eq_435 ? signal_mux_243 : signal_select_357;
    assign signal_cat_32 = { signal_mux_241,
                             signal_mux_240,
                             signal_mux_239,
                             signal_mux_238,
                             signal_mux_237,
                             signal_mux_236,
                             signal_mux_235,
                             signal_mux_234 };
    assign signal_select_358 = signal_mux_242[7:7];
    assign signal_mux_242 = signal_eq_450 ? signal_reg_219 : signal_reg_220;
    assign signal_select_359 = signal_mux_242[0:0];
    assign signal_mux_243 = signal_eq_448 ? signal_select_358 : signal_select_359;
    assign signal_not_88 = ~ signal_mux_243;
    assign signal_select_360 = signal_mux_276[3:3];
    assign signal_not_89 = ~ signal_select_360;
    assign signal_or_63 = signal_not_89 | signal_not_88;
    assign signal_not_90 = ~ signal_select_376;
    assign signal_and_401 = signal_eq_449 & signal_not_90;
    assign signal_and_402 = signal_and_401 & signal_or_63;
    assign signal_and_403 = signal_and_452 & signal_and_402;
    assign signal_mux_244 = signal_and_403 ? signal_cat_32 : signal_reg_217;
    assign signal_eq_436 = signal_select_383 == signal_const_23;
    assign signal_and_404 = signal_eq_453 & signal_eq_436;
    assign signal_and_405 = signal_and_452 & signal_and_404;
    assign signal_mux_245 = signal_and_405 ? signal_mux_259 : signal_mux_244;
    assign signal_eq_437 = signal_select_383 == signal_const_21;
    assign signal_and_406 = signal_eq_455 & signal_eq_437;
    assign signal_and_407 = signal_and_452 & signal_and_406;
    assign signal_mux_246 = signal_and_407 ? signal_mux_233 : signal_mux_245;
    assign signal_eq_438 = host_state_sel == signal_const_21;
    assign signal_and_408 = signal_and_454 & signal_eq_438;
    assign signal_mux_247 = signal_and_408 ? host_data_low : signal_mux_246;
    assign signal_wire_55 = signal_mux_247;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_217 <= signal_const;
        else
            signal_reg_217 <= signal_wire_55;
    end
    assign signal_sub_4 = signal_reg_218 - signal_const_157;
    assign signal_eq_439 = signal_reg_218 == signal_const;
    assign signal_not_91 = ~ signal_eq_439;
    assign signal_eq_440 = signal_select_383 == signal_const_22;
    assign signal_and_409 = signal_eq_460 & signal_eq_440;
    assign signal_and_410 = signal_and_452 & signal_and_409;
    assign signal_and_411 = signal_and_410 & signal_not_91;
    assign signal_mux_248 = signal_and_411 ? signal_sub_4 : signal_reg_218;
    assign signal_eq_441 = signal_select_383 == signal_const_20;
    assign signal_and_412 = signal_eq_453 & signal_eq_441;
    assign signal_and_413 = signal_and_452 & signal_and_412;
    assign signal_mux_249 = signal_and_413 ? signal_mux_259 : signal_mux_248;
    assign signal_eq_442 = signal_select_383 == signal_const_20;
    assign signal_and_414 = signal_eq_455 & signal_eq_442;
    assign signal_and_415 = signal_and_452 & signal_and_414;
    assign signal_mux_250 = signal_and_415 ? signal_select_361 : signal_mux_249;
    assign signal_eq_443 = host_state_sel == signal_const_20;
    assign signal_and_416 = signal_and_454 & signal_eq_443;
    assign signal_mux_251 = signal_and_416 ? host_data_low : signal_mux_250;
    assign signal_wire_56 = signal_mux_251;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_218 <= signal_const;
        else
            signal_reg_218 <= signal_wire_56;
    end
    assign signal_select_361 = signal_mux_276[7:0];
    assign signal_select_362 = signal_reg_219[6:0];
    assign signal_cat_33 = { signal_select_362,
                             signal_mux_261 };
    assign signal_select_363 = signal_reg_219[7:1];
    assign signal_cat_34 = { signal_mux_261,
                             signal_select_363 };
    assign signal_mux_252 = signal_eq_448 ? signal_cat_33 : signal_cat_34;
    assign signal_select_364 = signal_reg_219[6:0];
    assign signal_cat_35 = { signal_select_364,
                             gnd };
    assign signal_select_365 = signal_reg_219[7:1];
    assign signal_cat_36 = { gnd,
                             signal_select_365 };
    assign signal_mux_253 = signal_eq_448 ? signal_cat_35 : signal_cat_36;
    assign signal_and_417 = signal_eq_449 & signal_eq_450;
    assign signal_and_418 = signal_and_452 & signal_and_417;
    assign signal_mux_254 = signal_and_418 ? signal_mux_253 : signal_reg_219;
    assign signal_and_419 = signal_eq_451 & signal_eq_450;
    assign signal_and_420 = signal_and_452 & signal_and_419;
    assign signal_mux_255 = signal_and_420 ? signal_mux_252 : signal_mux_254;
    assign signal_eq_444 = signal_select_383 == signal_const_19;
    assign signal_and_421 = signal_eq_453 & signal_eq_444;
    assign signal_and_422 = signal_and_452 & signal_and_421;
    assign signal_mux_256 = signal_and_422 ? signal_mux_259 : signal_mux_255;
    assign signal_eq_445 = signal_select_383 == signal_const_19;
    assign signal_and_423 = signal_eq_455 & signal_eq_445;
    assign signal_and_424 = signal_and_452 & signal_and_423;
    assign signal_mux_257 = signal_and_424 ? signal_select_361 : signal_mux_256;
    assign signal_eq_446 = host_state_sel == signal_const_19;
    assign signal_and_425 = signal_and_454 & signal_eq_446;
    assign signal_mux_258 = signal_and_425 ? host_data_low : signal_mux_257;
    assign signal_wire_57 = signal_mux_258;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_219 <= signal_const;
        else
            signal_reg_219 <= signal_wire_57;
    end
    assign signal_select_366 = signal_mux_276[2:0];
    always @* begin
        case (signal_select_366)
        0:
            signal_mux_259 <= signal_reg_220;
        1:
            signal_mux_259 <= signal_reg_219;
        2:
            signal_mux_259 <= signal_reg_218;
        3:
            signal_mux_259 <= signal_and_577;
        4:
            signal_mux_259 <= signal_reg_298;
        5:
            signal_mux_259 <= signal_reg_217;
        6:
            signal_mux_259 <= signal_reg_216;
        default:
            signal_mux_259 <= signal_reg_224;
        endcase
    end
    assign signal_select_367 = signal_reg_220[6:0];
    assign signal_cat_37 = { signal_select_367,
                             signal_mux_261 };
    assign signal_select_368 = signal_reg_220[7:1];
    assign signal_select_369 = signal_mux_260[7:7];
    assign signal_select_370 = signal_mux_260[6:6];
    assign signal_select_371 = signal_mux_260[5:5];
    assign signal_select_372 = signal_mux_260[4:4];
    assign signal_select_373 = signal_mux_260[3:3];
    assign signal_select_374 = signal_mux_260[2:2];
    assign signal_select_375 = signal_mux_260[1:1];
    assign signal_select_376 = signal_mux_276[2:2];
    assign signal_eq_447 = signal_select_376 == signal_const_120;
    assign signal_mux_260 = signal_eq_447 ? signal_and_577 : signal_reg_298;
    assign signal_select_377 = signal_mux_260[0:0];
    always @* begin
        case (signal_select_383)
        0:
            signal_mux_261 <= signal_select_377;
        1:
            signal_mux_261 <= signal_select_375;
        2:
            signal_mux_261 <= signal_select_374;
        3:
            signal_mux_261 <= signal_select_373;
        4:
            signal_mux_261 <= signal_select_372;
        5:
            signal_mux_261 <= signal_select_371;
        6:
            signal_mux_261 <= signal_select_370;
        default:
            signal_mux_261 <= signal_select_369;
        endcase
    end
    assign signal_cat_38 = { signal_mux_261,
                             signal_select_368 };
    assign signal_mux_262 = signal_eq_448 ? signal_cat_37 : signal_cat_38;
    assign signal_select_378 = signal_reg_220[6:0];
    assign signal_cat_39 = { signal_select_378,
                             gnd };
    assign signal_select_379 = signal_reg_220[7:1];
    assign signal_cat_40 = { gnd,
                             signal_select_379 };
    assign signal_select_380 = signal_mux_276[1:1];
    assign signal_eq_448 = signal_select_380 == signal_const_120;
    assign signal_mux_263 = signal_eq_448 ? signal_cat_39 : signal_cat_40;
    assign signal_not_92 = ~ signal_eq_450;
    assign signal_eq_449 = signal_select_384 == signal_const_21;
    assign signal_and_426 = signal_eq_449 & signal_not_92;
    assign signal_and_427 = signal_and_452 & signal_and_426;
    assign signal_mux_264 = signal_and_427 ? signal_mux_263 : signal_reg_220;
    assign signal_select_381 = signal_mux_276[0:0];
    assign signal_eq_450 = signal_select_381 == signal_const_120;
    assign signal_not_93 = ~ signal_eq_450;
    assign signal_eq_451 = signal_select_384 == signal_const_20;
    assign signal_and_428 = signal_eq_451 & signal_not_93;
    assign signal_and_429 = signal_and_452 & signal_and_428;
    assign signal_mux_265 = signal_and_429 ? signal_mux_262 : signal_mux_264;
    assign signal_eq_452 = signal_select_383 == signal_const_16;
    assign signal_eq_453 = signal_select_384 == signal_const_23;
    assign signal_and_430 = signal_eq_453 & signal_eq_452;
    assign signal_and_431 = signal_and_452 & signal_and_430;
    assign signal_mux_266 = signal_and_431 ? signal_mux_259 : signal_mux_265;
    assign signal_eq_454 = signal_select_383 == signal_const_16;
    assign signal_eq_455 = signal_select_384 == signal_const_16;
    assign signal_and_432 = signal_eq_455 & signal_eq_454;
    assign signal_and_433 = signal_and_452 & signal_and_432;
    assign signal_mux_267 = signal_and_433 ? signal_select_361 : signal_mux_266;
    assign signal_eq_456 = host_state_sel == signal_const_16;
    assign signal_and_434 = signal_and_454 & signal_eq_456;
    assign signal_mux_268 = signal_and_434 ? host_data_low : signal_mux_267;
    assign signal_wire_58 = signal_mux_268;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_220 <= signal_const;
        else
            signal_reg_220 <= signal_wire_58;
    end
    assign signal_eq_457 = signal_reg_220 == signal_const;
    assign signal_eq_458 = signal_select_383 == signal_const_19;
    assign signal_and_435 = signal_eq_460 & signal_eq_458;
    assign signal_and_436 = signal_and_435 & signal_eq_457;
    assign signal_eq_459 = signal_select_383 == signal_const_16;
    assign signal_eq_460 = signal_select_384 == signal_const_22;
    assign signal_and_437 = signal_eq_460 & signal_eq_459;
    assign signal_or_64 = signal_and_437 | signal_and_436;
    assign signal_or_65 = signal_or_64 | signal_and_391;
    assign signal_or_66 = signal_or_65 | signal_and_389;
    assign signal_or_67 = signal_or_66 | signal_and_387;
    assign signal_or_68 = signal_or_67 | signal_and_385;
    assign signal_or_69 = signal_or_68 | signal_and_383;
    assign signal_mux_269 = signal_or_69 ? signal_select_321 : signal_mux_217;
    assign signal_add_2 = signal_reg_222 + signal_const_114;
    assign signal_eq_461 = signal_reg_221 == signal_const_181;
    assign signal_and_438 = host_do_restart & signal_eq_470;
    assign signal_or_70 = signal_not_140 | signal_and_438;
    assign signal_sub_5 = signal_reg_221 - signal_const_181;
    assign signal_select_382 = signal_mux_276[12:0];
    assign signal_eq_462 = signal_select_382 == signal_const_182;
    assign signal_not_94 = ~ signal_eq_462;
    assign signal_eq_463 = signal_select_384 == signal_const_24;
    assign signal_and_439 = signal_and_452 & signal_eq_463;
    assign signal_and_440 = signal_and_439 & signal_not_94;
    assign signal_mux_270 = signal_and_440 ? signal_select_382 : signal_reg_221;
    assign signal_mux_271 = signal_and_442 ? signal_sub_5 : signal_mux_270;
    assign signal_wire_59 = signal_mux_271;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_221 <= signal_const_182;
        else
            signal_reg_221 <= signal_wire_59;
    end
    assign signal_eq_464 = signal_reg_221 == signal_const_182;
    assign signal_not_95 = ~ signal_eq_464;
    assign signal_not_96 = ~ signal_or_71;
    assign signal_and_441 = signal_not_96 & signal_eq_468;
    assign signal_and_442 = signal_and_441 & signal_not_95;
    assign signal_and_443 = signal_and_442 & signal_eq_461;
    assign signal_mux_272 = signal_and_443 ? signal_add_2 : signal_reg_222;
    assign signal_select_383 = signal_mux_276[12:10];
    assign signal_eq_465 = signal_select_383 == signal_const_16;
    assign signal_select_384 = signal_mux_276[15:13];
    assign signal_eq_466 = signal_select_384 == signal_const_25;
    assign signal_and_444 = signal_eq_466 & signal_eq_465;
    assign signal_not_97 = ~ signal_and_444;
    assign signal_and_445 = signal_and_452 & signal_not_97;
    assign signal_mux_273 = signal_and_445 ? signal_mux_269 : signal_mux_272;
    assign signal_mux_274 = signal_and_448 ? signal_add_2 : signal_mux_273;
    assign signal_wire_60 = signal_mux_274;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_222 <= signal_const_43;
        else
            signal_reg_222 <= signal_wire_60;
    end
    assign signal_mux_275 = host_hold_1 ? host_word_addr : signal_reg_222;
    always @* begin
        case (signal_mux_275)
        0:
            signal_mux_276 <= signal_reg_213;
        1:
            signal_mux_276 <= signal_reg_212;
        2:
            signal_mux_276 <= signal_reg_211;
        3:
            signal_mux_276 <= signal_reg_210;
        4:
            signal_mux_276 <= signal_reg_209;
        5:
            signal_mux_276 <= signal_reg_208;
        6:
            signal_mux_276 <= signal_reg_207;
        7:
            signal_mux_276 <= signal_reg_206;
        8:
            signal_mux_276 <= signal_reg_205;
        9:
            signal_mux_276 <= signal_reg_204;
        10:
            signal_mux_276 <= signal_reg_203;
        11:
            signal_mux_276 <= signal_reg_202;
        12:
            signal_mux_276 <= signal_reg_201;
        13:
            signal_mux_276 <= signal_reg_200;
        14:
            signal_mux_276 <= signal_reg_199;
        15:
            signal_mux_276 <= signal_reg_198;
        16:
            signal_mux_276 <= signal_reg_197;
        17:
            signal_mux_276 <= signal_reg_196;
        18:
            signal_mux_276 <= signal_reg_195;
        19:
            signal_mux_276 <= signal_reg_194;
        20:
            signal_mux_276 <= signal_reg_193;
        21:
            signal_mux_276 <= signal_reg_192;
        22:
            signal_mux_276 <= signal_reg_191;
        23:
            signal_mux_276 <= signal_reg_190;
        24:
            signal_mux_276 <= signal_reg_189;
        25:
            signal_mux_276 <= signal_reg_188;
        26:
            signal_mux_276 <= signal_reg_187;
        27:
            signal_mux_276 <= signal_reg_186;
        28:
            signal_mux_276 <= signal_reg_185;
        29:
            signal_mux_276 <= signal_reg_184;
        30:
            signal_mux_276 <= signal_reg_183;
        31:
            signal_mux_276 <= signal_reg_182;
        32:
            signal_mux_276 <= signal_reg_181;
        33:
            signal_mux_276 <= signal_reg_180;
        34:
            signal_mux_276 <= signal_reg_179;
        35:
            signal_mux_276 <= signal_reg_178;
        36:
            signal_mux_276 <= signal_reg_177;
        37:
            signal_mux_276 <= signal_reg_176;
        38:
            signal_mux_276 <= signal_reg_175;
        39:
            signal_mux_276 <= signal_reg_174;
        40:
            signal_mux_276 <= signal_reg_173;
        41:
            signal_mux_276 <= signal_reg_172;
        42:
            signal_mux_276 <= signal_reg_171;
        43:
            signal_mux_276 <= signal_reg_170;
        44:
            signal_mux_276 <= signal_reg_169;
        45:
            signal_mux_276 <= signal_reg_168;
        46:
            signal_mux_276 <= signal_reg_167;
        47:
            signal_mux_276 <= signal_reg_166;
        48:
            signal_mux_276 <= signal_reg_165;
        49:
            signal_mux_276 <= signal_reg_164;
        50:
            signal_mux_276 <= signal_reg_163;
        51:
            signal_mux_276 <= signal_reg_162;
        52:
            signal_mux_276 <= signal_reg_161;
        53:
            signal_mux_276 <= signal_reg_160;
        54:
            signal_mux_276 <= signal_reg_159;
        55:
            signal_mux_276 <= signal_reg_158;
        56:
            signal_mux_276 <= signal_reg_157;
        57:
            signal_mux_276 <= signal_reg_156;
        58:
            signal_mux_276 <= signal_reg_155;
        59:
            signal_mux_276 <= signal_reg_154;
        60:
            signal_mux_276 <= signal_reg_153;
        61:
            signal_mux_276 <= signal_reg_152;
        62:
            signal_mux_276 <= signal_reg_151;
        default:
            signal_mux_276 <= signal_reg_150;
        endcase
    end
    assign signal_select_385 = signal_mux_276[15:13];
    always @* begin
        case (signal_select_385)
        0:
            signal_mux_277 <= signal_or_59;
        1:
            signal_mux_277 <= signal_not_77;
        2:
            signal_mux_277 <= signal_not_76;
        3:
            signal_mux_277 <= signal_or_55;
        4:
            signal_mux_277 <= signal_or_54;
        5:
            signal_mux_277 <= signal_or_52;
        6:
            signal_mux_277 <= gnd;
        default:
            signal_mux_277 <= signal_or_50;
        endcase
    end
    assign signal_and_446 = signal_and_451 & signal_mux_277;
    assign signal_mux_278 = signal_and_446 ? signal_const_31 : signal_mux_213;
    assign signal_eq_467 = signal_reg_223 == signal_const_32;
    assign signal_and_447 = host_do_resume & signal_eq_470;
    assign signal_and_448 = signal_and_447 & signal_eq_467;
    assign signal_mux_279 = signal_and_448 ? signal_const_4 : signal_mux_278;
    assign signal_wire_61 = signal_mux_279;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_223 <= signal_const_4;
        else
            signal_reg_223 <= signal_wire_61;
    end
    assign signal_eq_468 = signal_reg_223 == signal_const_4;
    assign signal_and_449 = host_do_write_instr & signal_eq_470;
    assign signal_or_71 = signal_and_449 | host_hold_1;
    assign signal_not_98 = ~ signal_or_71;
    assign signal_and_450 = signal_not_98 & signal_eq_468;
    assign signal_and_451 = signal_and_450 & signal_not_69;
    assign signal_and_452 = signal_and_451 & signal_not_68;
    assign signal_and_453 = signal_and_452 & signal_and_310;
    assign signal_mux_280 = signal_and_453 ? signal_mux_202 : signal_mux_212;
    assign signal_eq_469 = host_state_sel == signal_const_23;
    assign signal_eq_470 = host_action_core == signal_const_32;
    assign signal_and_454 = host_do_write_state & signal_eq_470;
    assign signal_and_455 = signal_and_454 & signal_eq_469;
    assign signal_mux_281 = signal_and_455 ? host_data_low : signal_mux_280;
    assign signal_wire_62 = signal_mux_281;
    always @(posedge signal_wire_85) begin
        if (signal_or_70)
            signal_reg_224 <= signal_const;
        else
            signal_reg_224 <= signal_wire_62;
    end
    assign signal_wire_63 = signal_reg_224;
    assign signal_select_386 = signal_wire_63[7:7];
    assign signal_xor_9 = signal_reg_303 ^ signal_select_448;
    assign signal_not_99 = ~ signal_select_448;
    assign signal_and_456 = signal_reg_303 & signal_not_99;
    assign signal_or_72 = signal_reg_303 | signal_select_448;
    always @* begin
        case (signal_select_436)
        0:
            signal_mux_282 <= signal_select_448;
        1:
            signal_mux_282 <= signal_or_72;
        2:
            signal_mux_282 <= signal_and_456;
        default:
            signal_mux_282 <= signal_xor_9;
        endcase
    end
    assign signal_select_387 = signal_reg_303[0:0];
    assign signal_eq_471 = signal_select_470 == signal_const_16;
    assign signal_mux_283 = signal_eq_471 ? signal_mux_323 : signal_select_387;
    assign signal_select_388 = signal_reg_303[1:1];
    assign signal_eq_472 = signal_select_470 == signal_const_19;
    assign signal_mux_284 = signal_eq_472 ? signal_mux_323 : signal_select_388;
    assign signal_select_389 = signal_reg_303[2:2];
    assign signal_eq_473 = signal_select_470 == signal_const_20;
    assign signal_mux_285 = signal_eq_473 ? signal_mux_323 : signal_select_389;
    assign signal_select_390 = signal_reg_303[3:3];
    assign signal_eq_474 = signal_select_470 == signal_const_21;
    assign signal_mux_286 = signal_eq_474 ? signal_mux_323 : signal_select_390;
    assign signal_select_391 = signal_reg_303[4:4];
    assign signal_eq_475 = signal_select_470 == signal_const_22;
    assign signal_mux_287 = signal_eq_475 ? signal_mux_323 : signal_select_391;
    assign signal_select_392 = signal_reg_303[5:5];
    assign signal_eq_476 = signal_select_470 == signal_const_23;
    assign signal_mux_288 = signal_eq_476 ? signal_mux_323 : signal_select_392;
    assign signal_select_393 = signal_reg_303[6:6];
    assign signal_eq_477 = signal_select_470 == signal_const_24;
    assign signal_mux_289 = signal_eq_477 ? signal_mux_323 : signal_select_393;
    assign signal_select_394 = signal_reg_303[7:7];
    assign signal_eq_478 = signal_select_470 == signal_const_25;
    assign signal_mux_290 = signal_eq_478 ? signal_mux_323 : signal_select_394;
    assign signal_cat_41 = { signal_mux_290,
                             signal_mux_289,
                             signal_mux_288,
                             signal_mux_287,
                             signal_mux_286,
                             signal_mux_285,
                             signal_mux_284,
                             signal_mux_283 };
    assign signal_and_457 = signal_eq_606 & signal_select_463;
    assign signal_and_458 = signal_and_605 & signal_and_457;
    assign signal_mux_291 = signal_and_458 ? signal_cat_41 : signal_reg_303;
    assign signal_eq_479 = signal_select_470 == signal_const_25;
    assign signal_and_459 = signal_eq_610 & signal_eq_479;
    assign signal_and_460 = signal_and_605 & signal_and_459;
    assign signal_mux_292 = signal_and_460 ? signal_mux_339 : signal_mux_291;
    assign signal_eq_480 = signal_select_470 == signal_const_23;
    assign signal_and_461 = signal_eq_612 & signal_eq_480;
    assign signal_not_100 = ~ signal_mux_357;
    assign signal_not_101 = ~ signal_not_127;
    assign signal_and_462 = signal_and_605 & signal_and_596;
    assign signal_mux_293 = signal_and_462 ? signal_const_32 : signal_reg_302;
    assign signal_select_395 = signal_mux_356[9:0];
    assign signal_eq_481 = signal_select_395 == signal_const_33;
    assign signal_not_102 = ~ signal_eq_481;
    assign signal_eq_482 = signal_select_396 == signal_const_19;
    assign signal_select_396 = signal_mux_356[12:10];
    assign signal_eq_483 = signal_select_396 == signal_const_16;
    assign signal_or_73 = signal_eq_483 | signal_eq_482;
    assign signal_not_103 = ~ signal_or_73;
    assign signal_or_74 = signal_not_103 | signal_not_102;
    assign signal_select_397 = signal_mux_356[9:3];
    assign signal_eq_484 = signal_select_397 == signal_const_36;
    assign signal_not_104 = ~ signal_eq_484;
    assign signal_eq_485 = signal_select_398 == signal_const_22;
    assign signal_select_398 = signal_mux_356[12:10];
    assign signal_eq_486 = signal_select_398 == signal_const_21;
    assign signal_or_75 = signal_eq_486 | signal_eq_485;
    assign signal_or_76 = signal_or_75 | signal_not_104;
    assign signal_select_399 = signal_mux_356[9:6];
    assign signal_eq_487 = signal_select_399 == signal_const_39;
    assign signal_not_105 = ~ signal_eq_487;
    assign signal_eq_488 = signal_select_400 == signal_const_24;
    assign signal_eq_489 = signal_select_400 == signal_const_23;
    assign signal_or_77 = signal_eq_489 | signal_eq_488;
    assign signal_not_106 = ~ signal_or_77;
    assign signal_and_463 = signal_not_106 & signal_not_105;
    assign signal_select_400 = signal_mux_356[12:10];
    assign signal_eq_490 = signal_select_400 == signal_const_25;
    assign signal_or_78 = signal_eq_490 | signal_and_463;
    assign signal_select_401 = signal_mux_356[3:3];
    assign signal_select_402 = signal_mux_356[2:2];
    assign signal_and_464 = signal_select_402 & signal_select_401;
    assign signal_select_403 = signal_mux_356[9:4];
    assign signal_eq_491 = signal_select_403 == signal_const_43;
    assign signal_not_107 = ~ signal_eq_491;
    assign signal_or_79 = signal_not_107 | signal_and_464;
    assign signal_select_404 = signal_mux_356[9:3];
    assign signal_eq_492 = signal_select_404 == signal_const_36;
    assign signal_not_108 = ~ signal_eq_492;
    assign signal_select_405 = signal_mux_356[9:3];
    assign signal_eq_493 = signal_select_405 == signal_const_36;
    assign signal_not_109 = ~ signal_eq_493;
    assign signal_select_406 = signal_mux_356[9:8];
    assign signal_eq_494 = signal_select_406 == signal_const_4;
    assign signal_not_110 = ~ signal_eq_494;
    assign signal_eq_495 = signal_select_407 == signal_const_20;
    assign signal_eq_496 = signal_select_407 == signal_const_19;
    assign signal_eq_497 = signal_select_407 == signal_const_16;
    assign signal_or_80 = signal_eq_497 | signal_eq_496;
    assign signal_or_81 = signal_or_80 | signal_eq_495;
    assign signal_and_465 = signal_or_81 & signal_not_110;
    assign signal_eq_498 = signal_select_407 == signal_const_25;
    assign signal_select_407 = signal_mux_356[12:10];
    assign signal_eq_499 = signal_select_407 == signal_const_24;
    assign signal_or_82 = signal_eq_499 | signal_eq_498;
    assign signal_or_83 = signal_or_82 | signal_and_465;
    assign signal_eq_500 = host_word_addr == signal_const_52;
    assign signal_and_466 = signal_and_602 & signal_eq_500;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_225 <= signal_const_116;
        else
            if (signal_and_466)
                signal_reg_225 <= signal_cat_54;
    end
    assign signal_eq_501 = host_word_addr == signal_const_53;
    assign signal_and_467 = signal_and_602 & signal_eq_501;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_226 <= signal_const_116;
        else
            if (signal_and_467)
                signal_reg_226 <= signal_cat_54;
    end
    assign signal_eq_502 = host_word_addr == signal_const_54;
    assign signal_and_468 = signal_and_602 & signal_eq_502;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_227 <= signal_const_116;
        else
            if (signal_and_468)
                signal_reg_227 <= signal_cat_54;
    end
    assign signal_eq_503 = host_word_addr == signal_const_55;
    assign signal_and_469 = signal_and_602 & signal_eq_503;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_228 <= signal_const_116;
        else
            if (signal_and_469)
                signal_reg_228 <= signal_cat_54;
    end
    assign signal_eq_504 = host_word_addr == signal_const_56;
    assign signal_and_470 = signal_and_602 & signal_eq_504;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_229 <= signal_const_116;
        else
            if (signal_and_470)
                signal_reg_229 <= signal_cat_54;
    end
    assign signal_eq_505 = host_word_addr == signal_const_57;
    assign signal_and_471 = signal_and_602 & signal_eq_505;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_230 <= signal_const_116;
        else
            if (signal_and_471)
                signal_reg_230 <= signal_cat_54;
    end
    assign signal_eq_506 = host_word_addr == signal_const_58;
    assign signal_and_472 = signal_and_602 & signal_eq_506;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_231 <= signal_const_116;
        else
            if (signal_and_472)
                signal_reg_231 <= signal_cat_54;
    end
    assign signal_eq_507 = host_word_addr == signal_const_59;
    assign signal_and_473 = signal_and_602 & signal_eq_507;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_232 <= signal_const_116;
        else
            if (signal_and_473)
                signal_reg_232 <= signal_cat_54;
    end
    assign signal_eq_508 = host_word_addr == signal_const_60;
    assign signal_and_474 = signal_and_602 & signal_eq_508;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_233 <= signal_const_116;
        else
            if (signal_and_474)
                signal_reg_233 <= signal_cat_54;
    end
    assign signal_eq_509 = host_word_addr == signal_const_61;
    assign signal_and_475 = signal_and_602 & signal_eq_509;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_234 <= signal_const_116;
        else
            if (signal_and_475)
                signal_reg_234 <= signal_cat_54;
    end
    assign signal_eq_510 = host_word_addr == signal_const_62;
    assign signal_and_476 = signal_and_602 & signal_eq_510;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_235 <= signal_const_116;
        else
            if (signal_and_476)
                signal_reg_235 <= signal_cat_54;
    end
    assign signal_eq_511 = host_word_addr == signal_const_63;
    assign signal_and_477 = signal_and_602 & signal_eq_511;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_236 <= signal_const_116;
        else
            if (signal_and_477)
                signal_reg_236 <= signal_cat_54;
    end
    assign signal_eq_512 = host_word_addr == signal_const_64;
    assign signal_and_478 = signal_and_602 & signal_eq_512;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_237 <= signal_const_116;
        else
            if (signal_and_478)
                signal_reg_237 <= signal_cat_54;
    end
    assign signal_eq_513 = host_word_addr == signal_const_65;
    assign signal_and_479 = signal_and_602 & signal_eq_513;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_238 <= signal_const_116;
        else
            if (signal_and_479)
                signal_reg_238 <= signal_cat_54;
    end
    assign signal_eq_514 = host_word_addr == signal_const_66;
    assign signal_and_480 = signal_and_602 & signal_eq_514;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_239 <= signal_const_116;
        else
            if (signal_and_480)
                signal_reg_239 <= signal_cat_54;
    end
    assign signal_eq_515 = host_word_addr == signal_const_67;
    assign signal_and_481 = signal_and_602 & signal_eq_515;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_240 <= signal_const_116;
        else
            if (signal_and_481)
                signal_reg_240 <= signal_cat_54;
    end
    assign signal_eq_516 = host_word_addr == signal_const_68;
    assign signal_and_482 = signal_and_602 & signal_eq_516;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_241 <= signal_const_116;
        else
            if (signal_and_482)
                signal_reg_241 <= signal_cat_54;
    end
    assign signal_eq_517 = host_word_addr == signal_const_69;
    assign signal_and_483 = signal_and_602 & signal_eq_517;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_242 <= signal_const_116;
        else
            if (signal_and_483)
                signal_reg_242 <= signal_cat_54;
    end
    assign signal_eq_518 = host_word_addr == signal_const_70;
    assign signal_and_484 = signal_and_602 & signal_eq_518;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_243 <= signal_const_116;
        else
            if (signal_and_484)
                signal_reg_243 <= signal_cat_54;
    end
    assign signal_eq_519 = host_word_addr == signal_const_71;
    assign signal_and_485 = signal_and_602 & signal_eq_519;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_244 <= signal_const_116;
        else
            if (signal_and_485)
                signal_reg_244 <= signal_cat_54;
    end
    assign signal_eq_520 = host_word_addr == signal_const_72;
    assign signal_and_486 = signal_and_602 & signal_eq_520;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_245 <= signal_const_116;
        else
            if (signal_and_486)
                signal_reg_245 <= signal_cat_54;
    end
    assign signal_eq_521 = host_word_addr == signal_const_73;
    assign signal_and_487 = signal_and_602 & signal_eq_521;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_246 <= signal_const_116;
        else
            if (signal_and_487)
                signal_reg_246 <= signal_cat_54;
    end
    assign signal_eq_522 = host_word_addr == signal_const_74;
    assign signal_and_488 = signal_and_602 & signal_eq_522;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_247 <= signal_const_116;
        else
            if (signal_and_488)
                signal_reg_247 <= signal_cat_54;
    end
    assign signal_eq_523 = host_word_addr == signal_const_75;
    assign signal_and_489 = signal_and_602 & signal_eq_523;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_248 <= signal_const_116;
        else
            if (signal_and_489)
                signal_reg_248 <= signal_cat_54;
    end
    assign signal_eq_524 = host_word_addr == signal_const_76;
    assign signal_and_490 = signal_and_602 & signal_eq_524;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_249 <= signal_const_116;
        else
            if (signal_and_490)
                signal_reg_249 <= signal_cat_54;
    end
    assign signal_eq_525 = host_word_addr == signal_const_77;
    assign signal_and_491 = signal_and_602 & signal_eq_525;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_250 <= signal_const_116;
        else
            if (signal_and_491)
                signal_reg_250 <= signal_cat_54;
    end
    assign signal_eq_526 = host_word_addr == signal_const_78;
    assign signal_and_492 = signal_and_602 & signal_eq_526;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_251 <= signal_const_116;
        else
            if (signal_and_492)
                signal_reg_251 <= signal_cat_54;
    end
    assign signal_eq_527 = host_word_addr == signal_const_79;
    assign signal_and_493 = signal_and_602 & signal_eq_527;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_252 <= signal_const_116;
        else
            if (signal_and_493)
                signal_reg_252 <= signal_cat_54;
    end
    assign signal_eq_528 = host_word_addr == signal_const_80;
    assign signal_and_494 = signal_and_602 & signal_eq_528;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_253 <= signal_const_116;
        else
            if (signal_and_494)
                signal_reg_253 <= signal_cat_54;
    end
    assign signal_eq_529 = host_word_addr == signal_const_81;
    assign signal_and_495 = signal_and_602 & signal_eq_529;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_254 <= signal_const_116;
        else
            if (signal_and_495)
                signal_reg_254 <= signal_cat_54;
    end
    assign signal_eq_530 = host_word_addr == signal_const_82;
    assign signal_and_496 = signal_and_602 & signal_eq_530;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_255 <= signal_const_116;
        else
            if (signal_and_496)
                signal_reg_255 <= signal_cat_54;
    end
    assign signal_eq_531 = host_word_addr == signal_const_83;
    assign signal_and_497 = signal_and_602 & signal_eq_531;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_256 <= signal_const_116;
        else
            if (signal_and_497)
                signal_reg_256 <= signal_cat_54;
    end
    assign signal_eq_532 = host_word_addr == signal_const_84;
    assign signal_and_498 = signal_and_602 & signal_eq_532;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_257 <= signal_const_116;
        else
            if (signal_and_498)
                signal_reg_257 <= signal_cat_54;
    end
    assign signal_eq_533 = host_word_addr == signal_const_85;
    assign signal_and_499 = signal_and_602 & signal_eq_533;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_258 <= signal_const_116;
        else
            if (signal_and_499)
                signal_reg_258 <= signal_cat_54;
    end
    assign signal_eq_534 = host_word_addr == signal_const_86;
    assign signal_and_500 = signal_and_602 & signal_eq_534;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_259 <= signal_const_116;
        else
            if (signal_and_500)
                signal_reg_259 <= signal_cat_54;
    end
    assign signal_eq_535 = host_word_addr == signal_const_87;
    assign signal_and_501 = signal_and_602 & signal_eq_535;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_260 <= signal_const_116;
        else
            if (signal_and_501)
                signal_reg_260 <= signal_cat_54;
    end
    assign signal_eq_536 = host_word_addr == signal_const_88;
    assign signal_and_502 = signal_and_602 & signal_eq_536;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_261 <= signal_const_116;
        else
            if (signal_and_502)
                signal_reg_261 <= signal_cat_54;
    end
    assign signal_eq_537 = host_word_addr == signal_const_89;
    assign signal_and_503 = signal_and_602 & signal_eq_537;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_262 <= signal_const_116;
        else
            if (signal_and_503)
                signal_reg_262 <= signal_cat_54;
    end
    assign signal_eq_538 = host_word_addr == signal_const_90;
    assign signal_and_504 = signal_and_602 & signal_eq_538;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_263 <= signal_const_116;
        else
            if (signal_and_504)
                signal_reg_263 <= signal_cat_54;
    end
    assign signal_eq_539 = host_word_addr == signal_const_91;
    assign signal_and_505 = signal_and_602 & signal_eq_539;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_264 <= signal_const_116;
        else
            if (signal_and_505)
                signal_reg_264 <= signal_cat_54;
    end
    assign signal_eq_540 = host_word_addr == signal_const_92;
    assign signal_and_506 = signal_and_602 & signal_eq_540;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_265 <= signal_const_116;
        else
            if (signal_and_506)
                signal_reg_265 <= signal_cat_54;
    end
    assign signal_eq_541 = host_word_addr == signal_const_93;
    assign signal_and_507 = signal_and_602 & signal_eq_541;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_266 <= signal_const_116;
        else
            if (signal_and_507)
                signal_reg_266 <= signal_cat_54;
    end
    assign signal_eq_542 = host_word_addr == signal_const_94;
    assign signal_and_508 = signal_and_602 & signal_eq_542;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_267 <= signal_const_116;
        else
            if (signal_and_508)
                signal_reg_267 <= signal_cat_54;
    end
    assign signal_eq_543 = host_word_addr == signal_const_95;
    assign signal_and_509 = signal_and_602 & signal_eq_543;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_268 <= signal_const_116;
        else
            if (signal_and_509)
                signal_reg_268 <= signal_cat_54;
    end
    assign signal_eq_544 = host_word_addr == signal_const_96;
    assign signal_and_510 = signal_and_602 & signal_eq_544;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_269 <= signal_const_116;
        else
            if (signal_and_510)
                signal_reg_269 <= signal_cat_54;
    end
    assign signal_eq_545 = host_word_addr == signal_const_97;
    assign signal_and_511 = signal_and_602 & signal_eq_545;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_270 <= signal_const_116;
        else
            if (signal_and_511)
                signal_reg_270 <= signal_cat_54;
    end
    assign signal_eq_546 = host_word_addr == signal_const_98;
    assign signal_and_512 = signal_and_602 & signal_eq_546;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_271 <= signal_const_116;
        else
            if (signal_and_512)
                signal_reg_271 <= signal_cat_54;
    end
    assign signal_eq_547 = host_word_addr == signal_const_99;
    assign signal_and_513 = signal_and_602 & signal_eq_547;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_272 <= signal_const_116;
        else
            if (signal_and_513)
                signal_reg_272 <= signal_cat_54;
    end
    assign signal_eq_548 = host_word_addr == signal_const_100;
    assign signal_and_514 = signal_and_602 & signal_eq_548;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_273 <= signal_const_116;
        else
            if (signal_and_514)
                signal_reg_273 <= signal_cat_54;
    end
    assign signal_eq_549 = host_word_addr == signal_const_101;
    assign signal_and_515 = signal_and_602 & signal_eq_549;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_274 <= signal_const_116;
        else
            if (signal_and_515)
                signal_reg_274 <= signal_cat_54;
    end
    assign signal_eq_550 = host_word_addr == signal_const_102;
    assign signal_and_516 = signal_and_602 & signal_eq_550;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_275 <= signal_const_116;
        else
            if (signal_and_516)
                signal_reg_275 <= signal_cat_54;
    end
    assign signal_eq_551 = host_word_addr == signal_const_103;
    assign signal_and_517 = signal_and_602 & signal_eq_551;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_276 <= signal_const_116;
        else
            if (signal_and_517)
                signal_reg_276 <= signal_cat_54;
    end
    assign signal_eq_552 = host_word_addr == signal_const_104;
    assign signal_and_518 = signal_and_602 & signal_eq_552;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_277 <= signal_const_116;
        else
            if (signal_and_518)
                signal_reg_277 <= signal_cat_54;
    end
    assign signal_eq_553 = host_word_addr == signal_const_105;
    assign signal_and_519 = signal_and_602 & signal_eq_553;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_278 <= signal_const_116;
        else
            if (signal_and_519)
                signal_reg_278 <= signal_cat_54;
    end
    assign signal_eq_554 = host_word_addr == signal_const_106;
    assign signal_and_520 = signal_and_602 & signal_eq_554;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_279 <= signal_const_116;
        else
            if (signal_and_520)
                signal_reg_279 <= signal_cat_54;
    end
    assign signal_eq_555 = host_word_addr == signal_const_107;
    assign signal_and_521 = signal_and_602 & signal_eq_555;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_280 <= signal_const_116;
        else
            if (signal_and_521)
                signal_reg_280 <= signal_cat_54;
    end
    assign signal_eq_556 = host_word_addr == signal_const_108;
    assign signal_and_522 = signal_and_602 & signal_eq_556;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_281 <= signal_const_116;
        else
            if (signal_and_522)
                signal_reg_281 <= signal_cat_54;
    end
    assign signal_eq_557 = host_word_addr == signal_const_109;
    assign signal_and_523 = signal_and_602 & signal_eq_557;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_282 <= signal_const_116;
        else
            if (signal_and_523)
                signal_reg_282 <= signal_cat_54;
    end
    assign signal_eq_558 = host_word_addr == signal_const_110;
    assign signal_and_524 = signal_and_602 & signal_eq_558;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_283 <= signal_const_116;
        else
            if (signal_and_524)
                signal_reg_283 <= signal_cat_54;
    end
    assign signal_eq_559 = host_word_addr == signal_const_111;
    assign signal_and_525 = signal_and_602 & signal_eq_559;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_284 <= signal_const_116;
        else
            if (signal_and_525)
                signal_reg_284 <= signal_cat_54;
    end
    assign signal_eq_560 = host_word_addr == signal_const_112;
    assign signal_and_526 = signal_and_602 & signal_eq_560;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_285 <= signal_const_116;
        else
            if (signal_and_526)
                signal_reg_285 <= signal_cat_54;
    end
    assign signal_eq_561 = host_word_addr == signal_const_113;
    assign signal_and_527 = signal_and_602 & signal_eq_561;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_286 <= signal_const_116;
        else
            if (signal_and_527)
                signal_reg_286 <= signal_cat_54;
    end
    assign signal_eq_562 = host_word_addr == signal_const_114;
    assign signal_and_528 = signal_and_602 & signal_eq_562;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_287 <= signal_const_116;
        else
            if (signal_and_528)
                signal_reg_287 <= signal_cat_54;
    end
    assign signal_eq_563 = host_word_addr == signal_const_43;
    assign signal_and_529 = signal_and_602 & signal_eq_563;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_288 <= signal_const_116;
        else
            if (signal_and_529)
                signal_reg_288 <= signal_cat_54;
    end
    assign signal_select_408 = signal_mux_356[5:0];
    assign signal_not_111 = ~ signal_mux_341;
    assign signal_and_530 = signal_mux_295 & signal_not_111;
    assign signal_select_409 = signal_mux_294[7:7];
    assign signal_select_410 = signal_mux_294[6:6];
    assign signal_select_411 = signal_mux_294[5:5];
    assign signal_select_412 = signal_mux_294[4:4];
    assign signal_select_413 = signal_mux_294[3:3];
    assign signal_select_414 = signal_mux_294[2:2];
    assign signal_select_415 = signal_mux_294[1:1];
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_289 <= signal_const;
        else
            signal_reg_289 <= signal_and_577;
    end
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_290 <= signal_const;
        else
            signal_reg_290 <= signal_reg_298;
    end
    assign signal_eq_564 = signal_select_463 == signal_const_120;
    assign signal_mux_294 = signal_eq_564 ? signal_reg_289 : signal_reg_290;
    assign signal_select_416 = signal_mux_294[0:0];
    always @* begin
        case (signal_select_470)
        0:
            signal_mux_295 <= signal_select_416;
        1:
            signal_mux_295 <= signal_select_415;
        2:
            signal_mux_295 <= signal_select_414;
        3:
            signal_mux_295 <= signal_select_413;
        4:
            signal_mux_295 <= signal_select_412;
        5:
            signal_mux_295 <= signal_select_411;
        6:
            signal_mux_295 <= signal_select_410;
        default:
            signal_mux_295 <= signal_select_409;
        endcase
    end
    assign signal_not_112 = ~ signal_mux_295;
    assign signal_and_531 = signal_not_112 & signal_mux_341;
    assign signal_not_113 = ~ signal_mux_341;
    assign signal_select_417 = signal_mux_356[1:0];
    always @* begin
        case (signal_select_417)
        0:
            signal_mux_296 <= signal_not_113;
        1:
            signal_mux_296 <= signal_mux_341;
        2:
            signal_mux_296 <= signal_and_531;
        default:
            signal_mux_296 <= signal_and_530;
        endcase
    end
    assign signal_not_114 = ~ signal_mux_296;
    assign signal_eq_565 = signal_select_471 == signal_const_19;
    assign signal_and_532 = signal_eq_565 & signal_not_114;
    assign signal_or_84 = signal_and_592 | signal_and_532;
    assign signal_mux_297 = signal_or_84 ? signal_reg_301 : signal_add_3;
    assign signal_eq_566 = signal_select_470 == signal_const_24;
    assign signal_and_533 = signal_eq_617 & signal_eq_566;
    assign signal_and_534 = signal_and_533 & signal_mux_299;
    assign signal_select_418 = signal_mux_298[7:7];
    assign signal_select_419 = signal_mux_298[6:6];
    assign signal_select_420 = signal_mux_298[5:5];
    assign signal_select_421 = signal_mux_298[4:4];
    assign signal_select_422 = signal_mux_298[3:3];
    assign signal_select_423 = signal_mux_298[2:2];
    assign signal_select_424 = signal_mux_298[1:1];
    assign signal_select_425 = signal_mux_356[9:9];
    assign signal_eq_567 = signal_select_425 == signal_const_120;
    assign signal_mux_298 = signal_eq_567 ? signal_and_577 : signal_reg_298;
    assign signal_select_426 = signal_mux_298[0:0];
    assign signal_select_427 = signal_mux_356[8:6];
    always @* begin
        case (signal_select_427)
        0:
            signal_mux_299 <= signal_select_426;
        1:
            signal_mux_299 <= signal_select_424;
        2:
            signal_mux_299 <= signal_select_423;
        3:
            signal_mux_299 <= signal_select_422;
        4:
            signal_mux_299 <= signal_select_421;
        5:
            signal_mux_299 <= signal_select_420;
        6:
            signal_mux_299 <= signal_select_419;
        default:
            signal_mux_299 <= signal_select_418;
        endcase
    end
    assign signal_not_115 = ~ signal_mux_299;
    assign signal_eq_568 = signal_select_470 == signal_const_23;
    assign signal_and_535 = signal_eq_617 & signal_eq_568;
    assign signal_and_536 = signal_and_535 & signal_not_115;
    assign signal_eq_569 = signal_sub_6 == signal_const;
    assign signal_not_116 = ~ signal_eq_569;
    assign signal_and_537 = signal_and_560 & signal_not_123;
    assign signal_and_538 = signal_and_537 & signal_not_116;
    assign signal_eq_570 = signal_reg_293 == signal_const;
    assign signal_eq_571 = signal_select_470 == signal_const_21;
    assign signal_and_539 = signal_eq_617 & signal_eq_571;
    assign signal_and_540 = signal_and_539 & signal_eq_570;
    assign signal_eq_572 = signal_reg_294 == signal_const;
    assign signal_eq_573 = signal_select_470 == signal_const_20;
    assign signal_and_541 = signal_eq_617 & signal_eq_573;
    assign signal_and_542 = signal_and_541 & signal_eq_572;
    assign signal_xor_10 = signal_reg_291 ^ signal_select_448;
    assign signal_not_117 = ~ signal_select_448;
    assign signal_and_543 = signal_reg_291 & signal_not_117;
    assign signal_or_85 = signal_reg_291 | signal_select_448;
    always @* begin
        case (signal_select_436)
        0:
            signal_mux_300 <= signal_select_448;
        1:
            signal_mux_300 <= signal_or_85;
        2:
            signal_mux_300 <= signal_and_543;
        default:
            signal_mux_300 <= signal_xor_10;
        endcase
    end
    assign signal_select_428 = signal_reg_291[0:0];
    assign signal_eq_574 = signal_select_470 == signal_const_16;
    assign signal_mux_301 = signal_eq_574 ? signal_not_118 : signal_select_428;
    assign signal_select_429 = signal_reg_291[1:1];
    assign signal_eq_575 = signal_select_470 == signal_const_19;
    assign signal_mux_302 = signal_eq_575 ? signal_not_118 : signal_select_429;
    assign signal_select_430 = signal_reg_291[2:2];
    assign signal_eq_576 = signal_select_470 == signal_const_20;
    assign signal_mux_303 = signal_eq_576 ? signal_not_118 : signal_select_430;
    assign signal_select_431 = signal_reg_291[3:3];
    assign signal_eq_577 = signal_select_470 == signal_const_21;
    assign signal_mux_304 = signal_eq_577 ? signal_not_118 : signal_select_431;
    assign signal_select_432 = signal_reg_291[4:4];
    assign signal_eq_578 = signal_select_470 == signal_const_22;
    assign signal_mux_305 = signal_eq_578 ? signal_not_118 : signal_select_432;
    assign signal_select_433 = signal_reg_291[5:5];
    assign signal_eq_579 = signal_select_470 == signal_const_23;
    assign signal_mux_306 = signal_eq_579 ? signal_not_118 : signal_select_433;
    assign signal_select_434 = signal_reg_291[6:6];
    assign signal_eq_580 = signal_select_470 == signal_const_24;
    assign signal_mux_307 = signal_eq_580 ? signal_not_118 : signal_select_434;
    assign signal_not_118 = ~ signal_mux_323;
    assign signal_select_435 = signal_reg_291[7:7];
    assign signal_eq_581 = signal_select_470 == signal_const_25;
    assign signal_mux_308 = signal_eq_581 ? signal_not_118 : signal_select_435;
    assign signal_cat_42 = { signal_mux_308,
                             signal_mux_307,
                             signal_mux_306,
                             signal_mux_305,
                             signal_mux_304,
                             signal_mux_303,
                             signal_mux_302,
                             signal_mux_301 };
    assign signal_and_544 = signal_and_552 & signal_select_447;
    assign signal_and_545 = signal_and_605 & signal_and_544;
    assign signal_mux_309 = signal_and_545 ? signal_cat_42 : signal_reg_291;
    assign signal_eq_582 = signal_select_470 == signal_const_24;
    assign signal_and_546 = signal_eq_610 & signal_eq_582;
    assign signal_and_547 = signal_and_605 & signal_and_546;
    assign signal_mux_310 = signal_and_547 ? signal_mux_339 : signal_mux_309;
    assign signal_eq_583 = signal_select_470 == signal_const_22;
    assign signal_and_548 = signal_eq_612 & signal_eq_583;
    assign signal_and_549 = signal_and_605 & signal_and_548;
    assign signal_mux_311 = signal_and_549 ? signal_mux_300 : signal_mux_310;
    assign signal_eq_584 = host_state_sel == signal_const_22;
    assign signal_and_550 = signal_and_608 & signal_eq_584;
    assign signal_mux_312 = signal_and_550 ? host_data_low : signal_mux_311;
    assign signal_wire_64 = signal_mux_312;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_291 <= signal_const;
        else
            signal_reg_291 <= signal_wire_64;
    end
    assign signal_xor_11 = signal_reg_292 ^ signal_select_448;
    assign signal_not_119 = ~ signal_select_448;
    assign signal_and_551 = signal_reg_292 & signal_not_119;
    assign signal_or_86 = signal_reg_292 | signal_select_448;
    assign signal_select_436 = signal_mux_356[9:8];
    always @* begin
        case (signal_select_436)
        0:
            signal_mux_313 <= signal_select_448;
        1:
            signal_mux_313 <= signal_or_86;
        2:
            signal_mux_313 <= signal_and_551;
        default:
            signal_mux_313 <= signal_xor_11;
        endcase
    end
    assign signal_select_437 = signal_reg_292[0:0];
    assign signal_eq_585 = signal_select_470 == signal_const_16;
    assign signal_mux_314 = signal_eq_585 ? signal_mux_323 : signal_select_437;
    assign signal_select_438 = signal_reg_292[1:1];
    assign signal_eq_586 = signal_select_470 == signal_const_19;
    assign signal_mux_315 = signal_eq_586 ? signal_mux_323 : signal_select_438;
    assign signal_select_439 = signal_reg_292[2:2];
    assign signal_eq_587 = signal_select_470 == signal_const_20;
    assign signal_mux_316 = signal_eq_587 ? signal_mux_323 : signal_select_439;
    assign signal_select_440 = signal_reg_292[3:3];
    assign signal_eq_588 = signal_select_470 == signal_const_21;
    assign signal_mux_317 = signal_eq_588 ? signal_mux_323 : signal_select_440;
    assign signal_select_441 = signal_reg_292[4:4];
    assign signal_eq_589 = signal_select_470 == signal_const_22;
    assign signal_mux_318 = signal_eq_589 ? signal_mux_323 : signal_select_441;
    assign signal_select_442 = signal_reg_292[5:5];
    assign signal_eq_590 = signal_select_470 == signal_const_23;
    assign signal_mux_319 = signal_eq_590 ? signal_mux_323 : signal_select_442;
    assign signal_select_443 = signal_reg_292[6:6];
    assign signal_eq_591 = signal_select_470 == signal_const_24;
    assign signal_mux_320 = signal_eq_591 ? signal_mux_323 : signal_select_443;
    assign signal_select_444 = signal_reg_292[7:7];
    assign signal_eq_592 = signal_select_470 == signal_const_25;
    assign signal_mux_321 = signal_eq_592 ? signal_mux_323 : signal_select_444;
    assign signal_cat_43 = { signal_mux_321,
                             signal_mux_320,
                             signal_mux_319,
                             signal_mux_318,
                             signal_mux_317,
                             signal_mux_316,
                             signal_mux_315,
                             signal_mux_314 };
    assign signal_select_445 = signal_mux_322[7:7];
    assign signal_mux_322 = signal_eq_607 ? signal_reg_294 : signal_reg_299;
    assign signal_select_446 = signal_mux_322[0:0];
    assign signal_mux_323 = signal_eq_605 ? signal_select_445 : signal_select_446;
    assign signal_not_120 = ~ signal_mux_323;
    assign signal_select_447 = signal_mux_356[3:3];
    assign signal_not_121 = ~ signal_select_447;
    assign signal_or_87 = signal_not_121 | signal_not_120;
    assign signal_not_122 = ~ signal_select_463;
    assign signal_and_552 = signal_eq_606 & signal_not_122;
    assign signal_and_553 = signal_and_552 & signal_or_87;
    assign signal_and_554 = signal_and_605 & signal_and_553;
    assign signal_mux_324 = signal_and_554 ? signal_cat_43 : signal_reg_292;
    assign signal_eq_593 = signal_select_470 == signal_const_23;
    assign signal_and_555 = signal_eq_610 & signal_eq_593;
    assign signal_and_556 = signal_and_605 & signal_and_555;
    assign signal_mux_325 = signal_and_556 ? signal_mux_339 : signal_mux_324;
    assign signal_eq_594 = signal_select_470 == signal_const_21;
    assign signal_and_557 = signal_eq_612 & signal_eq_594;
    assign signal_and_558 = signal_and_605 & signal_and_557;
    assign signal_mux_326 = signal_and_558 ? signal_mux_313 : signal_mux_325;
    assign signal_eq_595 = host_state_sel == signal_const_21;
    assign signal_and_559 = signal_and_608 & signal_eq_595;
    assign signal_mux_327 = signal_and_559 ? host_data_low : signal_mux_326;
    assign signal_wire_65 = signal_mux_327;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_292 <= signal_const;
        else
            signal_reg_292 <= signal_wire_65;
    end
    assign signal_sub_6 = signal_reg_293 - signal_const_157;
    assign signal_eq_596 = signal_reg_293 == signal_const;
    assign signal_not_123 = ~ signal_eq_596;
    assign signal_eq_597 = signal_select_470 == signal_const_22;
    assign signal_and_560 = signal_eq_617 & signal_eq_597;
    assign signal_and_561 = signal_and_605 & signal_and_560;
    assign signal_and_562 = signal_and_561 & signal_not_123;
    assign signal_mux_328 = signal_and_562 ? signal_sub_6 : signal_reg_293;
    assign signal_eq_598 = signal_select_470 == signal_const_20;
    assign signal_and_563 = signal_eq_610 & signal_eq_598;
    assign signal_and_564 = signal_and_605 & signal_and_563;
    assign signal_mux_329 = signal_and_564 ? signal_mux_339 : signal_mux_328;
    assign signal_eq_599 = signal_select_470 == signal_const_20;
    assign signal_and_565 = signal_eq_612 & signal_eq_599;
    assign signal_and_566 = signal_and_605 & signal_and_565;
    assign signal_mux_330 = signal_and_566 ? signal_select_448 : signal_mux_329;
    assign signal_eq_600 = host_state_sel == signal_const_20;
    assign signal_and_567 = signal_and_608 & signal_eq_600;
    assign signal_mux_331 = signal_and_567 ? host_data_low : signal_mux_330;
    assign signal_wire_66 = signal_mux_331;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_293 <= signal_const;
        else
            signal_reg_293 <= signal_wire_66;
    end
    assign signal_select_448 = signal_mux_356[7:0];
    assign signal_select_449 = signal_reg_294[6:0];
    assign signal_cat_44 = { signal_select_449,
                             signal_mux_341 };
    assign signal_select_450 = signal_reg_294[7:1];
    assign signal_cat_45 = { signal_mux_341,
                             signal_select_450 };
    assign signal_mux_332 = signal_eq_605 ? signal_cat_44 : signal_cat_45;
    assign signal_select_451 = signal_reg_294[6:0];
    assign signal_cat_46 = { signal_select_451,
                             gnd };
    assign signal_select_452 = signal_reg_294[7:1];
    assign signal_cat_47 = { gnd,
                             signal_select_452 };
    assign signal_mux_333 = signal_eq_605 ? signal_cat_46 : signal_cat_47;
    assign signal_and_568 = signal_eq_606 & signal_eq_607;
    assign signal_and_569 = signal_and_605 & signal_and_568;
    assign signal_mux_334 = signal_and_569 ? signal_mux_333 : signal_reg_294;
    assign signal_and_570 = signal_eq_608 & signal_eq_607;
    assign signal_and_571 = signal_and_605 & signal_and_570;
    assign signal_mux_335 = signal_and_571 ? signal_mux_332 : signal_mux_334;
    assign signal_eq_601 = signal_select_470 == signal_const_19;
    assign signal_and_572 = signal_eq_610 & signal_eq_601;
    assign signal_and_573 = signal_and_605 & signal_and_572;
    assign signal_mux_336 = signal_and_573 ? signal_mux_339 : signal_mux_335;
    assign signal_eq_602 = signal_select_470 == signal_const_19;
    assign signal_and_574 = signal_eq_612 & signal_eq_602;
    assign signal_and_575 = signal_and_605 & signal_and_574;
    assign signal_mux_337 = signal_and_575 ? signal_select_448 : signal_mux_336;
    assign signal_eq_603 = host_state_sel == signal_const_19;
    assign signal_and_576 = signal_and_608 & signal_eq_603;
    assign signal_mux_338 = signal_and_576 ? host_data_low : signal_mux_337;
    assign signal_wire_67 = signal_mux_338;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_294 <= signal_const;
        else
            signal_reg_294 <= signal_wire_67;
    end
    assign signal_select_453 = signal_mux_356[2:0];
    always @* begin
        case (signal_select_453)
        0:
            signal_mux_339 <= signal_reg_299;
        1:
            signal_mux_339 <= signal_reg_294;
        2:
            signal_mux_339 <= signal_reg_293;
        3:
            signal_mux_339 <= signal_and_577;
        4:
            signal_mux_339 <= signal_reg_298;
        5:
            signal_mux_339 <= signal_reg_292;
        6:
            signal_mux_339 <= signal_reg_291;
        default:
            signal_mux_339 <= signal_reg_303;
        endcase
    end
    assign signal_select_454 = signal_reg_299[6:0];
    assign signal_cat_48 = { signal_select_454,
                             signal_mux_341 };
    assign signal_select_455 = signal_reg_299[7:1];
    assign signal_select_456 = signal_mux_340[7:7];
    assign signal_select_457 = signal_mux_340[6:6];
    assign signal_select_458 = signal_mux_340[5:5];
    assign signal_select_459 = signal_mux_340[4:4];
    assign signal_select_460 = signal_mux_340[3:3];
    assign signal_select_461 = signal_mux_340[2:2];
    assign signal_select_462 = signal_mux_340[1:1];
    assign signal_const_692 = 8'b10001111;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_295 <= signal_const;
        else
            signal_reg_295 <= signal_wire_86;
    end
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_296 <= signal_const;
        else
            signal_reg_296 <= signal_reg_295;
    end
    assign signal_and_577 = signal_reg_296 & signal_const_692;
    assign signal_wire_68 = uio_in;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_297 <= signal_const;
        else
            signal_reg_297 <= signal_wire_68;
    end
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_298 <= signal_const;
        else
            signal_reg_298 <= signal_reg_297;
    end
    assign signal_select_463 = signal_mux_356[2:2];
    assign signal_eq_604 = signal_select_463 == signal_const_120;
    assign signal_mux_340 = signal_eq_604 ? signal_and_577 : signal_reg_298;
    assign signal_select_464 = signal_mux_340[0:0];
    always @* begin
        case (signal_select_470)
        0:
            signal_mux_341 <= signal_select_464;
        1:
            signal_mux_341 <= signal_select_462;
        2:
            signal_mux_341 <= signal_select_461;
        3:
            signal_mux_341 <= signal_select_460;
        4:
            signal_mux_341 <= signal_select_459;
        5:
            signal_mux_341 <= signal_select_458;
        6:
            signal_mux_341 <= signal_select_457;
        default:
            signal_mux_341 <= signal_select_456;
        endcase
    end
    assign signal_cat_49 = { signal_mux_341,
                             signal_select_455 };
    assign signal_mux_342 = signal_eq_605 ? signal_cat_48 : signal_cat_49;
    assign signal_select_465 = signal_reg_299[6:0];
    assign signal_cat_50 = { signal_select_465,
                             gnd };
    assign signal_select_466 = signal_reg_299[7:1];
    assign signal_cat_51 = { gnd,
                             signal_select_466 };
    assign signal_select_467 = signal_mux_356[1:1];
    assign signal_eq_605 = signal_select_467 == signal_const_120;
    assign signal_mux_343 = signal_eq_605 ? signal_cat_50 : signal_cat_51;
    assign signal_not_124 = ~ signal_eq_607;
    assign signal_eq_606 = signal_select_471 == signal_const_21;
    assign signal_and_578 = signal_eq_606 & signal_not_124;
    assign signal_and_579 = signal_and_605 & signal_and_578;
    assign signal_mux_344 = signal_and_579 ? signal_mux_343 : signal_reg_299;
    assign signal_select_468 = signal_mux_356[0:0];
    assign signal_eq_607 = signal_select_468 == signal_const_120;
    assign signal_not_125 = ~ signal_eq_607;
    assign signal_eq_608 = signal_select_471 == signal_const_20;
    assign signal_and_580 = signal_eq_608 & signal_not_125;
    assign signal_and_581 = signal_and_605 & signal_and_580;
    assign signal_mux_345 = signal_and_581 ? signal_mux_342 : signal_mux_344;
    assign signal_eq_609 = signal_select_470 == signal_const_16;
    assign signal_eq_610 = signal_select_471 == signal_const_23;
    assign signal_and_582 = signal_eq_610 & signal_eq_609;
    assign signal_and_583 = signal_and_605 & signal_and_582;
    assign signal_mux_346 = signal_and_583 ? signal_mux_339 : signal_mux_345;
    assign signal_eq_611 = signal_select_470 == signal_const_16;
    assign signal_eq_612 = signal_select_471 == signal_const_16;
    assign signal_and_584 = signal_eq_612 & signal_eq_611;
    assign signal_and_585 = signal_and_605 & signal_and_584;
    assign signal_mux_347 = signal_and_585 ? signal_select_448 : signal_mux_346;
    assign signal_eq_613 = host_state_sel == signal_const_16;
    assign signal_and_586 = signal_and_608 & signal_eq_613;
    assign signal_mux_348 = signal_and_586 ? host_data_low : signal_mux_347;
    assign signal_wire_69 = signal_mux_348;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_299 <= signal_const;
        else
            signal_reg_299 <= signal_wire_69;
    end
    assign signal_eq_614 = signal_reg_299 == signal_const;
    assign signal_eq_615 = signal_select_470 == signal_const_19;
    assign signal_and_587 = signal_eq_617 & signal_eq_615;
    assign signal_and_588 = signal_and_587 & signal_eq_614;
    assign signal_eq_616 = signal_select_470 == signal_const_16;
    assign signal_eq_617 = signal_select_471 == signal_const_22;
    assign signal_and_589 = signal_eq_617 & signal_eq_616;
    assign signal_or_88 = signal_and_589 | signal_and_588;
    assign signal_or_89 = signal_or_88 | signal_and_542;
    assign signal_or_90 = signal_or_89 | signal_and_540;
    assign signal_or_91 = signal_or_90 | signal_and_538;
    assign signal_or_92 = signal_or_91 | signal_and_536;
    assign signal_or_93 = signal_or_92 | signal_and_534;
    assign signal_mux_349 = signal_or_93 ? signal_select_408 : signal_mux_297;
    assign signal_add_3 = signal_reg_301 + signal_const_114;
    assign signal_eq_618 = signal_reg_300 == signal_const_181;
    assign signal_and_590 = host_do_restart & signal_eq_627;
    assign signal_or_94 = signal_not_140 | signal_and_590;
    assign signal_sub_7 = signal_reg_300 - signal_const_181;
    assign signal_select_469 = signal_mux_356[12:0];
    assign signal_eq_619 = signal_select_469 == signal_const_182;
    assign signal_not_126 = ~ signal_eq_619;
    assign signal_eq_620 = signal_select_471 == signal_const_24;
    assign signal_and_591 = signal_and_605 & signal_eq_620;
    assign signal_and_592 = signal_and_591 & signal_not_126;
    assign signal_mux_350 = signal_and_592 ? signal_select_469 : signal_reg_300;
    assign signal_mux_351 = signal_and_594 ? signal_sub_7 : signal_mux_350;
    assign signal_wire_70 = signal_mux_351;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_300 <= signal_const_182;
        else
            signal_reg_300 <= signal_wire_70;
    end
    assign signal_eq_621 = signal_reg_300 == signal_const_182;
    assign signal_not_127 = ~ signal_eq_621;
    assign signal_not_128 = ~ signal_or_95;
    assign signal_and_593 = signal_not_128 & signal_eq_625;
    assign signal_and_594 = signal_and_593 & signal_not_127;
    assign signal_and_595 = signal_and_594 & signal_eq_618;
    assign signal_mux_352 = signal_and_595 ? signal_add_3 : signal_reg_301;
    assign signal_select_470 = signal_mux_356[12:10];
    assign signal_eq_622 = signal_select_470 == signal_const_16;
    assign signal_select_471 = signal_mux_356[15:13];
    assign signal_eq_623 = signal_select_471 == signal_const_25;
    assign signal_and_596 = signal_eq_623 & signal_eq_622;
    assign signal_not_129 = ~ signal_and_596;
    assign signal_and_597 = signal_and_605 & signal_not_129;
    assign signal_mux_353 = signal_and_597 ? signal_mux_349 : signal_mux_352;
    assign signal_mux_354 = signal_and_600 ? signal_add_3 : signal_mux_353;
    assign signal_wire_71 = signal_mux_354;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_301 <= signal_const_43;
        else
            signal_reg_301 <= signal_wire_71;
    end
    assign signal_mux_355 = host_hold_0 ? host_word_addr : signal_reg_301;
    always @* begin
        case (signal_mux_355)
        0:
            signal_mux_356 <= signal_reg_288;
        1:
            signal_mux_356 <= signal_reg_287;
        2:
            signal_mux_356 <= signal_reg_286;
        3:
            signal_mux_356 <= signal_reg_285;
        4:
            signal_mux_356 <= signal_reg_284;
        5:
            signal_mux_356 <= signal_reg_283;
        6:
            signal_mux_356 <= signal_reg_282;
        7:
            signal_mux_356 <= signal_reg_281;
        8:
            signal_mux_356 <= signal_reg_280;
        9:
            signal_mux_356 <= signal_reg_279;
        10:
            signal_mux_356 <= signal_reg_278;
        11:
            signal_mux_356 <= signal_reg_277;
        12:
            signal_mux_356 <= signal_reg_276;
        13:
            signal_mux_356 <= signal_reg_275;
        14:
            signal_mux_356 <= signal_reg_274;
        15:
            signal_mux_356 <= signal_reg_273;
        16:
            signal_mux_356 <= signal_reg_272;
        17:
            signal_mux_356 <= signal_reg_271;
        18:
            signal_mux_356 <= signal_reg_270;
        19:
            signal_mux_356 <= signal_reg_269;
        20:
            signal_mux_356 <= signal_reg_268;
        21:
            signal_mux_356 <= signal_reg_267;
        22:
            signal_mux_356 <= signal_reg_266;
        23:
            signal_mux_356 <= signal_reg_265;
        24:
            signal_mux_356 <= signal_reg_264;
        25:
            signal_mux_356 <= signal_reg_263;
        26:
            signal_mux_356 <= signal_reg_262;
        27:
            signal_mux_356 <= signal_reg_261;
        28:
            signal_mux_356 <= signal_reg_260;
        29:
            signal_mux_356 <= signal_reg_259;
        30:
            signal_mux_356 <= signal_reg_258;
        31:
            signal_mux_356 <= signal_reg_257;
        32:
            signal_mux_356 <= signal_reg_256;
        33:
            signal_mux_356 <= signal_reg_255;
        34:
            signal_mux_356 <= signal_reg_254;
        35:
            signal_mux_356 <= signal_reg_253;
        36:
            signal_mux_356 <= signal_reg_252;
        37:
            signal_mux_356 <= signal_reg_251;
        38:
            signal_mux_356 <= signal_reg_250;
        39:
            signal_mux_356 <= signal_reg_249;
        40:
            signal_mux_356 <= signal_reg_248;
        41:
            signal_mux_356 <= signal_reg_247;
        42:
            signal_mux_356 <= signal_reg_246;
        43:
            signal_mux_356 <= signal_reg_245;
        44:
            signal_mux_356 <= signal_reg_244;
        45:
            signal_mux_356 <= signal_reg_243;
        46:
            signal_mux_356 <= signal_reg_242;
        47:
            signal_mux_356 <= signal_reg_241;
        48:
            signal_mux_356 <= signal_reg_240;
        49:
            signal_mux_356 <= signal_reg_239;
        50:
            signal_mux_356 <= signal_reg_238;
        51:
            signal_mux_356 <= signal_reg_237;
        52:
            signal_mux_356 <= signal_reg_236;
        53:
            signal_mux_356 <= signal_reg_235;
        54:
            signal_mux_356 <= signal_reg_234;
        55:
            signal_mux_356 <= signal_reg_233;
        56:
            signal_mux_356 <= signal_reg_232;
        57:
            signal_mux_356 <= signal_reg_231;
        58:
            signal_mux_356 <= signal_reg_230;
        59:
            signal_mux_356 <= signal_reg_229;
        60:
            signal_mux_356 <= signal_reg_228;
        61:
            signal_mux_356 <= signal_reg_227;
        62:
            signal_mux_356 <= signal_reg_226;
        default:
            signal_mux_356 <= signal_reg_225;
        endcase
    end
    assign signal_select_472 = signal_mux_356[15:13];
    always @* begin
        case (signal_select_472)
        0:
            signal_mux_357 <= signal_or_83;
        1:
            signal_mux_357 <= signal_not_109;
        2:
            signal_mux_357 <= signal_not_108;
        3:
            signal_mux_357 <= signal_or_79;
        4:
            signal_mux_357 <= signal_or_78;
        5:
            signal_mux_357 <= signal_or_76;
        6:
            signal_mux_357 <= gnd;
        default:
            signal_mux_357 <= signal_or_74;
        endcase
    end
    assign signal_and_598 = signal_and_604 & signal_mux_357;
    assign signal_mux_358 = signal_and_598 ? signal_const_31 : signal_mux_293;
    assign signal_eq_624 = signal_reg_302 == signal_const_32;
    assign signal_and_599 = host_do_resume & signal_eq_627;
    assign signal_and_600 = signal_and_599 & signal_eq_624;
    assign signal_mux_359 = signal_and_600 ? signal_const_4 : signal_mux_358;
    assign signal_wire_72 = signal_mux_359;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_302 <= signal_const_4;
        else
            signal_reg_302 <= signal_wire_72;
    end
    assign signal_eq_625 = signal_reg_302 == signal_const_4;
    assign signal_and_601 = host_accepted & signal_eq_646;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_do_write_instr <= gnd;
        else
            host_do_write_instr <= signal_and_601;
    end
    assign signal_and_602 = host_do_write_instr & signal_eq_627;
    assign signal_or_95 = signal_and_602 | host_hold_0;
    assign signal_not_130 = ~ signal_or_95;
    assign signal_and_603 = signal_not_130 & signal_eq_625;
    assign signal_and_604 = signal_and_603 & signal_not_101;
    assign signal_and_605 = signal_and_604 & signal_not_100;
    assign signal_and_606 = signal_and_605 & signal_and_461;
    assign signal_mux_360 = signal_and_606 ? signal_mux_282 : signal_mux_292;
    assign signal_eq_626 = host_state_sel == signal_const_23;
    assign signal_eq_627 = host_action_core == signal_const_4;
    assign signal_and_607 = host_accepted & signal_eq_643;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_do_write_state <= gnd;
        else
            host_do_write_state <= signal_and_607;
    end
    assign signal_and_608 = host_do_write_state & signal_eq_627;
    assign signal_and_609 = signal_and_608 & signal_eq_626;
    assign signal_mux_361 = signal_and_609 ? host_data_low : signal_mux_360;
    assign signal_wire_73 = signal_mux_361;
    always @(posedge signal_wire_85) begin
        if (signal_or_94)
            signal_reg_303 <= signal_const;
        else
            signal_reg_303 <= signal_wire_73;
    end
    assign signal_wire_74 = signal_reg_303;
    assign signal_select_473 = signal_wire_74[7:7];
    assign signal_select_474 = host_address[0:0];
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_action_bank <= gnd;
        else
            if (host_execute)
                host_action_bank <= signal_select_474;
    end
    assign signal_not_131 = ~ host_action_bank;
    assign signal_const_722 = 8'b00000010;
    assign signal_const_723 = 8'b00000100;
    assign signal_const_724 = 8'b00000011;
    assign signal_eq_628 = host_core == signal_const_191;
    assign signal_and_610 = signal_and_623 & signal_eq_628;
    assign signal_and_611 = host_do_stop & signal_eq_629;
    assign signal_or_96 = signal_and_611 | signal_and_610;
    assign signal_mux_362 = signal_or_96 ? vdd : host_hold_3;
    assign signal_eq_629 = host_action_core == signal_const_191;
    assign signal_or_97 = host_do_restart | host_do_resume;
    assign signal_and_612 = signal_or_97 & signal_eq_629;
    assign signal_mux_363 = signal_and_612 ? gnd : signal_mux_362;
    assign signal_wire_75 = signal_mux_363;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_hold_3 <= vdd;
        else
            host_hold_3 <= signal_wire_75;
    end
    assign signal_eq_630 = host_core == signal_const_31;
    assign signal_and_613 = signal_and_623 & signal_eq_630;
    assign signal_and_614 = host_do_stop & signal_eq_631;
    assign signal_or_98 = signal_and_614 | signal_and_613;
    assign signal_mux_364 = signal_or_98 ? vdd : host_hold_2;
    assign signal_eq_631 = host_action_core == signal_const_31;
    assign signal_or_99 = host_do_restart | host_do_resume;
    assign signal_and_615 = signal_or_99 & signal_eq_631;
    assign signal_mux_365 = signal_and_615 ? gnd : signal_mux_364;
    assign signal_wire_76 = signal_mux_365;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_hold_2 <= vdd;
        else
            host_hold_2 <= signal_wire_76;
    end
    assign signal_eq_632 = host_core == signal_const_32;
    assign signal_and_616 = signal_and_623 & signal_eq_632;
    assign signal_and_617 = host_do_stop & signal_eq_633;
    assign signal_or_100 = signal_and_617 | signal_and_616;
    assign signal_mux_366 = signal_or_100 ? vdd : host_hold_1;
    assign signal_eq_633 = host_action_core == signal_const_32;
    assign signal_or_101 = host_do_restart | host_do_resume;
    assign signal_and_618 = signal_or_101 & signal_eq_633;
    assign signal_mux_367 = signal_and_618 ? gnd : signal_mux_366;
    assign signal_wire_77 = signal_mux_367;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_hold_1 <= vdd;
        else
            host_hold_1 <= signal_wire_77;
    end
    assign signal_eq_634 = host_core == signal_const_4;
    assign signal_and_619 = signal_and_623 & signal_eq_634;
    assign signal_and_620 = host_accepted & signal_eq_649;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_do_stop <= gnd;
        else
            host_do_stop <= signal_and_620;
    end
    assign signal_and_621 = host_do_stop & signal_eq_635;
    assign signal_or_102 = signal_and_621 | signal_and_619;
    assign signal_mux_368 = signal_or_102 ? vdd : host_hold_0;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_action_core <= signal_const_4;
        else
            if (host_execute)
                host_action_core <= host_core;
    end
    assign signal_eq_635 = host_action_core == signal_const_4;
    assign signal_and_622 = host_accepted & signal_eq_647;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_do_resume <= gnd;
        else
            host_do_resume <= signal_and_622;
    end
    assign signal_and_623 = host_accepted & signal_eq_648;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_do_restart <= gnd;
        else
            host_do_restart <= signal_and_623;
    end
    assign signal_or_103 = host_do_restart | host_do_resume;
    assign signal_and_624 = signal_or_103 & signal_eq_635;
    assign signal_mux_369 = signal_and_624 ? gnd : signal_mux_368;
    assign signal_wire_78 = signal_mux_369;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_hold_0 <= vdd;
        else
            host_hold_0 <= signal_wire_78;
    end
    assign host_core = host_address[7:6];
    always @* begin
        case (host_core)
        0:
            host_selected_hold <= host_hold_0;
        1:
            host_selected_hold <= host_hold_1;
        2:
            host_selected_hold <= host_hold_2;
        default:
            host_selected_hold <= host_hold_3;
        endcase
    end
    assign signal_not_132 = ~ host_selected_hold;
    assign signal_or_104 = signal_eq_646 | signal_eq_645;
    assign signal_or_105 = signal_or_104 | signal_eq_643;
    assign signal_or_106 = signal_or_105 | signal_eq_647;
    assign host_bad_hold = signal_or_106 & signal_not_132;
    assign signal_mux_370 = host_bad_hold ? signal_const_724 : signal_const;
    assign signal_and_625 = signal_eq_641 & signal_not_135;
    assign signal_eq_636 = host_data_high == signal_const;
    assign signal_not_133 = ~ signal_eq_636;
    assign signal_or_107 = signal_not_134 | signal_not_133;
    assign signal_and_626 = signal_eq_643 & signal_or_107;
    assign signal_select_475 = host_address[7:3];
    assign host_state_upper = signal_select_475[2:0];
    assign signal_eq_637 = host_state_upper == signal_const_16;
    assign signal_not_134 = ~ signal_eq_637;
    assign signal_or_108 = signal_not_134 | signal_not_135;
    assign signal_and_627 = signal_eq_644 & signal_or_108;
    assign signal_and_628 = signal_eq_645 & signal_not_135;
    assign signal_cat_52 = { host_data_high,
                             spi_rx_shift };
    assign signal_eq_638 = signal_cat_52 == signal_const_2;
    assign signal_not_135 = ~ signal_eq_638;
    assign host_word_addr = host_address[5:0];
    assign signal_eq_639 = host_word_addr == signal_const_43;
    assign signal_not_136 = ~ signal_eq_639;
    assign signal_or_109 = signal_not_136 | signal_not_135;
    assign signal_and_629 = signal_or_118 & signal_or_109;
    assign signal_or_110 = signal_and_629 | signal_and_628;
    assign signal_or_111 = signal_or_110 | signal_and_627;
    assign signal_or_112 = signal_or_111 | signal_and_626;
    assign host_bad_reserved = signal_or_112 | signal_and_625;
    assign signal_mux_371 = host_bad_reserved ? signal_const_723 : signal_mux_370;
    assign signal_lt = signal_const_157 < host_address;
    assign signal_and_630 = signal_or_113 & signal_lt;
    assign signal_eq_640 = spi_byte_index == signal_const_19;
    assign signal_and_631 = spi_byte_valid & signal_eq_640;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_address <= signal_const;
        else
            if (signal_and_631)
                host_address <= spi_rx_shift;
    end
    assign host_state_sel = host_address[2:0];
    assign signal_lt_1 = signal_const_23 < host_state_sel;
    assign signal_and_632 = signal_or_114 & signal_lt_1;
    assign host_bad_address = signal_and_632 | signal_and_630;
    assign signal_mux_372 = host_bad_address ? signal_const_722 : signal_mux_371;
    assign signal_const_743 = 8'b00110001;
    assign signal_eq_641 = host_command == signal_const_743;
    assign signal_const_744 = 8'b00110000;
    assign signal_eq_642 = host_command == signal_const_744;
    assign signal_or_113 = signal_eq_642 | signal_eq_641;
    assign signal_const_745 = 8'b00100001;
    assign signal_eq_643 = host_command == signal_const_745;
    assign signal_const_746 = 8'b00100000;
    assign signal_eq_644 = host_command == signal_const_746;
    assign signal_or_114 = signal_eq_644 | signal_eq_643;
    assign signal_const_747 = 8'b00010001;
    assign signal_eq_645 = host_command == signal_const_747;
    assign signal_const_748 = 8'b00010000;
    assign signal_eq_646 = host_command == signal_const_748;
    assign signal_or_115 = signal_eq_646 | signal_eq_645;
    assign signal_eq_647 = host_command == signal_const_724;
    assign signal_eq_648 = host_command == signal_const_722;
    assign signal_eq_649 = host_command == signal_const_157;
    assign signal_eq_650 = spi_byte_index == signal_const_16;
    assign signal_and_633 = spi_byte_valid & signal_eq_650;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_command <= signal_const;
        else
            if (signal_and_633)
                host_command <= spi_rx_shift;
    end
    assign signal_eq_651 = host_command == signal_const;
    assign signal_or_116 = signal_eq_651 | signal_eq_649;
    assign signal_or_117 = signal_or_116 | signal_eq_648;
    assign signal_or_118 = signal_or_117 | signal_eq_647;
    assign signal_or_119 = signal_or_118 | signal_or_115;
    assign signal_or_120 = signal_or_119 | signal_or_114;
    assign signal_or_121 = signal_or_120 | signal_or_113;
    assign host_bad_command = ~ signal_or_121;
    assign host_result = host_bad_command ? signal_const_157 : signal_mux_372;
    assign signal_eq_652 = host_result == signal_const;
    assign host_accepted = host_execute & signal_eq_652;
    assign signal_and_634 = host_accepted & signal_eq_642;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_do_write_owners <= gnd;
        else
            host_do_write_owners <= signal_and_634;
    end
    assign signal_and_635 = host_do_write_owners & signal_not_131;
    assign signal_eq_653 = spi_byte_index == signal_const_21;
    assign host_execute = spi_byte_valid & signal_eq_653;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_data_low <= signal_const;
        else
            if (host_execute)
                host_data_low <= spi_rx_shift;
    end
    assign signal_mux_373 = spi_byte_completed ? spi_byte_count : spi_byte_index;
    assign signal_wire_79 = signal_mux_373;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            spi_byte_index <= signal_const_16;
        else
            spi_byte_index <= signal_wire_79;
    end
    assign signal_eq_654 = spi_byte_index == signal_const_20;
    assign signal_wire_80 = spi_byte_completed;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            spi_byte_valid <= gnd;
        else
            spi_byte_valid <= signal_wire_80;
    end
    assign signal_and_636 = spi_byte_valid & signal_eq_654;
    assign signal_select_476 = signal_wire_86[6:6];
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_304 <= gnd;
        else
            signal_reg_304 <= signal_select_476;
    end
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_mosi <= gnd;
        else
            host_mosi <= signal_reg_304;
    end
    assign signal_select_477 = spi_rx_shift[6:0];
    assign signal_cat_53 = { signal_select_477,
                             host_mosi };
    assign signal_add_4 = spi_byte_count + signal_const_19;
    assign signal_add_5 = spi_bit_count + signal_const_19;
    assign signal_mux_374 = spi_sample ? signal_add_5 : spi_bit_count;
    assign signal_mux_375 = spi_cs_n ? signal_const_16 : signal_mux_374;
    assign signal_wire_81 = signal_mux_375;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            spi_bit_count <= signal_const_16;
        else
            spi_bit_count <= signal_wire_81;
    end
    assign signal_eq_655 = spi_bit_count == signal_const_25;
    assign spi_byte_completed = spi_sample & signal_eq_655;
    assign signal_mux_376 = spi_byte_completed ? signal_add_4 : spi_byte_count;
    assign signal_mux_377 = spi_cs_n ? signal_const_16 : signal_mux_376;
    assign signal_wire_82 = signal_mux_377;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            spi_byte_count <= signal_const_16;
        else
            spi_byte_count <= signal_wire_82;
    end
    assign spi_frame_full = spi_byte_count == signal_const_25;
    assign signal_not_137 = ~ spi_frame_full;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            spi_sclk_prev <= gnd;
        else
            spi_sclk_prev <= host_sclk;
    end
    assign signal_not_138 = ~ spi_sclk_prev;
    assign signal_select_478 = signal_wire_86[5:5];
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_305 <= gnd;
        else
            signal_reg_305 <= signal_select_478;
    end
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_sclk <= gnd;
        else
            host_sclk <= signal_reg_305;
    end
    assign spi_selected = ~ spi_cs_n;
    assign signal_and_637 = spi_selected & host_sclk;
    assign spi_rise = signal_and_637 & signal_not_138;
    assign spi_sample = spi_rise & signal_not_137;
    assign signal_mux_378 = spi_sample ? signal_cat_53 : spi_rx_shift;
    assign gnd = 1'b0;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_306 <= gnd;
        else
            signal_reg_306 <= vdd;
    end
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_307 <= gnd;
        else
            signal_reg_307 <= signal_reg_306;
    end
    assign signal_and_638 = signal_reg_307 & host_cs_n;
    assign signal_or_122 = host_ready | signal_and_638;
    assign signal_wire_83 = signal_or_122;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_ready <= gnd;
        else
            host_ready <= signal_wire_83;
    end
    assign signal_not_139 = ~ host_ready;
    assign vdd = 1'b1;
    assign signal_wire_84 = rst_n;
    assign signal_not_140 = ~ signal_wire_84;
    assign signal_wire_85 = clk;
    assign signal_wire_86 = ui_in;
    assign signal_select_479 = signal_wire_86[4:4];
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            signal_reg_308 <= vdd;
        else
            signal_reg_308 <= signal_select_479;
    end
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_cs_n <= vdd;
        else
            host_cs_n <= signal_reg_308;
    end
    assign spi_cs_n = host_cs_n | signal_not_139;
    assign signal_mux_379 = spi_cs_n ? signal_const : signal_mux_378;
    assign signal_wire_87 = signal_mux_379;
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            spi_rx_shift <= signal_const;
        else
            spi_rx_shift <= signal_wire_87;
    end
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_data_high <= signal_const;
        else
            if (signal_and_636)
                host_data_high <= spi_rx_shift;
    end
    assign signal_cat_54 = { host_data_high,
                             host_data_low };
    always @(posedge signal_wire_85) begin
        if (signal_not_140)
            host_uo_owners <= signal_const_2;
        else
            if (signal_and_635)
                host_uo_owners <= signal_cat_54;
    end
    assign signal_select_480 = host_uo_owners[15:14];
    always @* begin
        case (signal_select_480)
        0:
            signal_mux_380 <= signal_select_473;
        1:
            signal_mux_380 <= signal_select_386;
        2:
            signal_mux_380 <= signal_select_299;
        default:
            signal_mux_380 <= signal_select_212;
        endcase
    end
    assign signal_cat_55 = { signal_mux_380,
                             signal_mux_41,
                             signal_mux_40,
                             signal_mux_39,
                             signal_mux_38,
                             signal_mux_37,
                             signal_mux_36,
                             signal_mux_35 };
    assign signal_select_481 = signal_cat_55[7:7];
    assign signal_cat_56 = { signal_select_481,
                             signal_select_90,
                             signal_select_89,
                             signal_select_88,
                             signal_select_87,
                             signal_select_86,
                             host_miso,
                             signal_select_80 };
    assign uo_out = signal_cat_56;
    assign uio_out = signal_cat_1;
    assign uio_oe = signal_cat;

endmodule

