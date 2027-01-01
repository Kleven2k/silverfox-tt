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

    wire signal_const;
    wire signal_select;
    wire signal_select_1;
    wire [1:0] signal_select_2;
    reg signal_mux;
    wire signal_select_3;
    wire signal_select_4;
    wire [1:0] signal_select_5;
    reg signal_mux_1;
    wire signal_select_6;
    wire signal_select_7;
    wire [1:0] signal_select_8;
    reg signal_mux_2;
    wire signal_select_9;
    wire signal_select_10;
    wire [1:0] signal_select_11;
    reg signal_mux_3;
    wire signal_select_12;
    wire signal_select_13;
    wire [1:0] signal_select_14;
    reg signal_mux_4;
    wire signal_select_15;
    wire signal_select_16;
    wire [1:0] signal_select_17;
    reg signal_mux_5;
    wire signal_select_18;
    wire signal_select_19;
    wire [1:0] signal_select_20;
    reg signal_mux_6;
    wire signal_select_21;
    wire signal_select_22;
    wire [1:0] signal_select_23;
    reg signal_mux_7;
    wire [7:0] signal_cat;
    wire signal_select_24;
    wire signal_select_25;
    wire [1:0] signal_select_26;
    reg signal_mux_8;
    wire signal_select_27;
    wire signal_select_28;
    wire [1:0] signal_select_29;
    reg signal_mux_9;
    wire signal_select_30;
    wire signal_select_31;
    wire [1:0] signal_select_32;
    reg signal_mux_10;
    wire signal_select_33;
    wire signal_select_34;
    wire [1:0] signal_select_35;
    reg signal_mux_11;
    wire signal_select_36;
    wire signal_select_37;
    wire [1:0] signal_select_38;
    reg signal_mux_12;
    wire signal_select_39;
    wire signal_select_40;
    wire [1:0] signal_select_41;
    reg signal_mux_13;
    wire signal_select_42;
    wire signal_select_43;
    wire [1:0] signal_select_44;
    reg signal_mux_14;
    wire signal_select_45;
    wire signal_select_46;
    wire [1:0] signal_select_47;
    reg signal_mux_15;
    wire [7:0] signal_cat_1;
    wire signal_select_48;
    wire signal_not;
    wire [7:0] signal_const_32;
    wire [7:0] signal_select_49;
    wire [15:0] signal_const_34;
    wire [1:0] signal_const_35;
    wire [1:0] signal_wire;
    wire [1:0] signal_wire_1;
    reg [1:0] signal_mux_16;
    wire [2:0] signal_cat_2;
    wire [4:0] signal_const_37;
    wire [7:0] signal_cat_3;
    wire [5:0] signal_const_38;
    wire [5:0] signal_wire_2;
    wire [5:0] signal_wire_3;
    reg [5:0] signal_mux_17;
    wire [13:0] signal_cat_4;
    wire [15:0] signal_cat_5;
    wire [15:0] signal_wire_4;
    wire [15:0] signal_wire_5;
    reg [15:0] signal_mux_18;
    reg [7:0] signal_mux_19;
    wire [7:0] signal_wire_6;
    wire [7:0] signal_wire_7;
    reg [7:0] signal_mux_20;
    wire [7:0] signal_wire_8;
    wire [7:0] signal_wire_9;
    reg [7:0] signal_mux_21;
    wire [7:0] signal_wire_10;
    wire [7:0] signal_wire_11;
    reg [7:0] signal_mux_22;
    wire [7:0] signal_wire_12;
    wire [7:0] signal_wire_13;
    reg [7:0] signal_mux_23;
    wire [7:0] signal_wire_14;
    wire [7:0] signal_wire_15;
    reg [7:0] signal_mux_24;
    reg [7:0] signal_mux_25;
    wire [15:0] signal_cat_6;
    wire signal_and;
    reg [15:0] host_uio_owners;
    wire signal_select_50;
    wire [15:0] signal_mux_26;
    wire [15:0] signal_mux_27;
    wire [15:0] signal_mux_28;
    wire [15:0] signal_mux_29;
    wire [15:0] signal_mux_30;
    wire [15:0] signal_mux_31;
    reg [15:0] host_response;
    wire [7:0] signal_select_51;
    reg [7:0] host_result_reg;
    reg [7:0] host_tx_byte;
    wire [7:0] signal_wire_16;
    wire [6:0] signal_select_52;
    wire [7:0] signal_cat_7;
    wire [2:0] signal_const_66;
    wire spi_tx_byte_boundary;
    wire [7:0] signal_mux_32;
    wire signal_not_1;
    wire signal_not_2;
    wire signal_and_1;
    wire spi_fall;
    wire signal_and_2;
    wire [7:0] signal_mux_33;
    wire [7:0] signal_mux_34;
    wire [7:0] signal_wire_17;
    reg [7:0] spi_tx_shift;
    wire signal_select_53;
    wire host_miso;
    wire signal_select_54;
    wire signal_select_55;
    wire signal_select_56;
    wire signal_select_57;
    wire signal_select_58;
    wire signal_select_59;
    wire signal_select_60;
    wire [1:0] signal_select_61;
    reg signal_mux_35;
    wire signal_select_62;
    wire signal_select_63;
    wire [1:0] signal_select_64;
    reg signal_mux_36;
    wire signal_select_65;
    wire signal_select_66;
    wire [1:0] signal_select_67;
    reg signal_mux_37;
    wire signal_select_68;
    wire signal_select_69;
    wire [1:0] signal_select_70;
    reg signal_mux_38;
    wire signal_select_71;
    wire signal_select_72;
    wire [1:0] signal_select_73;
    reg signal_mux_39;
    wire signal_select_74;
    wire signal_select_75;
    wire [1:0] signal_select_76;
    reg signal_mux_40;
    wire signal_select_77;
    wire signal_select_78;
    wire [1:0] signal_select_79;
    reg signal_mux_41;
    wire [7:0] signal_xor;
    wire [7:0] signal_not_3;
    wire [7:0] signal_and_3;
    wire [7:0] signal_or;
    reg [7:0] signal_mux_42;
    wire signal_select_80;
    wire signal_eq;
    wire signal_mux_43;
    wire signal_select_81;
    wire [2:0] signal_const_85;
    wire signal_eq_1;
    wire signal_mux_44;
    wire signal_select_82;
    wire [2:0] signal_const_86;
    wire signal_eq_2;
    wire signal_mux_45;
    wire signal_select_83;
    wire [2:0] signal_const_87;
    wire signal_eq_3;
    wire signal_mux_46;
    wire signal_select_84;
    wire [2:0] signal_const_88;
    wire signal_eq_4;
    wire signal_mux_47;
    wire signal_select_85;
    wire [2:0] signal_const_89;
    wire signal_eq_5;
    wire signal_mux_48;
    wire signal_select_86;
    wire [2:0] signal_const_90;
    wire signal_eq_6;
    wire signal_mux_49;
    wire signal_select_87;
    wire [2:0] signal_const_91;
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
    wire [1:0] signal_const_97;
    wire [1:0] signal_const_98;
    wire signal_and_9;
    wire [1:0] signal_mux_53;
    wire [9:0] signal_const_99;
    wire [9:0] signal_select_88;
    wire signal_eq_10;
    wire signal_not_6;
    wire signal_eq_11;
    wire [2:0] signal_select_89;
    wire signal_eq_12;
    wire signal_or_1;
    wire signal_not_7;
    wire signal_or_2;
    wire [6:0] signal_const_102;
    wire [6:0] signal_select_90;
    wire signal_eq_13;
    wire signal_not_8;
    wire signal_eq_14;
    wire [2:0] signal_select_91;
    wire signal_eq_15;
    wire signal_or_3;
    wire signal_or_4;
    wire [3:0] signal_const_105;
    wire [3:0] signal_select_92;
    wire signal_eq_16;
    wire signal_not_9;
    wire signal_eq_17;
    wire signal_eq_18;
    wire signal_or_5;
    wire signal_not_10;
    wire signal_and_10;
    wire [2:0] signal_select_93;
    wire signal_eq_19;
    wire signal_or_6;
    wire signal_select_94;
    wire signal_select_95;
    wire signal_and_11;
    wire [5:0] signal_select_96;
    wire signal_eq_20;
    wire signal_not_11;
    wire signal_or_7;
    wire [6:0] signal_select_97;
    wire signal_eq_21;
    wire signal_not_12;
    wire [6:0] signal_select_98;
    wire signal_eq_22;
    wire signal_not_13;
    wire [1:0] signal_select_99;
    wire signal_eq_23;
    wire signal_not_14;
    wire signal_eq_24;
    wire signal_eq_25;
    wire signal_eq_26;
    wire signal_or_8;
    wire signal_or_9;
    wire signal_and_12;
    wire signal_eq_27;
    wire [2:0] signal_select_100;
    wire signal_eq_28;
    wire signal_or_10;
    wire signal_or_11;
    wire [5:0] signal_const_118;
    wire signal_eq_29;
    wire signal_and_13;
    reg [15:0] signal_reg;
    wire [5:0] signal_const_119;
    wire signal_eq_30;
    wire signal_and_14;
    reg [15:0] signal_reg_1;
    wire [5:0] signal_const_120;
    wire signal_eq_31;
    wire signal_and_15;
    reg [15:0] signal_reg_2;
    wire [5:0] signal_const_121;
    wire signal_eq_32;
    wire signal_and_16;
    reg [15:0] signal_reg_3;
    wire [5:0] signal_const_122;
    wire signal_eq_33;
    wire signal_and_17;
    reg [15:0] signal_reg_4;
    wire [5:0] signal_const_123;
    wire signal_eq_34;
    wire signal_and_18;
    reg [15:0] signal_reg_5;
    wire [5:0] signal_const_124;
    wire signal_eq_35;
    wire signal_and_19;
    reg [15:0] signal_reg_6;
    wire [5:0] signal_const_125;
    wire signal_eq_36;
    wire signal_and_20;
    reg [15:0] signal_reg_7;
    wire [5:0] signal_const_126;
    wire signal_eq_37;
    wire signal_and_21;
    reg [15:0] signal_reg_8;
    wire [5:0] signal_const_127;
    wire signal_eq_38;
    wire signal_and_22;
    reg [15:0] signal_reg_9;
    wire [5:0] signal_const_128;
    wire signal_eq_39;
    wire signal_and_23;
    reg [15:0] signal_reg_10;
    wire [5:0] signal_const_129;
    wire signal_eq_40;
    wire signal_and_24;
    reg [15:0] signal_reg_11;
    wire [5:0] signal_const_130;
    wire signal_eq_41;
    wire signal_and_25;
    reg [15:0] signal_reg_12;
    wire [5:0] signal_const_131;
    wire signal_eq_42;
    wire signal_and_26;
    reg [15:0] signal_reg_13;
    wire [5:0] signal_const_132;
    wire signal_eq_43;
    wire signal_and_27;
    reg [15:0] signal_reg_14;
    wire [5:0] signal_const_133;
    wire signal_eq_44;
    wire signal_and_28;
    reg [15:0] signal_reg_15;
    wire [5:0] signal_const_134;
    wire signal_eq_45;
    wire signal_and_29;
    reg [15:0] signal_reg_16;
    wire [5:0] signal_const_135;
    wire signal_eq_46;
    wire signal_and_30;
    reg [15:0] signal_reg_17;
    wire [5:0] signal_const_136;
    wire signal_eq_47;
    wire signal_and_31;
    reg [15:0] signal_reg_18;
    wire [5:0] signal_const_137;
    wire signal_eq_48;
    wire signal_and_32;
    reg [15:0] signal_reg_19;
    wire [5:0] signal_const_138;
    wire signal_eq_49;
    wire signal_and_33;
    reg [15:0] signal_reg_20;
    wire [5:0] signal_const_139;
    wire signal_eq_50;
    wire signal_and_34;
    reg [15:0] signal_reg_21;
    wire [5:0] signal_const_140;
    wire signal_eq_51;
    wire signal_and_35;
    reg [15:0] signal_reg_22;
    wire [5:0] signal_const_141;
    wire signal_eq_52;
    wire signal_and_36;
    reg [15:0] signal_reg_23;
    wire [5:0] signal_const_142;
    wire signal_eq_53;
    wire signal_and_37;
    reg [15:0] signal_reg_24;
    wire [5:0] signal_const_143;
    wire signal_eq_54;
    wire signal_and_38;
    reg [15:0] signal_reg_25;
    wire [5:0] signal_const_144;
    wire signal_eq_55;
    wire signal_and_39;
    reg [15:0] signal_reg_26;
    wire [5:0] signal_const_145;
    wire signal_eq_56;
    wire signal_and_40;
    reg [15:0] signal_reg_27;
    wire [5:0] signal_const_146;
    wire signal_eq_57;
    wire signal_and_41;
    reg [15:0] signal_reg_28;
    wire [5:0] signal_const_147;
    wire signal_eq_58;
    wire signal_and_42;
    reg [15:0] signal_reg_29;
    wire [5:0] signal_const_148;
    wire signal_eq_59;
    wire signal_and_43;
    reg [15:0] signal_reg_30;
    wire [5:0] signal_const_149;
    wire signal_eq_60;
    wire signal_and_44;
    reg [15:0] signal_reg_31;
    wire [5:0] signal_const_150;
    wire signal_eq_61;
    wire signal_and_45;
    reg [15:0] signal_reg_32;
    wire [5:0] signal_const_151;
    wire signal_eq_62;
    wire signal_and_46;
    reg [15:0] signal_reg_33;
    wire [5:0] signal_const_152;
    wire signal_eq_63;
    wire signal_and_47;
    reg [15:0] signal_reg_34;
    wire [5:0] signal_const_153;
    wire signal_eq_64;
    wire signal_and_48;
    reg [15:0] signal_reg_35;
    wire [5:0] signal_const_154;
    wire signal_eq_65;
    wire signal_and_49;
    reg [15:0] signal_reg_36;
    wire [5:0] signal_const_155;
    wire signal_eq_66;
    wire signal_and_50;
    reg [15:0] signal_reg_37;
    wire [5:0] signal_const_156;
    wire signal_eq_67;
    wire signal_and_51;
    reg [15:0] signal_reg_38;
    wire [5:0] signal_const_157;
    wire signal_eq_68;
    wire signal_and_52;
    reg [15:0] signal_reg_39;
    wire [5:0] signal_const_158;
    wire signal_eq_69;
    wire signal_and_53;
    reg [15:0] signal_reg_40;
    wire [5:0] signal_const_159;
    wire signal_eq_70;
    wire signal_and_54;
    reg [15:0] signal_reg_41;
    wire [5:0] signal_const_160;
    wire signal_eq_71;
    wire signal_and_55;
    reg [15:0] signal_reg_42;
    wire [5:0] signal_const_161;
    wire signal_eq_72;
    wire signal_and_56;
    reg [15:0] signal_reg_43;
    wire [5:0] signal_const_162;
    wire signal_eq_73;
    wire signal_and_57;
    reg [15:0] signal_reg_44;
    wire [5:0] signal_const_163;
    wire signal_eq_74;
    wire signal_and_58;
    reg [15:0] signal_reg_45;
    wire [5:0] signal_const_164;
    wire signal_eq_75;
    wire signal_and_59;
    reg [15:0] signal_reg_46;
    wire [5:0] signal_const_165;
    wire signal_eq_76;
    wire signal_and_60;
    reg [15:0] signal_reg_47;
    wire [5:0] signal_const_166;
    wire signal_eq_77;
    wire signal_and_61;
    reg [15:0] signal_reg_48;
    wire [5:0] signal_const_167;
    wire signal_eq_78;
    wire signal_and_62;
    reg [15:0] signal_reg_49;
    wire [5:0] signal_const_168;
    wire signal_eq_79;
    wire signal_and_63;
    reg [15:0] signal_reg_50;
    wire [5:0] signal_const_169;
    wire signal_eq_80;
    wire signal_and_64;
    reg [15:0] signal_reg_51;
    wire [5:0] signal_const_170;
    wire signal_eq_81;
    wire signal_and_65;
    reg [15:0] signal_reg_52;
    wire [5:0] signal_const_171;
    wire signal_eq_82;
    wire signal_and_66;
    reg [15:0] signal_reg_53;
    wire [5:0] signal_const_172;
    wire signal_eq_83;
    wire signal_and_67;
    reg [15:0] signal_reg_54;
    wire [5:0] signal_const_173;
    wire signal_eq_84;
    wire signal_and_68;
    reg [15:0] signal_reg_55;
    wire [5:0] signal_const_174;
    wire signal_eq_85;
    wire signal_and_69;
    reg [15:0] signal_reg_56;
    wire [5:0] signal_const_175;
    wire signal_eq_86;
    wire signal_and_70;
    reg [15:0] signal_reg_57;
    wire [5:0] signal_const_176;
    wire signal_eq_87;
    wire signal_and_71;
    reg [15:0] signal_reg_58;
    wire [5:0] signal_const_177;
    wire signal_eq_88;
    wire signal_and_72;
    reg [15:0] signal_reg_59;
    wire [5:0] signal_const_178;
    wire signal_eq_89;
    wire signal_and_73;
    reg [15:0] signal_reg_60;
    wire [5:0] signal_const_179;
    wire signal_eq_90;
    wire signal_and_74;
    reg [15:0] signal_reg_61;
    wire [5:0] signal_const_180;
    wire signal_eq_91;
    wire signal_and_75;
    reg [15:0] signal_reg_62;
    wire signal_eq_92;
    wire signal_and_76;
    wire [15:0] signal_const_182;
    reg [15:0] signal_reg_63;
    wire [5:0] signal_select_101;
    wire signal_not_15;
    wire signal_and_77;
    wire signal_select_102;
    wire signal_select_103;
    wire signal_select_104;
    wire signal_select_105;
    wire signal_select_106;
    wire signal_select_107;
    wire signal_select_108;
    reg [7:0] signal_reg_64;
    reg [7:0] signal_reg_65;
    wire signal_const_186;
    wire signal_eq_93;
    wire [7:0] signal_mux_54;
    wire signal_select_109;
    reg signal_mux_55;
    wire signal_not_16;
    wire signal_and_78;
    wire signal_not_17;
    wire [1:0] signal_select_110;
    reg signal_mux_56;
    wire signal_not_18;
    wire signal_eq_94;
    wire signal_and_79;
    wire signal_or_12;
    wire [5:0] signal_mux_57;
    wire signal_eq_95;
    wire signal_and_80;
    wire signal_and_81;
    wire signal_select_111;
    wire signal_select_112;
    wire signal_select_113;
    wire signal_select_114;
    wire signal_select_115;
    wire signal_select_116;
    wire signal_select_117;
    wire signal_select_118;
    wire signal_eq_96;
    wire [7:0] signal_mux_58;
    wire signal_select_119;
    wire [2:0] signal_select_120;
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
    wire signal_select_121;
    wire signal_eq_103;
    wire signal_mux_61;
    wire signal_select_122;
    wire signal_eq_104;
    wire signal_mux_62;
    wire signal_select_123;
    wire signal_eq_105;
    wire signal_mux_63;
    wire signal_select_124;
    wire signal_eq_106;
    wire signal_mux_64;
    wire signal_select_125;
    wire signal_eq_107;
    wire signal_mux_65;
    wire signal_select_126;
    wire signal_eq_108;
    wire signal_mux_66;
    wire signal_select_127;
    wire signal_eq_109;
    wire signal_mux_67;
    wire signal_not_22;
    wire signal_select_128;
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
    wire [7:0] signal_wire_18;
    reg [7:0] signal_reg_66;
    wire [7:0] signal_xor_2;
    wire [7:0] signal_not_23;
    wire [7:0] signal_and_98;
    wire [7:0] signal_or_14;
    wire [1:0] signal_select_129;
    reg [7:0] signal_mux_73;
    wire signal_select_130;
    wire signal_eq_114;
    wire signal_mux_74;
    wire signal_select_131;
    wire signal_eq_115;
    wire signal_mux_75;
    wire signal_select_132;
    wire signal_eq_116;
    wire signal_mux_76;
    wire signal_select_133;
    wire signal_eq_117;
    wire signal_mux_77;
    wire signal_select_134;
    wire signal_eq_118;
    wire signal_mux_78;
    wire signal_select_135;
    wire signal_eq_119;
    wire signal_mux_79;
    wire signal_select_136;
    wire signal_eq_120;
    wire signal_mux_80;
    wire signal_select_137;
    wire signal_eq_121;
    wire signal_mux_81;
    wire [7:0] signal_cat_10;
    wire signal_select_138;
    wire [7:0] signal_mux_82;
    wire signal_select_139;
    wire signal_mux_83;
    wire signal_not_24;
    wire signal_select_140;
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
    wire [7:0] signal_wire_19;
    reg [7:0] signal_reg_67;
    wire [7:0] signal_const_223;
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
    wire [7:0] signal_wire_20;
    reg [7:0] signal_reg_68;
    wire [7:0] signal_select_141;
    wire [6:0] signal_select_142;
    wire [7:0] signal_cat_11;
    wire [6:0] signal_select_143;
    wire [7:0] signal_cat_12;
    wire [7:0] signal_mux_92;
    wire [6:0] signal_select_144;
    wire [7:0] signal_cat_13;
    wire [6:0] signal_select_145;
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
    wire [7:0] signal_wire_21;
    reg [7:0] signal_reg_69;
    wire [2:0] signal_select_146;
    reg [7:0] signal_mux_99;
    wire [6:0] signal_select_147;
    wire [7:0] signal_cat_15;
    wire [6:0] signal_select_148;
    wire signal_select_149;
    wire signal_select_150;
    wire signal_select_151;
    wire signal_select_152;
    wire signal_select_153;
    wire signal_select_154;
    wire signal_select_155;
    wire signal_select_156;
    wire signal_eq_133;
    wire [7:0] signal_mux_100;
    wire signal_select_157;
    reg signal_mux_101;
    wire [7:0] signal_cat_16;
    wire [7:0] signal_mux_102;
    wire [6:0] signal_select_158;
    wire [7:0] signal_cat_17;
    wire [6:0] signal_select_159;
    wire [7:0] signal_cat_18;
    wire signal_select_160;
    wire signal_eq_134;
    wire [7:0] signal_mux_103;
    wire signal_not_28;
    wire signal_eq_135;
    wire signal_and_124;
    wire signal_and_125;
    wire [7:0] signal_mux_104;
    wire signal_select_161;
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
    wire [7:0] signal_wire_22;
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
    wire [12:0] signal_const_247;
    wire signal_eq_147;
    wire [12:0] signal_const_248;
    wire signal_and_136;
    wire signal_or_22;
    wire [12:0] signal_sub_1;
    wire [12:0] signal_select_162;
    wire signal_eq_148;
    wire signal_not_30;
    wire signal_eq_149;
    wire signal_and_137;
    wire signal_and_138;
    wire [12:0] signal_mux_110;
    wire [12:0] signal_mux_111;
    wire [12:0] signal_wire_23;
    reg [12:0] signal_reg_71;
    wire signal_eq_150;
    wire signal_not_31;
    wire signal_not_32;
    wire signal_and_139;
    wire signal_and_140;
    wire signal_and_141;
    wire [5:0] signal_mux_112;
    wire [2:0] signal_select_163;
    wire signal_eq_151;
    wire [2:0] signal_select_164;
    wire signal_eq_152;
    wire signal_and_142;
    wire signal_not_33;
    wire signal_and_143;
    wire [5:0] signal_mux_113;
    wire [5:0] signal_mux_114;
    wire [5:0] signal_wire_24;
    reg [5:0] signal_reg_72;
    wire [5:0] signal_mux_115;
    reg [15:0] signal_mux_116;
    wire [2:0] signal_select_165;
    reg signal_mux_117;
    wire signal_and_144;
    wire [1:0] signal_mux_118;
    wire signal_eq_153;
    wire signal_and_145;
    wire signal_and_146;
    wire [1:0] signal_mux_119;
    wire [1:0] signal_wire_25;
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
    wire signal_eq_156;
    wire signal_and_152;
    wire signal_and_153;
    wire [7:0] signal_mux_121;
    wire [7:0] signal_wire_26;
    reg [7:0] signal_reg_74;
    wire [7:0] signal_wire_27;
    wire signal_select_166;
    wire [7:0] signal_xor_3;
    wire [7:0] signal_not_35;
    wire [7:0] signal_and_154;
    wire [7:0] signal_or_24;
    reg [7:0] signal_mux_122;
    wire signal_select_167;
    wire signal_eq_157;
    wire signal_mux_123;
    wire signal_select_168;
    wire signal_eq_158;
    wire signal_mux_124;
    wire signal_select_169;
    wire signal_eq_159;
    wire signal_mux_125;
    wire signal_select_170;
    wire signal_eq_160;
    wire signal_mux_126;
    wire signal_select_171;
    wire signal_eq_161;
    wire signal_mux_127;
    wire signal_select_172;
    wire signal_eq_162;
    wire signal_mux_128;
    wire signal_select_173;
    wire signal_eq_163;
    wire signal_mux_129;
    wire signal_select_174;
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
    wire [9:0] signal_select_175;
    wire signal_eq_167;
    wire signal_not_38;
    wire signal_eq_168;
    wire [2:0] signal_select_176;
    wire signal_eq_169;
    wire signal_or_25;
    wire signal_not_39;
    wire signal_or_26;
    wire [6:0] signal_select_177;
    wire signal_eq_170;
    wire signal_not_40;
    wire signal_eq_171;
    wire [2:0] signal_select_178;
    wire signal_eq_172;
    wire signal_or_27;
    wire signal_or_28;
    wire [3:0] signal_select_179;
    wire signal_eq_173;
    wire signal_not_41;
    wire signal_eq_174;
    wire signal_eq_175;
    wire signal_or_29;
    wire signal_not_42;
    wire signal_and_161;
    wire [2:0] signal_select_180;
    wire signal_eq_176;
    wire signal_or_30;
    wire signal_select_181;
    wire signal_select_182;
    wire signal_and_162;
    wire [5:0] signal_select_183;
    wire signal_eq_177;
    wire signal_not_43;
    wire signal_or_31;
    wire [6:0] signal_select_184;
    wire signal_eq_178;
    wire signal_not_44;
    wire [6:0] signal_select_185;
    wire signal_eq_179;
    wire signal_not_45;
    wire [1:0] signal_select_186;
    wire signal_eq_180;
    wire signal_not_46;
    wire signal_eq_181;
    wire signal_eq_182;
    wire signal_eq_183;
    wire signal_or_32;
    wire signal_or_33;
    wire signal_and_163;
    wire signal_eq_184;
    wire [2:0] signal_select_187;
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
    wire [5:0] signal_select_188;
    wire signal_not_47;
    wire signal_and_228;
    wire signal_select_189;
    wire signal_select_190;
    wire signal_select_191;
    wire signal_select_192;
    wire signal_select_193;
    wire signal_select_194;
    wire signal_select_195;
    reg [7:0] signal_reg_139;
    reg [7:0] signal_reg_140;
    wire signal_eq_250;
    wire [7:0] signal_mux_134;
    wire signal_select_196;
    reg signal_mux_135;
    wire signal_not_48;
    wire signal_and_229;
    wire signal_not_49;
    wire [1:0] signal_select_197;
    reg signal_mux_136;
    wire signal_not_50;
    wire signal_eq_251;
    wire signal_and_230;
    wire signal_or_36;
    wire [5:0] signal_mux_137;
    wire signal_eq_252;
    wire signal_and_231;
    wire signal_and_232;
    wire signal_select_198;
    wire signal_select_199;
    wire signal_select_200;
    wire signal_select_201;
    wire signal_select_202;
    wire signal_select_203;
    wire signal_select_204;
    wire signal_select_205;
    wire signal_eq_253;
    wire [7:0] signal_mux_138;
    wire signal_select_206;
    wire [2:0] signal_select_207;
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
    wire signal_select_208;
    wire signal_eq_260;
    wire signal_mux_141;
    wire signal_select_209;
    wire signal_eq_261;
    wire signal_mux_142;
    wire signal_select_210;
    wire signal_eq_262;
    wire signal_mux_143;
    wire signal_select_211;
    wire signal_eq_263;
    wire signal_mux_144;
    wire signal_select_212;
    wire signal_eq_264;
    wire signal_mux_145;
    wire signal_select_213;
    wire signal_eq_265;
    wire signal_mux_146;
    wire signal_select_214;
    wire signal_eq_266;
    wire signal_mux_147;
    wire signal_not_54;
    wire signal_select_215;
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
    wire [7:0] signal_wire_28;
    reg [7:0] signal_reg_141;
    wire [7:0] signal_xor_5;
    wire [7:0] signal_not_55;
    wire [7:0] signal_and_249;
    wire [7:0] signal_or_38;
    wire [1:0] signal_select_216;
    reg [7:0] signal_mux_153;
    wire signal_select_217;
    wire signal_eq_271;
    wire signal_mux_154;
    wire signal_select_218;
    wire signal_eq_272;
    wire signal_mux_155;
    wire signal_select_219;
    wire signal_eq_273;
    wire signal_mux_156;
    wire signal_select_220;
    wire signal_eq_274;
    wire signal_mux_157;
    wire signal_select_221;
    wire signal_eq_275;
    wire signal_mux_158;
    wire signal_select_222;
    wire signal_eq_276;
    wire signal_mux_159;
    wire signal_select_223;
    wire signal_eq_277;
    wire signal_mux_160;
    wire signal_select_224;
    wire signal_eq_278;
    wire signal_mux_161;
    wire [7:0] signal_cat_21;
    wire signal_select_225;
    wire [7:0] signal_mux_162;
    wire signal_select_226;
    wire signal_mux_163;
    wire signal_not_56;
    wire signal_select_227;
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
    wire [7:0] signal_wire_29;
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
    wire [7:0] signal_wire_30;
    reg [7:0] signal_reg_143;
    wire [7:0] signal_select_228;
    wire [6:0] signal_select_229;
    wire [7:0] signal_cat_22;
    wire [6:0] signal_select_230;
    wire [7:0] signal_cat_23;
    wire [7:0] signal_mux_172;
    wire [6:0] signal_select_231;
    wire [7:0] signal_cat_24;
    wire [6:0] signal_select_232;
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
    wire [7:0] signal_wire_31;
    reg [7:0] signal_reg_144;
    wire [2:0] signal_select_233;
    reg [7:0] signal_mux_179;
    wire [6:0] signal_select_234;
    wire [7:0] signal_cat_26;
    wire [6:0] signal_select_235;
    wire signal_select_236;
    wire signal_select_237;
    wire signal_select_238;
    wire signal_select_239;
    wire signal_select_240;
    wire signal_select_241;
    wire signal_select_242;
    wire [7:0] signal_const_408;
    reg [7:0] signal_reg_145;
    reg [7:0] signal_reg_146;
    wire [7:0] signal_and_275;
    wire [7:0] signal_wire_32;
    reg [7:0] signal_reg_147;
    reg [7:0] signal_reg_148;
    wire signal_select_243;
    wire signal_eq_290;
    wire [7:0] signal_mux_180;
    wire signal_select_244;
    reg signal_mux_181;
    wire [7:0] signal_cat_27;
    wire [7:0] signal_mux_182;
    wire [6:0] signal_select_245;
    wire [7:0] signal_cat_28;
    wire [6:0] signal_select_246;
    wire [7:0] signal_cat_29;
    wire signal_select_247;
    wire signal_eq_291;
    wire [7:0] signal_mux_183;
    wire signal_not_60;
    wire signal_eq_292;
    wire signal_and_276;
    wire signal_and_277;
    wire [7:0] signal_mux_184;
    wire signal_select_248;
    wire signal_eq_293;
    wire signal_not_61;
    wire signal_eq_294;
    wire signal_and_278;
    wire signal_and_279;
    wire [7:0] signal_mux_185;
    wire signal_eq_295;
    wire signal_eq_296;
    wire signal_and_280;
    wire signal_and_281;
    wire [7:0] signal_mux_186;
    wire signal_eq_297;
    wire signal_eq_298;
    wire signal_and_282;
    wire signal_and_283;
    wire [7:0] signal_mux_187;
    wire signal_eq_299;
    wire signal_and_284;
    wire [7:0] signal_mux_188;
    wire [7:0] signal_wire_33;
    reg [7:0] signal_reg_149;
    wire signal_eq_300;
    wire signal_eq_301;
    wire signal_and_285;
    wire signal_and_286;
    wire signal_eq_302;
    wire signal_eq_303;
    wire signal_and_287;
    wire signal_or_40;
    wire signal_or_41;
    wire signal_or_42;
    wire signal_or_43;
    wire signal_or_44;
    wire signal_or_45;
    wire [5:0] signal_mux_189;
    wire [5:0] signal_add_1;
    wire signal_eq_304;
    wire signal_and_288;
    wire signal_or_46;
    wire [12:0] signal_sub_3;
    wire [12:0] signal_select_249;
    wire signal_eq_305;
    wire signal_not_62;
    wire signal_eq_306;
    wire signal_and_289;
    wire signal_and_290;
    wire [12:0] signal_mux_190;
    wire [12:0] signal_mux_191;
    wire [12:0] signal_wire_34;
    reg [12:0] signal_reg_150;
    wire signal_eq_307;
    wire signal_not_63;
    wire signal_not_64;
    wire signal_and_291;
    wire signal_and_292;
    wire signal_and_293;
    wire [5:0] signal_mux_192;
    wire [2:0] signal_select_250;
    wire signal_eq_308;
    wire [2:0] signal_select_251;
    wire signal_eq_309;
    wire signal_and_294;
    wire signal_not_65;
    wire signal_and_295;
    wire [5:0] signal_mux_193;
    wire [5:0] signal_mux_194;
    wire [5:0] signal_wire_35;
    reg [5:0] signal_reg_151;
    wire [5:0] signal_mux_195;
    reg [15:0] signal_mux_196;
    wire [2:0] signal_select_252;
    reg signal_mux_197;
    wire signal_and_296;
    wire [1:0] signal_mux_198;
    wire signal_eq_310;
    wire signal_and_297;
    wire signal_and_298;
    wire [1:0] signal_mux_199;
    wire [1:0] signal_wire_36;
    reg [1:0] signal_reg_152;
    wire signal_eq_311;
    wire signal_and_299;
    reg host_do_write_instr;
    wire signal_and_300;
    wire signal_or_47;
    wire signal_not_66;
    wire signal_and_301;
    wire signal_and_302;
    wire signal_and_303;
    wire signal_and_304;
    wire [7:0] signal_mux_200;
    wire signal_eq_312;
    wire signal_eq_313;
    wire signal_and_305;
    reg host_do_write_state;
    wire signal_and_306;
    wire signal_and_307;
    wire [7:0] signal_mux_201;
    wire [7:0] signal_wire_37;
    reg [7:0] signal_reg_153;
    wire [7:0] signal_wire_38;
    wire signal_select_253;
    wire signal_select_254;
    reg host_action_bank;
    wire signal_not_67;
    wire [7:0] signal_const_438;
    wire [7:0] signal_const_439;
    wire [7:0] signal_const_440;
    wire [1:0] signal_const_442;
    wire signal_eq_314;
    wire signal_and_308;
    wire signal_and_309;
    wire signal_or_48;
    wire signal_mux_202;
    wire signal_eq_315;
    wire signal_or_49;
    wire signal_and_310;
    wire signal_mux_203;
    wire signal_wire_39;
    reg host_hold_3;
    wire signal_eq_316;
    wire signal_and_311;
    wire signal_and_312;
    wire signal_or_50;
    wire signal_mux_204;
    wire signal_eq_317;
    wire signal_or_51;
    wire signal_and_313;
    wire signal_mux_205;
    wire signal_wire_40;
    reg host_hold_2;
    wire signal_eq_318;
    wire signal_and_314;
    wire signal_and_315;
    wire signal_or_52;
    wire signal_mux_206;
    wire signal_eq_319;
    wire signal_or_53;
    wire signal_and_316;
    wire signal_mux_207;
    wire signal_wire_41;
    reg host_hold_1;
    wire signal_eq_320;
    wire signal_and_317;
    wire signal_and_318;
    reg host_do_stop;
    wire signal_and_319;
    wire signal_or_54;
    wire signal_mux_208;
    reg [1:0] host_action_core;
    wire signal_eq_321;
    wire signal_and_320;
    reg host_do_resume;
    wire signal_and_321;
    reg host_do_restart;
    wire signal_or_55;
    wire signal_and_322;
    wire signal_mux_209;
    wire signal_wire_42;
    reg host_hold_0;
    reg host_selected_hold;
    wire signal_not_68;
    wire signal_or_56;
    wire signal_or_57;
    wire signal_or_58;
    wire host_bad_hold;
    wire [7:0] signal_mux_210;
    wire [1:0] signal_select_255;
    wire signal_lt;
    wire signal_not_69;
    wire [1:0] signal_select_256;
    wire signal_lt_1;
    wire signal_not_70;
    wire [1:0] signal_select_257;
    wire signal_lt_2;
    wire signal_not_71;
    wire [1:0] signal_select_258;
    wire signal_lt_3;
    wire signal_not_72;
    wire [1:0] signal_select_259;
    wire signal_lt_4;
    wire signal_not_73;
    wire [1:0] signal_select_260;
    wire signal_lt_5;
    wire signal_not_74;
    wire [1:0] signal_select_261;
    wire signal_lt_6;
    wire signal_not_75;
    wire [1:0] signal_select_262;
    wire signal_lt_7;
    wire signal_not_76;
    wire signal_or_59;
    wire signal_or_60;
    wire signal_or_61;
    wire signal_or_62;
    wire signal_or_63;
    wire signal_or_64;
    wire signal_or_65;
    wire signal_and_323;
    wire signal_and_324;
    wire signal_eq_322;
    wire signal_not_77;
    wire signal_or_66;
    wire signal_and_325;
    wire [4:0] signal_select_263;
    wire [2:0] host_state_upper;
    wire signal_eq_323;
    wire signal_not_78;
    wire signal_or_67;
    wire signal_and_326;
    wire signal_and_327;
    wire [15:0] signal_cat_30;
    wire signal_eq_324;
    wire signal_not_79;
    wire [5:0] host_word_addr;
    wire signal_eq_325;
    wire signal_not_80;
    wire signal_or_68;
    wire signal_and_328;
    wire signal_or_69;
    wire signal_or_70;
    wire signal_or_71;
    wire signal_or_72;
    wire host_bad_reserved;
    wire [7:0] signal_mux_211;
    wire signal_lt_8;
    wire signal_and_329;
    wire [2:0] host_state_sel;
    wire signal_lt_9;
    wire signal_and_330;
    wire signal_eq_326;
    wire signal_and_331;
    reg [7:0] host_address;
    wire [1:0] host_core;
    wire host_core_exists;
    wire signal_not_81;
    wire signal_and_332;
    wire signal_or_73;
    wire host_bad_address;
    wire [7:0] signal_mux_212;
    wire [7:0] signal_const_468;
    wire signal_eq_327;
    wire [7:0] signal_const_469;
    wire signal_eq_328;
    wire signal_or_74;
    wire [7:0] signal_const_470;
    wire signal_eq_329;
    wire [7:0] signal_const_471;
    wire signal_eq_330;
    wire signal_or_75;
    wire [7:0] signal_const_472;
    wire signal_eq_331;
    wire [7:0] signal_const_473;
    wire signal_eq_332;
    wire signal_or_76;
    wire signal_eq_333;
    wire signal_eq_334;
    wire signal_eq_335;
    wire signal_eq_336;
    wire signal_and_333;
    reg [7:0] host_command;
    wire signal_eq_337;
    wire signal_or_77;
    wire signal_or_78;
    wire signal_or_79;
    wire signal_or_80;
    wire signal_or_81;
    wire signal_or_82;
    wire host_bad_command;
    wire [7:0] host_result;
    wire signal_eq_338;
    wire host_accepted;
    wire signal_and_334;
    reg host_do_write_owners;
    wire signal_and_335;
    wire signal_eq_339;
    wire host_execute;
    reg [7:0] host_data_low;
    wire [2:0] signal_mux_213;
    wire [2:0] signal_wire_43;
    reg [2:0] spi_byte_index;
    wire signal_eq_340;
    wire signal_wire_44;
    reg spi_byte_valid;
    wire signal_and_336;
    wire signal_select_264;
    reg signal_reg_154;
    reg host_mosi;
    wire [6:0] signal_select_265;
    wire [7:0] signal_cat_31;
    wire [2:0] signal_add_2;
    wire [2:0] signal_add_3;
    wire [2:0] signal_mux_214;
    wire [2:0] signal_mux_215;
    wire [2:0] signal_wire_45;
    reg [2:0] spi_bit_count;
    wire signal_eq_341;
    wire spi_byte_completed;
    wire [2:0] signal_mux_216;
    wire [2:0] signal_mux_217;
    wire [2:0] signal_wire_46;
    reg [2:0] spi_byte_count;
    wire spi_frame_full;
    wire signal_not_82;
    reg spi_sclk_prev;
    wire signal_not_83;
    wire signal_select_266;
    reg signal_reg_155;
    reg host_sclk;
    wire spi_selected;
    wire signal_and_337;
    wire spi_rise;
    wire spi_sample;
    wire [7:0] signal_mux_218;
    wire gnd;
    reg signal_reg_156;
    reg signal_reg_157;
    wire signal_and_338;
    wire signal_or_83;
    wire signal_wire_47;
    reg host_ready;
    wire signal_not_84;
    wire vdd;
    wire signal_wire_48;
    wire signal_not_85;
    wire signal_wire_49;
    wire [7:0] signal_wire_50;
    wire signal_select_267;
    reg signal_reg_158;
    reg host_cs_n;
    wire spi_cs_n;
    wire [7:0] signal_mux_219;
    wire [7:0] signal_wire_51;
    reg [7:0] spi_rx_shift;
    reg [7:0] host_data_high;
    wire [15:0] signal_cat_32;
    reg [15:0] host_uo_owners;
    wire [1:0] signal_select_268;
    reg signal_mux_220;
    wire [7:0] signal_cat_33;
    wire signal_select_269;
    wire [7:0] signal_cat_34;
    assign signal_const = 1'b0;
    assign signal_select = signal_wire_6[0:0];
    assign signal_select_1 = signal_wire_7[0:0];
    assign signal_select_2 = host_uio_owners[1:0];
    always @* begin
        case (signal_select_2)
        0:
            signal_mux <= signal_select_1;
        1:
            signal_mux <= signal_select;
        2:
            signal_mux <= signal_const;
        default:
            signal_mux <= signal_const;
        endcase
    end
    assign signal_select_3 = signal_wire_6[1:1];
    assign signal_select_4 = signal_wire_7[1:1];
    assign signal_select_5 = host_uio_owners[3:2];
    always @* begin
        case (signal_select_5)
        0:
            signal_mux_1 <= signal_select_4;
        1:
            signal_mux_1 <= signal_select_3;
        2:
            signal_mux_1 <= signal_const;
        default:
            signal_mux_1 <= signal_const;
        endcase
    end
    assign signal_select_6 = signal_wire_6[2:2];
    assign signal_select_7 = signal_wire_7[2:2];
    assign signal_select_8 = host_uio_owners[5:4];
    always @* begin
        case (signal_select_8)
        0:
            signal_mux_2 <= signal_select_7;
        1:
            signal_mux_2 <= signal_select_6;
        2:
            signal_mux_2 <= signal_const;
        default:
            signal_mux_2 <= signal_const;
        endcase
    end
    assign signal_select_9 = signal_wire_6[3:3];
    assign signal_select_10 = signal_wire_7[3:3];
    assign signal_select_11 = host_uio_owners[7:6];
    always @* begin
        case (signal_select_11)
        0:
            signal_mux_3 <= signal_select_10;
        1:
            signal_mux_3 <= signal_select_9;
        2:
            signal_mux_3 <= signal_const;
        default:
            signal_mux_3 <= signal_const;
        endcase
    end
    assign signal_select_12 = signal_wire_6[4:4];
    assign signal_select_13 = signal_wire_7[4:4];
    assign signal_select_14 = host_uio_owners[9:8];
    always @* begin
        case (signal_select_14)
        0:
            signal_mux_4 <= signal_select_13;
        1:
            signal_mux_4 <= signal_select_12;
        2:
            signal_mux_4 <= signal_const;
        default:
            signal_mux_4 <= signal_const;
        endcase
    end
    assign signal_select_15 = signal_wire_6[5:5];
    assign signal_select_16 = signal_wire_7[5:5];
    assign signal_select_17 = host_uio_owners[11:10];
    always @* begin
        case (signal_select_17)
        0:
            signal_mux_5 <= signal_select_16;
        1:
            signal_mux_5 <= signal_select_15;
        2:
            signal_mux_5 <= signal_const;
        default:
            signal_mux_5 <= signal_const;
        endcase
    end
    assign signal_select_18 = signal_wire_6[6:6];
    assign signal_select_19 = signal_wire_7[6:6];
    assign signal_select_20 = host_uio_owners[13:12];
    always @* begin
        case (signal_select_20)
        0:
            signal_mux_6 <= signal_select_19;
        1:
            signal_mux_6 <= signal_select_18;
        2:
            signal_mux_6 <= signal_const;
        default:
            signal_mux_6 <= signal_const;
        endcase
    end
    assign signal_select_21 = signal_wire_6[7:7];
    assign signal_select_22 = signal_wire_7[7:7];
    assign signal_select_23 = host_uio_owners[15:14];
    always @* begin
        case (signal_select_23)
        0:
            signal_mux_7 <= signal_select_22;
        1:
            signal_mux_7 <= signal_select_21;
        2:
            signal_mux_7 <= signal_const;
        default:
            signal_mux_7 <= signal_const;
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
    assign signal_select_24 = signal_wire_8[0:0];
    assign signal_select_25 = signal_wire_9[0:0];
    assign signal_select_26 = host_uio_owners[1:0];
    always @* begin
        case (signal_select_26)
        0:
            signal_mux_8 <= signal_select_25;
        1:
            signal_mux_8 <= signal_select_24;
        2:
            signal_mux_8 <= signal_const;
        default:
            signal_mux_8 <= signal_const;
        endcase
    end
    assign signal_select_27 = signal_wire_8[1:1];
    assign signal_select_28 = signal_wire_9[1:1];
    assign signal_select_29 = host_uio_owners[3:2];
    always @* begin
        case (signal_select_29)
        0:
            signal_mux_9 <= signal_select_28;
        1:
            signal_mux_9 <= signal_select_27;
        2:
            signal_mux_9 <= signal_const;
        default:
            signal_mux_9 <= signal_const;
        endcase
    end
    assign signal_select_30 = signal_wire_8[2:2];
    assign signal_select_31 = signal_wire_9[2:2];
    assign signal_select_32 = host_uio_owners[5:4];
    always @* begin
        case (signal_select_32)
        0:
            signal_mux_10 <= signal_select_31;
        1:
            signal_mux_10 <= signal_select_30;
        2:
            signal_mux_10 <= signal_const;
        default:
            signal_mux_10 <= signal_const;
        endcase
    end
    assign signal_select_33 = signal_wire_8[3:3];
    assign signal_select_34 = signal_wire_9[3:3];
    assign signal_select_35 = host_uio_owners[7:6];
    always @* begin
        case (signal_select_35)
        0:
            signal_mux_11 <= signal_select_34;
        1:
            signal_mux_11 <= signal_select_33;
        2:
            signal_mux_11 <= signal_const;
        default:
            signal_mux_11 <= signal_const;
        endcase
    end
    assign signal_select_36 = signal_wire_8[4:4];
    assign signal_select_37 = signal_wire_9[4:4];
    assign signal_select_38 = host_uio_owners[9:8];
    always @* begin
        case (signal_select_38)
        0:
            signal_mux_12 <= signal_select_37;
        1:
            signal_mux_12 <= signal_select_36;
        2:
            signal_mux_12 <= signal_const;
        default:
            signal_mux_12 <= signal_const;
        endcase
    end
    assign signal_select_39 = signal_wire_8[5:5];
    assign signal_select_40 = signal_wire_9[5:5];
    assign signal_select_41 = host_uio_owners[11:10];
    always @* begin
        case (signal_select_41)
        0:
            signal_mux_13 <= signal_select_40;
        1:
            signal_mux_13 <= signal_select_39;
        2:
            signal_mux_13 <= signal_const;
        default:
            signal_mux_13 <= signal_const;
        endcase
    end
    assign signal_select_42 = signal_wire_8[6:6];
    assign signal_select_43 = signal_wire_9[6:6];
    assign signal_select_44 = host_uio_owners[13:12];
    always @* begin
        case (signal_select_44)
        0:
            signal_mux_14 <= signal_select_43;
        1:
            signal_mux_14 <= signal_select_42;
        2:
            signal_mux_14 <= signal_const;
        default:
            signal_mux_14 <= signal_const;
        endcase
    end
    assign signal_select_45 = signal_wire_8[7:7];
    assign signal_select_46 = signal_wire_9[7:7];
    assign signal_select_47 = host_uio_owners[15:14];
    always @* begin
        case (signal_select_47)
        0:
            signal_mux_15 <= signal_select_46;
        1:
            signal_mux_15 <= signal_select_45;
        2:
            signal_mux_15 <= signal_const;
        default:
            signal_mux_15 <= signal_const;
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
    assign signal_select_48 = signal_cat_33[0:0];
    assign signal_not = ~ spi_cs_n;
    assign signal_const_32 = 8'b00000000;
    assign signal_select_49 = host_response[7:0];
    assign signal_const_34 = 16'b0000000000000000;
    assign signal_const_35 = 2'b00;
    assign signal_wire = signal_reg_73;
    assign signal_wire_1 = signal_reg_152;
    always @* begin
        case (host_core)
        0:
            signal_mux_16 <= signal_wire_1;
        1:
            signal_mux_16 <= signal_wire;
        2:
            signal_mux_16 <= signal_const_35;
        default:
            signal_mux_16 <= signal_const_35;
        endcase
    end
    assign signal_cat_2 = { host_selected_hold,
                            signal_mux_16 };
    assign signal_const_37 = 5'b00000;
    assign signal_cat_3 = { signal_const_37,
                            signal_cat_2 };
    assign signal_const_38 = 6'b000000;
    assign signal_wire_2 = signal_reg_72;
    assign signal_wire_3 = signal_reg_151;
    always @* begin
        case (host_core)
        0:
            signal_mux_17 <= signal_wire_3;
        1:
            signal_mux_17 <= signal_wire_2;
        2:
            signal_mux_17 <= signal_const_38;
        default:
            signal_mux_17 <= signal_const_38;
        endcase
    end
    assign signal_cat_4 = { signal_mux_17,
                            signal_cat_3 };
    assign signal_cat_5 = { signal_const_35,
                            signal_cat_4 };
    assign signal_wire_4 = signal_mux_116;
    assign signal_wire_5 = signal_mux_196;
    always @* begin
        case (host_core)
        0:
            signal_mux_18 <= signal_wire_5;
        1:
            signal_mux_18 <= signal_wire_4;
        2:
            signal_mux_18 <= signal_const_34;
        default:
            signal_mux_18 <= signal_const_34;
        endcase
    end
    always @* begin
        case (host_core)
        0:
            signal_mux_19 <= signal_wire_38;
        1:
            signal_mux_19 <= signal_wire_27;
        2:
            signal_mux_19 <= signal_const_32;
        default:
            signal_mux_19 <= signal_const_32;
        endcase
    end
    assign signal_wire_6 = signal_reg_66;
    assign signal_wire_7 = signal_reg_141;
    always @* begin
        case (host_core)
        0:
            signal_mux_20 <= signal_wire_7;
        1:
            signal_mux_20 <= signal_wire_6;
        2:
            signal_mux_20 <= signal_const_32;
        default:
            signal_mux_20 <= signal_const_32;
        endcase
    end
    assign signal_wire_8 = signal_reg_67;
    assign signal_wire_9 = signal_reg_142;
    always @* begin
        case (host_core)
        0:
            signal_mux_21 <= signal_wire_9;
        1:
            signal_mux_21 <= signal_wire_8;
        2:
            signal_mux_21 <= signal_const_32;
        default:
            signal_mux_21 <= signal_const_32;
        endcase
    end
    assign signal_wire_10 = signal_reg_68;
    assign signal_wire_11 = signal_reg_143;
    always @* begin
        case (host_core)
        0:
            signal_mux_22 <= signal_wire_11;
        1:
            signal_mux_22 <= signal_wire_10;
        2:
            signal_mux_22 <= signal_const_32;
        default:
            signal_mux_22 <= signal_const_32;
        endcase
    end
    assign signal_wire_12 = signal_reg_69;
    assign signal_wire_13 = signal_reg_144;
    always @* begin
        case (host_core)
        0:
            signal_mux_23 <= signal_wire_13;
        1:
            signal_mux_23 <= signal_wire_12;
        2:
            signal_mux_23 <= signal_const_32;
        default:
            signal_mux_23 <= signal_const_32;
        endcase
    end
    assign signal_wire_14 = signal_reg_70;
    assign signal_wire_15 = signal_reg_149;
    always @* begin
        case (host_core)
        0:
            signal_mux_24 <= signal_wire_15;
        1:
            signal_mux_24 <= signal_wire_14;
        2:
            signal_mux_24 <= signal_const_32;
        default:
            signal_mux_24 <= signal_const_32;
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
            signal_mux_25 <= signal_const_32;
        default:
            signal_mux_25 <= signal_const_32;
        endcase
    end
    assign signal_cat_6 = { signal_const_32,
                            signal_mux_25 };
    assign signal_and = host_do_write_owners & host_action_bank;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_uio_owners <= signal_const_34;
        else
            if (signal_and)
                host_uio_owners <= signal_cat_32;
    end
    assign signal_select_50 = host_address[0:0];
    assign signal_mux_26 = signal_select_50 ? host_uio_owners : host_uo_owners;
    assign signal_mux_27 = signal_eq_327 ? signal_mux_26 : signal_const_34;
    assign signal_mux_28 = signal_eq_330 ? signal_cat_6 : signal_mux_27;
    assign signal_mux_29 = signal_eq_331 ? signal_mux_18 : signal_mux_28;
    assign signal_mux_30 = signal_eq_337 ? signal_cat_5 : signal_mux_29;
    assign signal_mux_31 = signal_eq_338 ? signal_mux_30 : signal_const_34;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_response <= signal_const_34;
        else
            if (host_execute)
                host_response <= signal_mux_31;
    end
    assign signal_select_51 = host_response[15:8];
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_result_reg <= signal_const_32;
        else
            if (host_execute)
                host_result_reg <= host_result;
    end
    always @* begin
        case (spi_byte_count)
        0:
            host_tx_byte <= signal_const_32;
        1:
            host_tx_byte <= signal_const_32;
        2:
            host_tx_byte <= signal_const_32;
        3:
            host_tx_byte <= signal_const_32;
        4:
            host_tx_byte <= host_result_reg;
        5:
            host_tx_byte <= signal_select_51;
        6:
            host_tx_byte <= signal_select_49;
        default:
            host_tx_byte <= signal_const_32;
        endcase
    end
    assign signal_wire_16 = host_tx_byte;
    assign signal_select_52 = spi_tx_shift[6:0];
    assign signal_cat_7 = { signal_select_52,
                            gnd };
    assign signal_const_66 = 3'b000;
    assign spi_tx_byte_boundary = spi_bit_count == signal_const_66;
    assign signal_mux_32 = spi_tx_byte_boundary ? signal_wire_16 : signal_cat_7;
    assign signal_not_1 = ~ spi_frame_full;
    assign signal_not_2 = ~ host_sclk;
    assign signal_and_1 = spi_selected & signal_not_2;
    assign spi_fall = signal_and_1 & spi_sclk_prev;
    assign signal_and_2 = spi_fall & signal_not_1;
    assign signal_mux_33 = signal_and_2 ? signal_mux_32 : spi_tx_shift;
    assign signal_mux_34 = spi_cs_n ? signal_wire_16 : signal_mux_33;
    assign signal_wire_17 = signal_mux_34;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            spi_tx_shift <= signal_const_32;
        else
            spi_tx_shift <= signal_wire_17;
    end
    assign signal_select_53 = spi_tx_shift[7:7];
    assign host_miso = signal_select_53 & signal_not;
    assign signal_select_54 = signal_cat_33[2:2];
    assign signal_select_55 = signal_cat_33[3:3];
    assign signal_select_56 = signal_cat_33[4:4];
    assign signal_select_57 = signal_cat_33[5:5];
    assign signal_select_58 = signal_cat_33[6:6];
    assign signal_select_59 = signal_wire_27[0:0];
    assign signal_select_60 = signal_wire_38[0:0];
    assign signal_select_61 = host_uo_owners[1:0];
    always @* begin
        case (signal_select_61)
        0:
            signal_mux_35 <= signal_select_60;
        1:
            signal_mux_35 <= signal_select_59;
        2:
            signal_mux_35 <= signal_const;
        default:
            signal_mux_35 <= signal_const;
        endcase
    end
    assign signal_select_62 = signal_wire_27[1:1];
    assign signal_select_63 = signal_wire_38[1:1];
    assign signal_select_64 = host_uo_owners[3:2];
    always @* begin
        case (signal_select_64)
        0:
            signal_mux_36 <= signal_select_63;
        1:
            signal_mux_36 <= signal_select_62;
        2:
            signal_mux_36 <= signal_const;
        default:
            signal_mux_36 <= signal_const;
        endcase
    end
    assign signal_select_65 = signal_wire_27[2:2];
    assign signal_select_66 = signal_wire_38[2:2];
    assign signal_select_67 = host_uo_owners[5:4];
    always @* begin
        case (signal_select_67)
        0:
            signal_mux_37 <= signal_select_66;
        1:
            signal_mux_37 <= signal_select_65;
        2:
            signal_mux_37 <= signal_const;
        default:
            signal_mux_37 <= signal_const;
        endcase
    end
    assign signal_select_68 = signal_wire_27[3:3];
    assign signal_select_69 = signal_wire_38[3:3];
    assign signal_select_70 = host_uo_owners[7:6];
    always @* begin
        case (signal_select_70)
        0:
            signal_mux_38 <= signal_select_69;
        1:
            signal_mux_38 <= signal_select_68;
        2:
            signal_mux_38 <= signal_const;
        default:
            signal_mux_38 <= signal_const;
        endcase
    end
    assign signal_select_71 = signal_wire_27[4:4];
    assign signal_select_72 = signal_wire_38[4:4];
    assign signal_select_73 = host_uo_owners[9:8];
    always @* begin
        case (signal_select_73)
        0:
            signal_mux_39 <= signal_select_72;
        1:
            signal_mux_39 <= signal_select_71;
        2:
            signal_mux_39 <= signal_const;
        default:
            signal_mux_39 <= signal_const;
        endcase
    end
    assign signal_select_74 = signal_wire_27[5:5];
    assign signal_select_75 = signal_wire_38[5:5];
    assign signal_select_76 = host_uo_owners[11:10];
    always @* begin
        case (signal_select_76)
        0:
            signal_mux_40 <= signal_select_75;
        1:
            signal_mux_40 <= signal_select_74;
        2:
            signal_mux_40 <= signal_const;
        default:
            signal_mux_40 <= signal_const;
        endcase
    end
    assign signal_select_77 = signal_wire_27[6:6];
    assign signal_select_78 = signal_wire_38[6:6];
    assign signal_select_79 = host_uo_owners[13:12];
    always @* begin
        case (signal_select_79)
        0:
            signal_mux_41 <= signal_select_78;
        1:
            signal_mux_41 <= signal_select_77;
        2:
            signal_mux_41 <= signal_const;
        default:
            signal_mux_41 <= signal_const;
        endcase
    end
    assign signal_xor = signal_reg_74 ^ signal_select_141;
    assign signal_not_3 = ~ signal_select_141;
    assign signal_and_3 = signal_reg_74 & signal_not_3;
    assign signal_or = signal_reg_74 | signal_select_141;
    always @* begin
        case (signal_select_129)
        0:
            signal_mux_42 <= signal_select_141;
        1:
            signal_mux_42 <= signal_or;
        2:
            signal_mux_42 <= signal_and_3;
        default:
            signal_mux_42 <= signal_xor;
        endcase
    end
    assign signal_select_80 = signal_reg_74[0:0];
    assign signal_eq = signal_select_163 == signal_const_66;
    assign signal_mux_43 = signal_eq ? signal_mux_83 : signal_select_80;
    assign signal_select_81 = signal_reg_74[1:1];
    assign signal_const_85 = 3'b001;
    assign signal_eq_1 = signal_select_163 == signal_const_85;
    assign signal_mux_44 = signal_eq_1 ? signal_mux_83 : signal_select_81;
    assign signal_select_82 = signal_reg_74[2:2];
    assign signal_const_86 = 3'b010;
    assign signal_eq_2 = signal_select_163 == signal_const_86;
    assign signal_mux_45 = signal_eq_2 ? signal_mux_83 : signal_select_82;
    assign signal_select_83 = signal_reg_74[3:3];
    assign signal_const_87 = 3'b011;
    assign signal_eq_3 = signal_select_163 == signal_const_87;
    assign signal_mux_46 = signal_eq_3 ? signal_mux_83 : signal_select_83;
    assign signal_select_84 = signal_reg_74[4:4];
    assign signal_const_88 = 3'b100;
    assign signal_eq_4 = signal_select_163 == signal_const_88;
    assign signal_mux_47 = signal_eq_4 ? signal_mux_83 : signal_select_84;
    assign signal_select_85 = signal_reg_74[5:5];
    assign signal_const_89 = 3'b101;
    assign signal_eq_5 = signal_select_163 == signal_const_89;
    assign signal_mux_48 = signal_eq_5 ? signal_mux_83 : signal_select_85;
    assign signal_select_86 = signal_reg_74[6:6];
    assign signal_const_90 = 3'b110;
    assign signal_eq_6 = signal_select_163 == signal_const_90;
    assign signal_mux_49 = signal_eq_6 ? signal_mux_83 : signal_select_86;
    assign signal_select_87 = signal_reg_74[7:7];
    assign signal_const_91 = 3'b111;
    assign signal_eq_7 = signal_select_163 == signal_const_91;
    assign signal_mux_50 = signal_eq_7 ? signal_mux_83 : signal_select_87;
    assign signal_cat_8 = { signal_mux_50,
                            signal_mux_49,
                            signal_mux_48,
                            signal_mux_47,
                            signal_mux_46,
                            signal_mux_45,
                            signal_mux_44,
                            signal_mux_43 };
    assign signal_and_4 = signal_eq_135 & signal_select_156;
    assign signal_and_5 = signal_and_150 & signal_and_4;
    assign signal_mux_51 = signal_and_5 ? signal_cat_8 : signal_reg_74;
    assign signal_eq_8 = signal_select_163 == signal_const_91;
    assign signal_and_6 = signal_eq_139 & signal_eq_8;
    assign signal_and_7 = signal_and_150 & signal_and_6;
    assign signal_mux_52 = signal_and_7 ? signal_mux_99 : signal_mux_51;
    assign signal_eq_9 = signal_select_163 == signal_const_89;
    assign signal_and_8 = signal_eq_141 & signal_eq_9;
    assign signal_not_4 = ~ signal_mux_117;
    assign signal_not_5 = ~ signal_not_31;
    assign signal_const_97 = 2'b10;
    assign signal_const_98 = 2'b01;
    assign signal_and_9 = signal_and_150 & signal_and_142;
    assign signal_mux_53 = signal_and_9 ? signal_const_98 : signal_reg_73;
    assign signal_const_99 = 10'b0000000000;
    assign signal_select_88 = signal_mux_116[9:0];
    assign signal_eq_10 = signal_select_88 == signal_const_99;
    assign signal_not_6 = ~ signal_eq_10;
    assign signal_eq_11 = signal_select_89 == signal_const_85;
    assign signal_select_89 = signal_mux_116[12:10];
    assign signal_eq_12 = signal_select_89 == signal_const_66;
    assign signal_or_1 = signal_eq_12 | signal_eq_11;
    assign signal_not_7 = ~ signal_or_1;
    assign signal_or_2 = signal_not_7 | signal_not_6;
    assign signal_const_102 = 7'b0000000;
    assign signal_select_90 = signal_mux_116[9:3];
    assign signal_eq_13 = signal_select_90 == signal_const_102;
    assign signal_not_8 = ~ signal_eq_13;
    assign signal_eq_14 = signal_select_91 == signal_const_88;
    assign signal_select_91 = signal_mux_116[12:10];
    assign signal_eq_15 = signal_select_91 == signal_const_87;
    assign signal_or_3 = signal_eq_15 | signal_eq_14;
    assign signal_or_4 = signal_or_3 | signal_not_8;
    assign signal_const_105 = 4'b0000;
    assign signal_select_92 = signal_mux_116[9:6];
    assign signal_eq_16 = signal_select_92 == signal_const_105;
    assign signal_not_9 = ~ signal_eq_16;
    assign signal_eq_17 = signal_select_93 == signal_const_90;
    assign signal_eq_18 = signal_select_93 == signal_const_89;
    assign signal_or_5 = signal_eq_18 | signal_eq_17;
    assign signal_not_10 = ~ signal_or_5;
    assign signal_and_10 = signal_not_10 & signal_not_9;
    assign signal_select_93 = signal_mux_116[12:10];
    assign signal_eq_19 = signal_select_93 == signal_const_91;
    assign signal_or_6 = signal_eq_19 | signal_and_10;
    assign signal_select_94 = signal_mux_116[3:3];
    assign signal_select_95 = signal_mux_116[2:2];
    assign signal_and_11 = signal_select_95 & signal_select_94;
    assign signal_select_96 = signal_mux_116[9:4];
    assign signal_eq_20 = signal_select_96 == signal_const_38;
    assign signal_not_11 = ~ signal_eq_20;
    assign signal_or_7 = signal_not_11 | signal_and_11;
    assign signal_select_97 = signal_mux_116[9:3];
    assign signal_eq_21 = signal_select_97 == signal_const_102;
    assign signal_not_12 = ~ signal_eq_21;
    assign signal_select_98 = signal_mux_116[9:3];
    assign signal_eq_22 = signal_select_98 == signal_const_102;
    assign signal_not_13 = ~ signal_eq_22;
    assign signal_select_99 = signal_mux_116[9:8];
    assign signal_eq_23 = signal_select_99 == signal_const_35;
    assign signal_not_14 = ~ signal_eq_23;
    assign signal_eq_24 = signal_select_100 == signal_const_86;
    assign signal_eq_25 = signal_select_100 == signal_const_85;
    assign signal_eq_26 = signal_select_100 == signal_const_66;
    assign signal_or_8 = signal_eq_26 | signal_eq_25;
    assign signal_or_9 = signal_or_8 | signal_eq_24;
    assign signal_and_12 = signal_or_9 & signal_not_14;
    assign signal_eq_27 = signal_select_100 == signal_const_91;
    assign signal_select_100 = signal_mux_116[12:10];
    assign signal_eq_28 = signal_select_100 == signal_const_90;
    assign signal_or_10 = signal_eq_28 | signal_eq_27;
    assign signal_or_11 = signal_or_10 | signal_and_12;
    assign signal_const_118 = 6'b111111;
    assign signal_eq_29 = host_word_addr == signal_const_118;
    assign signal_and_13 = signal_and_147 & signal_eq_29;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg <= signal_const_182;
        else
            if (signal_and_13)
                signal_reg <= signal_cat_32;
    end
    assign signal_const_119 = 6'b111110;
    assign signal_eq_30 = host_word_addr == signal_const_119;
    assign signal_and_14 = signal_and_147 & signal_eq_30;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_1 <= signal_const_182;
        else
            if (signal_and_14)
                signal_reg_1 <= signal_cat_32;
    end
    assign signal_const_120 = 6'b111101;
    assign signal_eq_31 = host_word_addr == signal_const_120;
    assign signal_and_15 = signal_and_147 & signal_eq_31;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_2 <= signal_const_182;
        else
            if (signal_and_15)
                signal_reg_2 <= signal_cat_32;
    end
    assign signal_const_121 = 6'b111100;
    assign signal_eq_32 = host_word_addr == signal_const_121;
    assign signal_and_16 = signal_and_147 & signal_eq_32;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_3 <= signal_const_182;
        else
            if (signal_and_16)
                signal_reg_3 <= signal_cat_32;
    end
    assign signal_const_122 = 6'b111011;
    assign signal_eq_33 = host_word_addr == signal_const_122;
    assign signal_and_17 = signal_and_147 & signal_eq_33;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_4 <= signal_const_182;
        else
            if (signal_and_17)
                signal_reg_4 <= signal_cat_32;
    end
    assign signal_const_123 = 6'b111010;
    assign signal_eq_34 = host_word_addr == signal_const_123;
    assign signal_and_18 = signal_and_147 & signal_eq_34;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_5 <= signal_const_182;
        else
            if (signal_and_18)
                signal_reg_5 <= signal_cat_32;
    end
    assign signal_const_124 = 6'b111001;
    assign signal_eq_35 = host_word_addr == signal_const_124;
    assign signal_and_19 = signal_and_147 & signal_eq_35;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_6 <= signal_const_182;
        else
            if (signal_and_19)
                signal_reg_6 <= signal_cat_32;
    end
    assign signal_const_125 = 6'b111000;
    assign signal_eq_36 = host_word_addr == signal_const_125;
    assign signal_and_20 = signal_and_147 & signal_eq_36;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_7 <= signal_const_182;
        else
            if (signal_and_20)
                signal_reg_7 <= signal_cat_32;
    end
    assign signal_const_126 = 6'b110111;
    assign signal_eq_37 = host_word_addr == signal_const_126;
    assign signal_and_21 = signal_and_147 & signal_eq_37;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_8 <= signal_const_182;
        else
            if (signal_and_21)
                signal_reg_8 <= signal_cat_32;
    end
    assign signal_const_127 = 6'b110110;
    assign signal_eq_38 = host_word_addr == signal_const_127;
    assign signal_and_22 = signal_and_147 & signal_eq_38;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_9 <= signal_const_182;
        else
            if (signal_and_22)
                signal_reg_9 <= signal_cat_32;
    end
    assign signal_const_128 = 6'b110101;
    assign signal_eq_39 = host_word_addr == signal_const_128;
    assign signal_and_23 = signal_and_147 & signal_eq_39;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_10 <= signal_const_182;
        else
            if (signal_and_23)
                signal_reg_10 <= signal_cat_32;
    end
    assign signal_const_129 = 6'b110100;
    assign signal_eq_40 = host_word_addr == signal_const_129;
    assign signal_and_24 = signal_and_147 & signal_eq_40;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_11 <= signal_const_182;
        else
            if (signal_and_24)
                signal_reg_11 <= signal_cat_32;
    end
    assign signal_const_130 = 6'b110011;
    assign signal_eq_41 = host_word_addr == signal_const_130;
    assign signal_and_25 = signal_and_147 & signal_eq_41;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_12 <= signal_const_182;
        else
            if (signal_and_25)
                signal_reg_12 <= signal_cat_32;
    end
    assign signal_const_131 = 6'b110010;
    assign signal_eq_42 = host_word_addr == signal_const_131;
    assign signal_and_26 = signal_and_147 & signal_eq_42;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_13 <= signal_const_182;
        else
            if (signal_and_26)
                signal_reg_13 <= signal_cat_32;
    end
    assign signal_const_132 = 6'b110001;
    assign signal_eq_43 = host_word_addr == signal_const_132;
    assign signal_and_27 = signal_and_147 & signal_eq_43;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_14 <= signal_const_182;
        else
            if (signal_and_27)
                signal_reg_14 <= signal_cat_32;
    end
    assign signal_const_133 = 6'b110000;
    assign signal_eq_44 = host_word_addr == signal_const_133;
    assign signal_and_28 = signal_and_147 & signal_eq_44;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_15 <= signal_const_182;
        else
            if (signal_and_28)
                signal_reg_15 <= signal_cat_32;
    end
    assign signal_const_134 = 6'b101111;
    assign signal_eq_45 = host_word_addr == signal_const_134;
    assign signal_and_29 = signal_and_147 & signal_eq_45;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_16 <= signal_const_182;
        else
            if (signal_and_29)
                signal_reg_16 <= signal_cat_32;
    end
    assign signal_const_135 = 6'b101110;
    assign signal_eq_46 = host_word_addr == signal_const_135;
    assign signal_and_30 = signal_and_147 & signal_eq_46;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_17 <= signal_const_182;
        else
            if (signal_and_30)
                signal_reg_17 <= signal_cat_32;
    end
    assign signal_const_136 = 6'b101101;
    assign signal_eq_47 = host_word_addr == signal_const_136;
    assign signal_and_31 = signal_and_147 & signal_eq_47;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_18 <= signal_const_182;
        else
            if (signal_and_31)
                signal_reg_18 <= signal_cat_32;
    end
    assign signal_const_137 = 6'b101100;
    assign signal_eq_48 = host_word_addr == signal_const_137;
    assign signal_and_32 = signal_and_147 & signal_eq_48;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_19 <= signal_const_182;
        else
            if (signal_and_32)
                signal_reg_19 <= signal_cat_32;
    end
    assign signal_const_138 = 6'b101011;
    assign signal_eq_49 = host_word_addr == signal_const_138;
    assign signal_and_33 = signal_and_147 & signal_eq_49;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_20 <= signal_const_182;
        else
            if (signal_and_33)
                signal_reg_20 <= signal_cat_32;
    end
    assign signal_const_139 = 6'b101010;
    assign signal_eq_50 = host_word_addr == signal_const_139;
    assign signal_and_34 = signal_and_147 & signal_eq_50;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_21 <= signal_const_182;
        else
            if (signal_and_34)
                signal_reg_21 <= signal_cat_32;
    end
    assign signal_const_140 = 6'b101001;
    assign signal_eq_51 = host_word_addr == signal_const_140;
    assign signal_and_35 = signal_and_147 & signal_eq_51;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_22 <= signal_const_182;
        else
            if (signal_and_35)
                signal_reg_22 <= signal_cat_32;
    end
    assign signal_const_141 = 6'b101000;
    assign signal_eq_52 = host_word_addr == signal_const_141;
    assign signal_and_36 = signal_and_147 & signal_eq_52;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_23 <= signal_const_182;
        else
            if (signal_and_36)
                signal_reg_23 <= signal_cat_32;
    end
    assign signal_const_142 = 6'b100111;
    assign signal_eq_53 = host_word_addr == signal_const_142;
    assign signal_and_37 = signal_and_147 & signal_eq_53;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_24 <= signal_const_182;
        else
            if (signal_and_37)
                signal_reg_24 <= signal_cat_32;
    end
    assign signal_const_143 = 6'b100110;
    assign signal_eq_54 = host_word_addr == signal_const_143;
    assign signal_and_38 = signal_and_147 & signal_eq_54;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_25 <= signal_const_182;
        else
            if (signal_and_38)
                signal_reg_25 <= signal_cat_32;
    end
    assign signal_const_144 = 6'b100101;
    assign signal_eq_55 = host_word_addr == signal_const_144;
    assign signal_and_39 = signal_and_147 & signal_eq_55;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_26 <= signal_const_182;
        else
            if (signal_and_39)
                signal_reg_26 <= signal_cat_32;
    end
    assign signal_const_145 = 6'b100100;
    assign signal_eq_56 = host_word_addr == signal_const_145;
    assign signal_and_40 = signal_and_147 & signal_eq_56;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_27 <= signal_const_182;
        else
            if (signal_and_40)
                signal_reg_27 <= signal_cat_32;
    end
    assign signal_const_146 = 6'b100011;
    assign signal_eq_57 = host_word_addr == signal_const_146;
    assign signal_and_41 = signal_and_147 & signal_eq_57;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_28 <= signal_const_182;
        else
            if (signal_and_41)
                signal_reg_28 <= signal_cat_32;
    end
    assign signal_const_147 = 6'b100010;
    assign signal_eq_58 = host_word_addr == signal_const_147;
    assign signal_and_42 = signal_and_147 & signal_eq_58;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_29 <= signal_const_182;
        else
            if (signal_and_42)
                signal_reg_29 <= signal_cat_32;
    end
    assign signal_const_148 = 6'b100001;
    assign signal_eq_59 = host_word_addr == signal_const_148;
    assign signal_and_43 = signal_and_147 & signal_eq_59;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_30 <= signal_const_182;
        else
            if (signal_and_43)
                signal_reg_30 <= signal_cat_32;
    end
    assign signal_const_149 = 6'b100000;
    assign signal_eq_60 = host_word_addr == signal_const_149;
    assign signal_and_44 = signal_and_147 & signal_eq_60;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_31 <= signal_const_182;
        else
            if (signal_and_44)
                signal_reg_31 <= signal_cat_32;
    end
    assign signal_const_150 = 6'b011111;
    assign signal_eq_61 = host_word_addr == signal_const_150;
    assign signal_and_45 = signal_and_147 & signal_eq_61;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_32 <= signal_const_182;
        else
            if (signal_and_45)
                signal_reg_32 <= signal_cat_32;
    end
    assign signal_const_151 = 6'b011110;
    assign signal_eq_62 = host_word_addr == signal_const_151;
    assign signal_and_46 = signal_and_147 & signal_eq_62;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_33 <= signal_const_182;
        else
            if (signal_and_46)
                signal_reg_33 <= signal_cat_32;
    end
    assign signal_const_152 = 6'b011101;
    assign signal_eq_63 = host_word_addr == signal_const_152;
    assign signal_and_47 = signal_and_147 & signal_eq_63;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_34 <= signal_const_182;
        else
            if (signal_and_47)
                signal_reg_34 <= signal_cat_32;
    end
    assign signal_const_153 = 6'b011100;
    assign signal_eq_64 = host_word_addr == signal_const_153;
    assign signal_and_48 = signal_and_147 & signal_eq_64;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_35 <= signal_const_182;
        else
            if (signal_and_48)
                signal_reg_35 <= signal_cat_32;
    end
    assign signal_const_154 = 6'b011011;
    assign signal_eq_65 = host_word_addr == signal_const_154;
    assign signal_and_49 = signal_and_147 & signal_eq_65;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_36 <= signal_const_182;
        else
            if (signal_and_49)
                signal_reg_36 <= signal_cat_32;
    end
    assign signal_const_155 = 6'b011010;
    assign signal_eq_66 = host_word_addr == signal_const_155;
    assign signal_and_50 = signal_and_147 & signal_eq_66;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_37 <= signal_const_182;
        else
            if (signal_and_50)
                signal_reg_37 <= signal_cat_32;
    end
    assign signal_const_156 = 6'b011001;
    assign signal_eq_67 = host_word_addr == signal_const_156;
    assign signal_and_51 = signal_and_147 & signal_eq_67;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_38 <= signal_const_182;
        else
            if (signal_and_51)
                signal_reg_38 <= signal_cat_32;
    end
    assign signal_const_157 = 6'b011000;
    assign signal_eq_68 = host_word_addr == signal_const_157;
    assign signal_and_52 = signal_and_147 & signal_eq_68;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_39 <= signal_const_182;
        else
            if (signal_and_52)
                signal_reg_39 <= signal_cat_32;
    end
    assign signal_const_158 = 6'b010111;
    assign signal_eq_69 = host_word_addr == signal_const_158;
    assign signal_and_53 = signal_and_147 & signal_eq_69;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_40 <= signal_const_182;
        else
            if (signal_and_53)
                signal_reg_40 <= signal_cat_32;
    end
    assign signal_const_159 = 6'b010110;
    assign signal_eq_70 = host_word_addr == signal_const_159;
    assign signal_and_54 = signal_and_147 & signal_eq_70;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_41 <= signal_const_182;
        else
            if (signal_and_54)
                signal_reg_41 <= signal_cat_32;
    end
    assign signal_const_160 = 6'b010101;
    assign signal_eq_71 = host_word_addr == signal_const_160;
    assign signal_and_55 = signal_and_147 & signal_eq_71;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_42 <= signal_const_182;
        else
            if (signal_and_55)
                signal_reg_42 <= signal_cat_32;
    end
    assign signal_const_161 = 6'b010100;
    assign signal_eq_72 = host_word_addr == signal_const_161;
    assign signal_and_56 = signal_and_147 & signal_eq_72;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_43 <= signal_const_182;
        else
            if (signal_and_56)
                signal_reg_43 <= signal_cat_32;
    end
    assign signal_const_162 = 6'b010011;
    assign signal_eq_73 = host_word_addr == signal_const_162;
    assign signal_and_57 = signal_and_147 & signal_eq_73;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_44 <= signal_const_182;
        else
            if (signal_and_57)
                signal_reg_44 <= signal_cat_32;
    end
    assign signal_const_163 = 6'b010010;
    assign signal_eq_74 = host_word_addr == signal_const_163;
    assign signal_and_58 = signal_and_147 & signal_eq_74;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_45 <= signal_const_182;
        else
            if (signal_and_58)
                signal_reg_45 <= signal_cat_32;
    end
    assign signal_const_164 = 6'b010001;
    assign signal_eq_75 = host_word_addr == signal_const_164;
    assign signal_and_59 = signal_and_147 & signal_eq_75;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_46 <= signal_const_182;
        else
            if (signal_and_59)
                signal_reg_46 <= signal_cat_32;
    end
    assign signal_const_165 = 6'b010000;
    assign signal_eq_76 = host_word_addr == signal_const_165;
    assign signal_and_60 = signal_and_147 & signal_eq_76;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_47 <= signal_const_182;
        else
            if (signal_and_60)
                signal_reg_47 <= signal_cat_32;
    end
    assign signal_const_166 = 6'b001111;
    assign signal_eq_77 = host_word_addr == signal_const_166;
    assign signal_and_61 = signal_and_147 & signal_eq_77;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_48 <= signal_const_182;
        else
            if (signal_and_61)
                signal_reg_48 <= signal_cat_32;
    end
    assign signal_const_167 = 6'b001110;
    assign signal_eq_78 = host_word_addr == signal_const_167;
    assign signal_and_62 = signal_and_147 & signal_eq_78;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_49 <= signal_const_182;
        else
            if (signal_and_62)
                signal_reg_49 <= signal_cat_32;
    end
    assign signal_const_168 = 6'b001101;
    assign signal_eq_79 = host_word_addr == signal_const_168;
    assign signal_and_63 = signal_and_147 & signal_eq_79;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_50 <= signal_const_182;
        else
            if (signal_and_63)
                signal_reg_50 <= signal_cat_32;
    end
    assign signal_const_169 = 6'b001100;
    assign signal_eq_80 = host_word_addr == signal_const_169;
    assign signal_and_64 = signal_and_147 & signal_eq_80;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_51 <= signal_const_182;
        else
            if (signal_and_64)
                signal_reg_51 <= signal_cat_32;
    end
    assign signal_const_170 = 6'b001011;
    assign signal_eq_81 = host_word_addr == signal_const_170;
    assign signal_and_65 = signal_and_147 & signal_eq_81;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_52 <= signal_const_182;
        else
            if (signal_and_65)
                signal_reg_52 <= signal_cat_32;
    end
    assign signal_const_171 = 6'b001010;
    assign signal_eq_82 = host_word_addr == signal_const_171;
    assign signal_and_66 = signal_and_147 & signal_eq_82;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_53 <= signal_const_182;
        else
            if (signal_and_66)
                signal_reg_53 <= signal_cat_32;
    end
    assign signal_const_172 = 6'b001001;
    assign signal_eq_83 = host_word_addr == signal_const_172;
    assign signal_and_67 = signal_and_147 & signal_eq_83;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_54 <= signal_const_182;
        else
            if (signal_and_67)
                signal_reg_54 <= signal_cat_32;
    end
    assign signal_const_173 = 6'b001000;
    assign signal_eq_84 = host_word_addr == signal_const_173;
    assign signal_and_68 = signal_and_147 & signal_eq_84;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_55 <= signal_const_182;
        else
            if (signal_and_68)
                signal_reg_55 <= signal_cat_32;
    end
    assign signal_const_174 = 6'b000111;
    assign signal_eq_85 = host_word_addr == signal_const_174;
    assign signal_and_69 = signal_and_147 & signal_eq_85;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_56 <= signal_const_182;
        else
            if (signal_and_69)
                signal_reg_56 <= signal_cat_32;
    end
    assign signal_const_175 = 6'b000110;
    assign signal_eq_86 = host_word_addr == signal_const_175;
    assign signal_and_70 = signal_and_147 & signal_eq_86;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_57 <= signal_const_182;
        else
            if (signal_and_70)
                signal_reg_57 <= signal_cat_32;
    end
    assign signal_const_176 = 6'b000101;
    assign signal_eq_87 = host_word_addr == signal_const_176;
    assign signal_and_71 = signal_and_147 & signal_eq_87;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_58 <= signal_const_182;
        else
            if (signal_and_71)
                signal_reg_58 <= signal_cat_32;
    end
    assign signal_const_177 = 6'b000100;
    assign signal_eq_88 = host_word_addr == signal_const_177;
    assign signal_and_72 = signal_and_147 & signal_eq_88;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_59 <= signal_const_182;
        else
            if (signal_and_72)
                signal_reg_59 <= signal_cat_32;
    end
    assign signal_const_178 = 6'b000011;
    assign signal_eq_89 = host_word_addr == signal_const_178;
    assign signal_and_73 = signal_and_147 & signal_eq_89;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_60 <= signal_const_182;
        else
            if (signal_and_73)
                signal_reg_60 <= signal_cat_32;
    end
    assign signal_const_179 = 6'b000010;
    assign signal_eq_90 = host_word_addr == signal_const_179;
    assign signal_and_74 = signal_and_147 & signal_eq_90;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_61 <= signal_const_182;
        else
            if (signal_and_74)
                signal_reg_61 <= signal_cat_32;
    end
    assign signal_const_180 = 6'b000001;
    assign signal_eq_91 = host_word_addr == signal_const_180;
    assign signal_and_75 = signal_and_147 & signal_eq_91;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_62 <= signal_const_182;
        else
            if (signal_and_75)
                signal_reg_62 <= signal_cat_32;
    end
    assign signal_eq_92 = host_word_addr == signal_const_38;
    assign signal_and_76 = signal_and_147 & signal_eq_92;
    assign signal_const_182 = 16'b1110000000000000;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_63 <= signal_const_182;
        else
            if (signal_and_76)
                signal_reg_63 <= signal_cat_32;
    end
    assign signal_select_101 = signal_mux_116[5:0];
    assign signal_not_15 = ~ signal_mux_101;
    assign signal_and_77 = signal_mux_55 & signal_not_15;
    assign signal_select_102 = signal_mux_54[7:7];
    assign signal_select_103 = signal_mux_54[6:6];
    assign signal_select_104 = signal_mux_54[5:5];
    assign signal_select_105 = signal_mux_54[4:4];
    assign signal_select_106 = signal_mux_54[3:3];
    assign signal_select_107 = signal_mux_54[2:2];
    assign signal_select_108 = signal_mux_54[1:1];
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_64 <= signal_const_32;
        else
            signal_reg_64 <= signal_and_275;
    end
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_65 <= signal_const_32;
        else
            signal_reg_65 <= signal_reg_148;
    end
    assign signal_const_186 = 1'b1;
    assign signal_eq_93 = signal_select_156 == signal_const_186;
    assign signal_mux_54 = signal_eq_93 ? signal_reg_64 : signal_reg_65;
    assign signal_select_109 = signal_mux_54[0:0];
    always @* begin
        case (signal_select_163)
        0:
            signal_mux_55 <= signal_select_109;
        1:
            signal_mux_55 <= signal_select_108;
        2:
            signal_mux_55 <= signal_select_107;
        3:
            signal_mux_55 <= signal_select_106;
        4:
            signal_mux_55 <= signal_select_105;
        5:
            signal_mux_55 <= signal_select_104;
        6:
            signal_mux_55 <= signal_select_103;
        default:
            signal_mux_55 <= signal_select_102;
        endcase
    end
    assign signal_not_16 = ~ signal_mux_55;
    assign signal_and_78 = signal_not_16 & signal_mux_101;
    assign signal_not_17 = ~ signal_mux_101;
    assign signal_select_110 = signal_mux_116[1:0];
    always @* begin
        case (signal_select_110)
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
    assign signal_eq_94 = signal_select_164 == signal_const_85;
    assign signal_and_79 = signal_eq_94 & signal_not_18;
    assign signal_or_12 = signal_and_138 | signal_and_79;
    assign signal_mux_57 = signal_or_12 ? signal_reg_72 : signal_add;
    assign signal_eq_95 = signal_select_163 == signal_const_90;
    assign signal_and_80 = signal_eq_146 & signal_eq_95;
    assign signal_and_81 = signal_and_80 & signal_mux_59;
    assign signal_select_111 = signal_mux_58[7:7];
    assign signal_select_112 = signal_mux_58[6:6];
    assign signal_select_113 = signal_mux_58[5:5];
    assign signal_select_114 = signal_mux_58[4:4];
    assign signal_select_115 = signal_mux_58[3:3];
    assign signal_select_116 = signal_mux_58[2:2];
    assign signal_select_117 = signal_mux_58[1:1];
    assign signal_select_118 = signal_mux_116[9:9];
    assign signal_eq_96 = signal_select_118 == signal_const_186;
    assign signal_mux_58 = signal_eq_96 ? signal_and_275 : signal_reg_148;
    assign signal_select_119 = signal_mux_58[0:0];
    assign signal_select_120 = signal_mux_116[8:6];
    always @* begin
        case (signal_select_120)
        0:
            signal_mux_59 <= signal_select_119;
        1:
            signal_mux_59 <= signal_select_117;
        2:
            signal_mux_59 <= signal_select_116;
        3:
            signal_mux_59 <= signal_select_115;
        4:
            signal_mux_59 <= signal_select_114;
        5:
            signal_mux_59 <= signal_select_113;
        6:
            signal_mux_59 <= signal_select_112;
        default:
            signal_mux_59 <= signal_select_111;
        endcase
    end
    assign signal_not_19 = ~ signal_mux_59;
    assign signal_eq_97 = signal_select_163 == signal_const_89;
    assign signal_and_82 = signal_eq_146 & signal_eq_97;
    assign signal_and_83 = signal_and_82 & signal_not_19;
    assign signal_eq_98 = signal_sub == signal_const_32;
    assign signal_not_20 = ~ signal_eq_98;
    assign signal_and_84 = signal_and_107 & signal_not_27;
    assign signal_and_85 = signal_and_84 & signal_not_20;
    assign signal_eq_99 = signal_reg_68 == signal_const_32;
    assign signal_eq_100 = signal_select_163 == signal_const_87;
    assign signal_and_86 = signal_eq_146 & signal_eq_100;
    assign signal_and_87 = signal_and_86 & signal_eq_99;
    assign signal_eq_101 = signal_reg_69 == signal_const_32;
    assign signal_eq_102 = signal_select_163 == signal_const_86;
    assign signal_and_88 = signal_eq_146 & signal_eq_102;
    assign signal_and_89 = signal_and_88 & signal_eq_101;
    assign signal_xor_1 = signal_reg_66 ^ signal_select_141;
    assign signal_not_21 = ~ signal_select_141;
    assign signal_and_90 = signal_reg_66 & signal_not_21;
    assign signal_or_13 = signal_reg_66 | signal_select_141;
    always @* begin
        case (signal_select_129)
        0:
            signal_mux_60 <= signal_select_141;
        1:
            signal_mux_60 <= signal_or_13;
        2:
            signal_mux_60 <= signal_and_90;
        default:
            signal_mux_60 <= signal_xor_1;
        endcase
    end
    assign signal_select_121 = signal_reg_66[0:0];
    assign signal_eq_103 = signal_select_163 == signal_const_66;
    assign signal_mux_61 = signal_eq_103 ? signal_not_22 : signal_select_121;
    assign signal_select_122 = signal_reg_66[1:1];
    assign signal_eq_104 = signal_select_163 == signal_const_85;
    assign signal_mux_62 = signal_eq_104 ? signal_not_22 : signal_select_122;
    assign signal_select_123 = signal_reg_66[2:2];
    assign signal_eq_105 = signal_select_163 == signal_const_86;
    assign signal_mux_63 = signal_eq_105 ? signal_not_22 : signal_select_123;
    assign signal_select_124 = signal_reg_66[3:3];
    assign signal_eq_106 = signal_select_163 == signal_const_87;
    assign signal_mux_64 = signal_eq_106 ? signal_not_22 : signal_select_124;
    assign signal_select_125 = signal_reg_66[4:4];
    assign signal_eq_107 = signal_select_163 == signal_const_88;
    assign signal_mux_65 = signal_eq_107 ? signal_not_22 : signal_select_125;
    assign signal_select_126 = signal_reg_66[5:5];
    assign signal_eq_108 = signal_select_163 == signal_const_89;
    assign signal_mux_66 = signal_eq_108 ? signal_not_22 : signal_select_126;
    assign signal_select_127 = signal_reg_66[6:6];
    assign signal_eq_109 = signal_select_163 == signal_const_90;
    assign signal_mux_67 = signal_eq_109 ? signal_not_22 : signal_select_127;
    assign signal_not_22 = ~ signal_mux_83;
    assign signal_select_128 = signal_reg_66[7:7];
    assign signal_eq_110 = signal_select_163 == signal_const_91;
    assign signal_mux_68 = signal_eq_110 ? signal_not_22 : signal_select_128;
    assign signal_cat_9 = { signal_mux_68,
                            signal_mux_67,
                            signal_mux_66,
                            signal_mux_65,
                            signal_mux_64,
                            signal_mux_63,
                            signal_mux_62,
                            signal_mux_61 };
    assign signal_and_91 = signal_and_99 & signal_select_140;
    assign signal_and_92 = signal_and_150 & signal_and_91;
    assign signal_mux_69 = signal_and_92 ? signal_cat_9 : signal_reg_66;
    assign signal_eq_111 = signal_select_163 == signal_const_90;
    assign signal_and_93 = signal_eq_139 & signal_eq_111;
    assign signal_and_94 = signal_and_150 & signal_and_93;
    assign signal_mux_70 = signal_and_94 ? signal_mux_99 : signal_mux_69;
    assign signal_eq_112 = signal_select_163 == signal_const_88;
    assign signal_and_95 = signal_eq_141 & signal_eq_112;
    assign signal_and_96 = signal_and_150 & signal_and_95;
    assign signal_mux_71 = signal_and_96 ? signal_mux_60 : signal_mux_70;
    assign signal_eq_113 = host_state_sel == signal_const_88;
    assign signal_and_97 = signal_and_152 & signal_eq_113;
    assign signal_mux_72 = signal_and_97 ? host_data_low : signal_mux_71;
    assign signal_wire_18 = signal_mux_72;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_66 <= signal_const_32;
        else
            signal_reg_66 <= signal_wire_18;
    end
    assign signal_xor_2 = signal_reg_67 ^ signal_select_141;
    assign signal_not_23 = ~ signal_select_141;
    assign signal_and_98 = signal_reg_67 & signal_not_23;
    assign signal_or_14 = signal_reg_67 | signal_select_141;
    assign signal_select_129 = signal_mux_116[9:8];
    always @* begin
        case (signal_select_129)
        0:
            signal_mux_73 <= signal_select_141;
        1:
            signal_mux_73 <= signal_or_14;
        2:
            signal_mux_73 <= signal_and_98;
        default:
            signal_mux_73 <= signal_xor_2;
        endcase
    end
    assign signal_select_130 = signal_reg_67[0:0];
    assign signal_eq_114 = signal_select_163 == signal_const_66;
    assign signal_mux_74 = signal_eq_114 ? signal_mux_83 : signal_select_130;
    assign signal_select_131 = signal_reg_67[1:1];
    assign signal_eq_115 = signal_select_163 == signal_const_85;
    assign signal_mux_75 = signal_eq_115 ? signal_mux_83 : signal_select_131;
    assign signal_select_132 = signal_reg_67[2:2];
    assign signal_eq_116 = signal_select_163 == signal_const_86;
    assign signal_mux_76 = signal_eq_116 ? signal_mux_83 : signal_select_132;
    assign signal_select_133 = signal_reg_67[3:3];
    assign signal_eq_117 = signal_select_163 == signal_const_87;
    assign signal_mux_77 = signal_eq_117 ? signal_mux_83 : signal_select_133;
    assign signal_select_134 = signal_reg_67[4:4];
    assign signal_eq_118 = signal_select_163 == signal_const_88;
    assign signal_mux_78 = signal_eq_118 ? signal_mux_83 : signal_select_134;
    assign signal_select_135 = signal_reg_67[5:5];
    assign signal_eq_119 = signal_select_163 == signal_const_89;
    assign signal_mux_79 = signal_eq_119 ? signal_mux_83 : signal_select_135;
    assign signal_select_136 = signal_reg_67[6:6];
    assign signal_eq_120 = signal_select_163 == signal_const_90;
    assign signal_mux_80 = signal_eq_120 ? signal_mux_83 : signal_select_136;
    assign signal_select_137 = signal_reg_67[7:7];
    assign signal_eq_121 = signal_select_163 == signal_const_91;
    assign signal_mux_81 = signal_eq_121 ? signal_mux_83 : signal_select_137;
    assign signal_cat_10 = { signal_mux_81,
                             signal_mux_80,
                             signal_mux_79,
                             signal_mux_78,
                             signal_mux_77,
                             signal_mux_76,
                             signal_mux_75,
                             signal_mux_74 };
    assign signal_select_138 = signal_mux_82[7:7];
    assign signal_mux_82 = signal_eq_136 ? signal_reg_69 : signal_reg_70;
    assign signal_select_139 = signal_mux_82[0:0];
    assign signal_mux_83 = signal_eq_134 ? signal_select_138 : signal_select_139;
    assign signal_not_24 = ~ signal_mux_83;
    assign signal_select_140 = signal_mux_116[3:3];
    assign signal_not_25 = ~ signal_select_140;
    assign signal_or_15 = signal_not_25 | signal_not_24;
    assign signal_not_26 = ~ signal_select_156;
    assign signal_and_99 = signal_eq_135 & signal_not_26;
    assign signal_and_100 = signal_and_99 & signal_or_15;
    assign signal_and_101 = signal_and_150 & signal_and_100;
    assign signal_mux_84 = signal_and_101 ? signal_cat_10 : signal_reg_67;
    assign signal_eq_122 = signal_select_163 == signal_const_89;
    assign signal_and_102 = signal_eq_139 & signal_eq_122;
    assign signal_and_103 = signal_and_150 & signal_and_102;
    assign signal_mux_85 = signal_and_103 ? signal_mux_99 : signal_mux_84;
    assign signal_eq_123 = signal_select_163 == signal_const_87;
    assign signal_and_104 = signal_eq_141 & signal_eq_123;
    assign signal_and_105 = signal_and_150 & signal_and_104;
    assign signal_mux_86 = signal_and_105 ? signal_mux_73 : signal_mux_85;
    assign signal_eq_124 = host_state_sel == signal_const_87;
    assign signal_and_106 = signal_and_152 & signal_eq_124;
    assign signal_mux_87 = signal_and_106 ? host_data_low : signal_mux_86;
    assign signal_wire_19 = signal_mux_87;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_67 <= signal_const_32;
        else
            signal_reg_67 <= signal_wire_19;
    end
    assign signal_const_223 = 8'b00000001;
    assign signal_sub = signal_reg_68 - signal_const_223;
    assign signal_eq_125 = signal_reg_68 == signal_const_32;
    assign signal_not_27 = ~ signal_eq_125;
    assign signal_eq_126 = signal_select_163 == signal_const_88;
    assign signal_and_107 = signal_eq_146 & signal_eq_126;
    assign signal_and_108 = signal_and_150 & signal_and_107;
    assign signal_and_109 = signal_and_108 & signal_not_27;
    assign signal_mux_88 = signal_and_109 ? signal_sub : signal_reg_68;
    assign signal_eq_127 = signal_select_163 == signal_const_86;
    assign signal_and_110 = signal_eq_139 & signal_eq_127;
    assign signal_and_111 = signal_and_150 & signal_and_110;
    assign signal_mux_89 = signal_and_111 ? signal_mux_99 : signal_mux_88;
    assign signal_eq_128 = signal_select_163 == signal_const_86;
    assign signal_and_112 = signal_eq_141 & signal_eq_128;
    assign signal_and_113 = signal_and_150 & signal_and_112;
    assign signal_mux_90 = signal_and_113 ? signal_select_141 : signal_mux_89;
    assign signal_eq_129 = host_state_sel == signal_const_86;
    assign signal_and_114 = signal_and_152 & signal_eq_129;
    assign signal_mux_91 = signal_and_114 ? host_data_low : signal_mux_90;
    assign signal_wire_20 = signal_mux_91;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_68 <= signal_const_32;
        else
            signal_reg_68 <= signal_wire_20;
    end
    assign signal_select_141 = signal_mux_116[7:0];
    assign signal_select_142 = signal_reg_69[6:0];
    assign signal_cat_11 = { signal_select_142,
                             signal_mux_101 };
    assign signal_select_143 = signal_reg_69[7:1];
    assign signal_cat_12 = { signal_mux_101,
                             signal_select_143 };
    assign signal_mux_92 = signal_eq_134 ? signal_cat_11 : signal_cat_12;
    assign signal_select_144 = signal_reg_69[6:0];
    assign signal_cat_13 = { signal_select_144,
                             gnd };
    assign signal_select_145 = signal_reg_69[7:1];
    assign signal_cat_14 = { gnd,
                             signal_select_145 };
    assign signal_mux_93 = signal_eq_134 ? signal_cat_13 : signal_cat_14;
    assign signal_and_115 = signal_eq_135 & signal_eq_136;
    assign signal_and_116 = signal_and_150 & signal_and_115;
    assign signal_mux_94 = signal_and_116 ? signal_mux_93 : signal_reg_69;
    assign signal_and_117 = signal_eq_137 & signal_eq_136;
    assign signal_and_118 = signal_and_150 & signal_and_117;
    assign signal_mux_95 = signal_and_118 ? signal_mux_92 : signal_mux_94;
    assign signal_eq_130 = signal_select_163 == signal_const_85;
    assign signal_and_119 = signal_eq_139 & signal_eq_130;
    assign signal_and_120 = signal_and_150 & signal_and_119;
    assign signal_mux_96 = signal_and_120 ? signal_mux_99 : signal_mux_95;
    assign signal_eq_131 = signal_select_163 == signal_const_85;
    assign signal_and_121 = signal_eq_141 & signal_eq_131;
    assign signal_and_122 = signal_and_150 & signal_and_121;
    assign signal_mux_97 = signal_and_122 ? signal_select_141 : signal_mux_96;
    assign signal_eq_132 = host_state_sel == signal_const_85;
    assign signal_and_123 = signal_and_152 & signal_eq_132;
    assign signal_mux_98 = signal_and_123 ? host_data_low : signal_mux_97;
    assign signal_wire_21 = signal_mux_98;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_69 <= signal_const_32;
        else
            signal_reg_69 <= signal_wire_21;
    end
    assign signal_select_146 = signal_mux_116[2:0];
    always @* begin
        case (signal_select_146)
        0:
            signal_mux_99 <= signal_reg_70;
        1:
            signal_mux_99 <= signal_reg_69;
        2:
            signal_mux_99 <= signal_reg_68;
        3:
            signal_mux_99 <= signal_and_275;
        4:
            signal_mux_99 <= signal_reg_148;
        5:
            signal_mux_99 <= signal_reg_67;
        6:
            signal_mux_99 <= signal_reg_66;
        default:
            signal_mux_99 <= signal_reg_74;
        endcase
    end
    assign signal_select_147 = signal_reg_70[6:0];
    assign signal_cat_15 = { signal_select_147,
                             signal_mux_101 };
    assign signal_select_148 = signal_reg_70[7:1];
    assign signal_select_149 = signal_mux_100[7:7];
    assign signal_select_150 = signal_mux_100[6:6];
    assign signal_select_151 = signal_mux_100[5:5];
    assign signal_select_152 = signal_mux_100[4:4];
    assign signal_select_153 = signal_mux_100[3:3];
    assign signal_select_154 = signal_mux_100[2:2];
    assign signal_select_155 = signal_mux_100[1:1];
    assign signal_select_156 = signal_mux_116[2:2];
    assign signal_eq_133 = signal_select_156 == signal_const_186;
    assign signal_mux_100 = signal_eq_133 ? signal_and_275 : signal_reg_148;
    assign signal_select_157 = signal_mux_100[0:0];
    always @* begin
        case (signal_select_163)
        0:
            signal_mux_101 <= signal_select_157;
        1:
            signal_mux_101 <= signal_select_155;
        2:
            signal_mux_101 <= signal_select_154;
        3:
            signal_mux_101 <= signal_select_153;
        4:
            signal_mux_101 <= signal_select_152;
        5:
            signal_mux_101 <= signal_select_151;
        6:
            signal_mux_101 <= signal_select_150;
        default:
            signal_mux_101 <= signal_select_149;
        endcase
    end
    assign signal_cat_16 = { signal_mux_101,
                             signal_select_148 };
    assign signal_mux_102 = signal_eq_134 ? signal_cat_15 : signal_cat_16;
    assign signal_select_158 = signal_reg_70[6:0];
    assign signal_cat_17 = { signal_select_158,
                             gnd };
    assign signal_select_159 = signal_reg_70[7:1];
    assign signal_cat_18 = { gnd,
                             signal_select_159 };
    assign signal_select_160 = signal_mux_116[1:1];
    assign signal_eq_134 = signal_select_160 == signal_const_186;
    assign signal_mux_103 = signal_eq_134 ? signal_cat_17 : signal_cat_18;
    assign signal_not_28 = ~ signal_eq_136;
    assign signal_eq_135 = signal_select_164 == signal_const_87;
    assign signal_and_124 = signal_eq_135 & signal_not_28;
    assign signal_and_125 = signal_and_150 & signal_and_124;
    assign signal_mux_104 = signal_and_125 ? signal_mux_103 : signal_reg_70;
    assign signal_select_161 = signal_mux_116[0:0];
    assign signal_eq_136 = signal_select_161 == signal_const_186;
    assign signal_not_29 = ~ signal_eq_136;
    assign signal_eq_137 = signal_select_164 == signal_const_86;
    assign signal_and_126 = signal_eq_137 & signal_not_29;
    assign signal_and_127 = signal_and_150 & signal_and_126;
    assign signal_mux_105 = signal_and_127 ? signal_mux_102 : signal_mux_104;
    assign signal_eq_138 = signal_select_163 == signal_const_66;
    assign signal_eq_139 = signal_select_164 == signal_const_89;
    assign signal_and_128 = signal_eq_139 & signal_eq_138;
    assign signal_and_129 = signal_and_150 & signal_and_128;
    assign signal_mux_106 = signal_and_129 ? signal_mux_99 : signal_mux_105;
    assign signal_eq_140 = signal_select_163 == signal_const_66;
    assign signal_eq_141 = signal_select_164 == signal_const_66;
    assign signal_and_130 = signal_eq_141 & signal_eq_140;
    assign signal_and_131 = signal_and_150 & signal_and_130;
    assign signal_mux_107 = signal_and_131 ? signal_select_141 : signal_mux_106;
    assign signal_eq_142 = host_state_sel == signal_const_66;
    assign signal_and_132 = signal_and_152 & signal_eq_142;
    assign signal_mux_108 = signal_and_132 ? host_data_low : signal_mux_107;
    assign signal_wire_22 = signal_mux_108;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_70 <= signal_const_32;
        else
            signal_reg_70 <= signal_wire_22;
    end
    assign signal_eq_143 = signal_reg_70 == signal_const_32;
    assign signal_eq_144 = signal_select_163 == signal_const_85;
    assign signal_and_133 = signal_eq_146 & signal_eq_144;
    assign signal_and_134 = signal_and_133 & signal_eq_143;
    assign signal_eq_145 = signal_select_163 == signal_const_66;
    assign signal_eq_146 = signal_select_164 == signal_const_88;
    assign signal_and_135 = signal_eq_146 & signal_eq_145;
    assign signal_or_16 = signal_and_135 | signal_and_134;
    assign signal_or_17 = signal_or_16 | signal_and_89;
    assign signal_or_18 = signal_or_17 | signal_and_87;
    assign signal_or_19 = signal_or_18 | signal_and_85;
    assign signal_or_20 = signal_or_19 | signal_and_83;
    assign signal_or_21 = signal_or_20 | signal_and_81;
    assign signal_mux_109 = signal_or_21 ? signal_select_101 : signal_mux_57;
    assign signal_add = signal_reg_72 + signal_const_180;
    assign signal_const_247 = 13'b0000000000001;
    assign signal_eq_147 = signal_reg_71 == signal_const_247;
    assign signal_const_248 = 13'b0000000000000;
    assign signal_and_136 = host_do_restart & signal_eq_156;
    assign signal_or_22 = signal_not_85 | signal_and_136;
    assign signal_sub_1 = signal_reg_71 - signal_const_247;
    assign signal_select_162 = signal_mux_116[12:0];
    assign signal_eq_148 = signal_select_162 == signal_const_248;
    assign signal_not_30 = ~ signal_eq_148;
    assign signal_eq_149 = signal_select_164 == signal_const_90;
    assign signal_and_137 = signal_and_150 & signal_eq_149;
    assign signal_and_138 = signal_and_137 & signal_not_30;
    assign signal_mux_110 = signal_and_138 ? signal_select_162 : signal_reg_71;
    assign signal_mux_111 = signal_and_140 ? signal_sub_1 : signal_mux_110;
    assign signal_wire_23 = signal_mux_111;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_71 <= signal_const_248;
        else
            signal_reg_71 <= signal_wire_23;
    end
    assign signal_eq_150 = signal_reg_71 == signal_const_248;
    assign signal_not_31 = ~ signal_eq_150;
    assign signal_not_32 = ~ signal_or_23;
    assign signal_and_139 = signal_not_32 & signal_eq_154;
    assign signal_and_140 = signal_and_139 & signal_not_31;
    assign signal_and_141 = signal_and_140 & signal_eq_147;
    assign signal_mux_112 = signal_and_141 ? signal_add : signal_reg_72;
    assign signal_select_163 = signal_mux_116[12:10];
    assign signal_eq_151 = signal_select_163 == signal_const_66;
    assign signal_select_164 = signal_mux_116[15:13];
    assign signal_eq_152 = signal_select_164 == signal_const_91;
    assign signal_and_142 = signal_eq_152 & signal_eq_151;
    assign signal_not_33 = ~ signal_and_142;
    assign signal_and_143 = signal_and_150 & signal_not_33;
    assign signal_mux_113 = signal_and_143 ? signal_mux_109 : signal_mux_112;
    assign signal_mux_114 = signal_and_146 ? signal_add : signal_mux_113;
    assign signal_wire_24 = signal_mux_114;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_72 <= signal_const_38;
        else
            signal_reg_72 <= signal_wire_24;
    end
    assign signal_mux_115 = host_hold_1 ? host_word_addr : signal_reg_72;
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
    assign signal_select_165 = signal_mux_116[15:13];
    always @* begin
        case (signal_select_165)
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
    assign signal_mux_118 = signal_and_144 ? signal_const_97 : signal_mux_53;
    assign signal_eq_153 = signal_reg_73 == signal_const_98;
    assign signal_and_145 = host_do_resume & signal_eq_156;
    assign signal_and_146 = signal_and_145 & signal_eq_153;
    assign signal_mux_119 = signal_and_146 ? signal_const_35 : signal_mux_118;
    assign signal_wire_25 = signal_mux_119;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_73 <= signal_const_35;
        else
            signal_reg_73 <= signal_wire_25;
    end
    assign signal_eq_154 = signal_reg_73 == signal_const_35;
    assign signal_and_147 = host_do_write_instr & signal_eq_156;
    assign signal_or_23 = signal_and_147 | host_hold_1;
    assign signal_not_34 = ~ signal_or_23;
    assign signal_and_148 = signal_not_34 & signal_eq_154;
    assign signal_and_149 = signal_and_148 & signal_not_5;
    assign signal_and_150 = signal_and_149 & signal_not_4;
    assign signal_and_151 = signal_and_150 & signal_and_8;
    assign signal_mux_120 = signal_and_151 ? signal_mux_42 : signal_mux_52;
    assign signal_eq_155 = host_state_sel == signal_const_89;
    assign signal_eq_156 = host_action_core == signal_const_98;
    assign signal_and_152 = host_do_write_state & signal_eq_156;
    assign signal_and_153 = signal_and_152 & signal_eq_155;
    assign signal_mux_121 = signal_and_153 ? host_data_low : signal_mux_120;
    assign signal_wire_26 = signal_mux_121;
    always @(posedge signal_wire_49) begin
        if (signal_or_22)
            signal_reg_74 <= signal_const_32;
        else
            signal_reg_74 <= signal_wire_26;
    end
    assign signal_wire_27 = signal_reg_74;
    assign signal_select_166 = signal_wire_27[7:7];
    assign signal_xor_3 = signal_reg_153 ^ signal_select_228;
    assign signal_not_35 = ~ signal_select_228;
    assign signal_and_154 = signal_reg_153 & signal_not_35;
    assign signal_or_24 = signal_reg_153 | signal_select_228;
    always @* begin
        case (signal_select_216)
        0:
            signal_mux_122 <= signal_select_228;
        1:
            signal_mux_122 <= signal_or_24;
        2:
            signal_mux_122 <= signal_and_154;
        default:
            signal_mux_122 <= signal_xor_3;
        endcase
    end
    assign signal_select_167 = signal_reg_153[0:0];
    assign signal_eq_157 = signal_select_250 == signal_const_66;
    assign signal_mux_123 = signal_eq_157 ? signal_mux_163 : signal_select_167;
    assign signal_select_168 = signal_reg_153[1:1];
    assign signal_eq_158 = signal_select_250 == signal_const_85;
    assign signal_mux_124 = signal_eq_158 ? signal_mux_163 : signal_select_168;
    assign signal_select_169 = signal_reg_153[2:2];
    assign signal_eq_159 = signal_select_250 == signal_const_86;
    assign signal_mux_125 = signal_eq_159 ? signal_mux_163 : signal_select_169;
    assign signal_select_170 = signal_reg_153[3:3];
    assign signal_eq_160 = signal_select_250 == signal_const_87;
    assign signal_mux_126 = signal_eq_160 ? signal_mux_163 : signal_select_170;
    assign signal_select_171 = signal_reg_153[4:4];
    assign signal_eq_161 = signal_select_250 == signal_const_88;
    assign signal_mux_127 = signal_eq_161 ? signal_mux_163 : signal_select_171;
    assign signal_select_172 = signal_reg_153[5:5];
    assign signal_eq_162 = signal_select_250 == signal_const_89;
    assign signal_mux_128 = signal_eq_162 ? signal_mux_163 : signal_select_172;
    assign signal_select_173 = signal_reg_153[6:6];
    assign signal_eq_163 = signal_select_250 == signal_const_90;
    assign signal_mux_129 = signal_eq_163 ? signal_mux_163 : signal_select_173;
    assign signal_select_174 = signal_reg_153[7:7];
    assign signal_eq_164 = signal_select_250 == signal_const_91;
    assign signal_mux_130 = signal_eq_164 ? signal_mux_163 : signal_select_174;
    assign signal_cat_19 = { signal_mux_130,
                             signal_mux_129,
                             signal_mux_128,
                             signal_mux_127,
                             signal_mux_126,
                             signal_mux_125,
                             signal_mux_124,
                             signal_mux_123 };
    assign signal_and_155 = signal_eq_292 & signal_select_243;
    assign signal_and_156 = signal_and_303 & signal_and_155;
    assign signal_mux_131 = signal_and_156 ? signal_cat_19 : signal_reg_153;
    assign signal_eq_165 = signal_select_250 == signal_const_91;
    assign signal_and_157 = signal_eq_296 & signal_eq_165;
    assign signal_and_158 = signal_and_303 & signal_and_157;
    assign signal_mux_132 = signal_and_158 ? signal_mux_179 : signal_mux_131;
    assign signal_eq_166 = signal_select_250 == signal_const_89;
    assign signal_and_159 = signal_eq_298 & signal_eq_166;
    assign signal_not_36 = ~ signal_mux_197;
    assign signal_not_37 = ~ signal_not_63;
    assign signal_and_160 = signal_and_303 & signal_and_294;
    assign signal_mux_133 = signal_and_160 ? signal_const_98 : signal_reg_152;
    assign signal_select_175 = signal_mux_196[9:0];
    assign signal_eq_167 = signal_select_175 == signal_const_99;
    assign signal_not_38 = ~ signal_eq_167;
    assign signal_eq_168 = signal_select_176 == signal_const_85;
    assign signal_select_176 = signal_mux_196[12:10];
    assign signal_eq_169 = signal_select_176 == signal_const_66;
    assign signal_or_25 = signal_eq_169 | signal_eq_168;
    assign signal_not_39 = ~ signal_or_25;
    assign signal_or_26 = signal_not_39 | signal_not_38;
    assign signal_select_177 = signal_mux_196[9:3];
    assign signal_eq_170 = signal_select_177 == signal_const_102;
    assign signal_not_40 = ~ signal_eq_170;
    assign signal_eq_171 = signal_select_178 == signal_const_88;
    assign signal_select_178 = signal_mux_196[12:10];
    assign signal_eq_172 = signal_select_178 == signal_const_87;
    assign signal_or_27 = signal_eq_172 | signal_eq_171;
    assign signal_or_28 = signal_or_27 | signal_not_40;
    assign signal_select_179 = signal_mux_196[9:6];
    assign signal_eq_173 = signal_select_179 == signal_const_105;
    assign signal_not_41 = ~ signal_eq_173;
    assign signal_eq_174 = signal_select_180 == signal_const_90;
    assign signal_eq_175 = signal_select_180 == signal_const_89;
    assign signal_or_29 = signal_eq_175 | signal_eq_174;
    assign signal_not_42 = ~ signal_or_29;
    assign signal_and_161 = signal_not_42 & signal_not_41;
    assign signal_select_180 = signal_mux_196[12:10];
    assign signal_eq_176 = signal_select_180 == signal_const_91;
    assign signal_or_30 = signal_eq_176 | signal_and_161;
    assign signal_select_181 = signal_mux_196[3:3];
    assign signal_select_182 = signal_mux_196[2:2];
    assign signal_and_162 = signal_select_182 & signal_select_181;
    assign signal_select_183 = signal_mux_196[9:4];
    assign signal_eq_177 = signal_select_183 == signal_const_38;
    assign signal_not_43 = ~ signal_eq_177;
    assign signal_or_31 = signal_not_43 | signal_and_162;
    assign signal_select_184 = signal_mux_196[9:3];
    assign signal_eq_178 = signal_select_184 == signal_const_102;
    assign signal_not_44 = ~ signal_eq_178;
    assign signal_select_185 = signal_mux_196[9:3];
    assign signal_eq_179 = signal_select_185 == signal_const_102;
    assign signal_not_45 = ~ signal_eq_179;
    assign signal_select_186 = signal_mux_196[9:8];
    assign signal_eq_180 = signal_select_186 == signal_const_35;
    assign signal_not_46 = ~ signal_eq_180;
    assign signal_eq_181 = signal_select_187 == signal_const_86;
    assign signal_eq_182 = signal_select_187 == signal_const_85;
    assign signal_eq_183 = signal_select_187 == signal_const_66;
    assign signal_or_32 = signal_eq_183 | signal_eq_182;
    assign signal_or_33 = signal_or_32 | signal_eq_181;
    assign signal_and_163 = signal_or_33 & signal_not_46;
    assign signal_eq_184 = signal_select_187 == signal_const_91;
    assign signal_select_187 = signal_mux_196[12:10];
    assign signal_eq_185 = signal_select_187 == signal_const_90;
    assign signal_or_34 = signal_eq_185 | signal_eq_184;
    assign signal_or_35 = signal_or_34 | signal_and_163;
    assign signal_eq_186 = host_word_addr == signal_const_118;
    assign signal_and_164 = signal_and_300 & signal_eq_186;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_75 <= signal_const_182;
        else
            if (signal_and_164)
                signal_reg_75 <= signal_cat_32;
    end
    assign signal_eq_187 = host_word_addr == signal_const_119;
    assign signal_and_165 = signal_and_300 & signal_eq_187;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_76 <= signal_const_182;
        else
            if (signal_and_165)
                signal_reg_76 <= signal_cat_32;
    end
    assign signal_eq_188 = host_word_addr == signal_const_120;
    assign signal_and_166 = signal_and_300 & signal_eq_188;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_77 <= signal_const_182;
        else
            if (signal_and_166)
                signal_reg_77 <= signal_cat_32;
    end
    assign signal_eq_189 = host_word_addr == signal_const_121;
    assign signal_and_167 = signal_and_300 & signal_eq_189;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_78 <= signal_const_182;
        else
            if (signal_and_167)
                signal_reg_78 <= signal_cat_32;
    end
    assign signal_eq_190 = host_word_addr == signal_const_122;
    assign signal_and_168 = signal_and_300 & signal_eq_190;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_79 <= signal_const_182;
        else
            if (signal_and_168)
                signal_reg_79 <= signal_cat_32;
    end
    assign signal_eq_191 = host_word_addr == signal_const_123;
    assign signal_and_169 = signal_and_300 & signal_eq_191;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_80 <= signal_const_182;
        else
            if (signal_and_169)
                signal_reg_80 <= signal_cat_32;
    end
    assign signal_eq_192 = host_word_addr == signal_const_124;
    assign signal_and_170 = signal_and_300 & signal_eq_192;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_81 <= signal_const_182;
        else
            if (signal_and_170)
                signal_reg_81 <= signal_cat_32;
    end
    assign signal_eq_193 = host_word_addr == signal_const_125;
    assign signal_and_171 = signal_and_300 & signal_eq_193;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_82 <= signal_const_182;
        else
            if (signal_and_171)
                signal_reg_82 <= signal_cat_32;
    end
    assign signal_eq_194 = host_word_addr == signal_const_126;
    assign signal_and_172 = signal_and_300 & signal_eq_194;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_83 <= signal_const_182;
        else
            if (signal_and_172)
                signal_reg_83 <= signal_cat_32;
    end
    assign signal_eq_195 = host_word_addr == signal_const_127;
    assign signal_and_173 = signal_and_300 & signal_eq_195;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_84 <= signal_const_182;
        else
            if (signal_and_173)
                signal_reg_84 <= signal_cat_32;
    end
    assign signal_eq_196 = host_word_addr == signal_const_128;
    assign signal_and_174 = signal_and_300 & signal_eq_196;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_85 <= signal_const_182;
        else
            if (signal_and_174)
                signal_reg_85 <= signal_cat_32;
    end
    assign signal_eq_197 = host_word_addr == signal_const_129;
    assign signal_and_175 = signal_and_300 & signal_eq_197;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_86 <= signal_const_182;
        else
            if (signal_and_175)
                signal_reg_86 <= signal_cat_32;
    end
    assign signal_eq_198 = host_word_addr == signal_const_130;
    assign signal_and_176 = signal_and_300 & signal_eq_198;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_87 <= signal_const_182;
        else
            if (signal_and_176)
                signal_reg_87 <= signal_cat_32;
    end
    assign signal_eq_199 = host_word_addr == signal_const_131;
    assign signal_and_177 = signal_and_300 & signal_eq_199;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_88 <= signal_const_182;
        else
            if (signal_and_177)
                signal_reg_88 <= signal_cat_32;
    end
    assign signal_eq_200 = host_word_addr == signal_const_132;
    assign signal_and_178 = signal_and_300 & signal_eq_200;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_89 <= signal_const_182;
        else
            if (signal_and_178)
                signal_reg_89 <= signal_cat_32;
    end
    assign signal_eq_201 = host_word_addr == signal_const_133;
    assign signal_and_179 = signal_and_300 & signal_eq_201;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_90 <= signal_const_182;
        else
            if (signal_and_179)
                signal_reg_90 <= signal_cat_32;
    end
    assign signal_eq_202 = host_word_addr == signal_const_134;
    assign signal_and_180 = signal_and_300 & signal_eq_202;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_91 <= signal_const_182;
        else
            if (signal_and_180)
                signal_reg_91 <= signal_cat_32;
    end
    assign signal_eq_203 = host_word_addr == signal_const_135;
    assign signal_and_181 = signal_and_300 & signal_eq_203;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_92 <= signal_const_182;
        else
            if (signal_and_181)
                signal_reg_92 <= signal_cat_32;
    end
    assign signal_eq_204 = host_word_addr == signal_const_136;
    assign signal_and_182 = signal_and_300 & signal_eq_204;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_93 <= signal_const_182;
        else
            if (signal_and_182)
                signal_reg_93 <= signal_cat_32;
    end
    assign signal_eq_205 = host_word_addr == signal_const_137;
    assign signal_and_183 = signal_and_300 & signal_eq_205;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_94 <= signal_const_182;
        else
            if (signal_and_183)
                signal_reg_94 <= signal_cat_32;
    end
    assign signal_eq_206 = host_word_addr == signal_const_138;
    assign signal_and_184 = signal_and_300 & signal_eq_206;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_95 <= signal_const_182;
        else
            if (signal_and_184)
                signal_reg_95 <= signal_cat_32;
    end
    assign signal_eq_207 = host_word_addr == signal_const_139;
    assign signal_and_185 = signal_and_300 & signal_eq_207;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_96 <= signal_const_182;
        else
            if (signal_and_185)
                signal_reg_96 <= signal_cat_32;
    end
    assign signal_eq_208 = host_word_addr == signal_const_140;
    assign signal_and_186 = signal_and_300 & signal_eq_208;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_97 <= signal_const_182;
        else
            if (signal_and_186)
                signal_reg_97 <= signal_cat_32;
    end
    assign signal_eq_209 = host_word_addr == signal_const_141;
    assign signal_and_187 = signal_and_300 & signal_eq_209;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_98 <= signal_const_182;
        else
            if (signal_and_187)
                signal_reg_98 <= signal_cat_32;
    end
    assign signal_eq_210 = host_word_addr == signal_const_142;
    assign signal_and_188 = signal_and_300 & signal_eq_210;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_99 <= signal_const_182;
        else
            if (signal_and_188)
                signal_reg_99 <= signal_cat_32;
    end
    assign signal_eq_211 = host_word_addr == signal_const_143;
    assign signal_and_189 = signal_and_300 & signal_eq_211;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_100 <= signal_const_182;
        else
            if (signal_and_189)
                signal_reg_100 <= signal_cat_32;
    end
    assign signal_eq_212 = host_word_addr == signal_const_144;
    assign signal_and_190 = signal_and_300 & signal_eq_212;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_101 <= signal_const_182;
        else
            if (signal_and_190)
                signal_reg_101 <= signal_cat_32;
    end
    assign signal_eq_213 = host_word_addr == signal_const_145;
    assign signal_and_191 = signal_and_300 & signal_eq_213;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_102 <= signal_const_182;
        else
            if (signal_and_191)
                signal_reg_102 <= signal_cat_32;
    end
    assign signal_eq_214 = host_word_addr == signal_const_146;
    assign signal_and_192 = signal_and_300 & signal_eq_214;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_103 <= signal_const_182;
        else
            if (signal_and_192)
                signal_reg_103 <= signal_cat_32;
    end
    assign signal_eq_215 = host_word_addr == signal_const_147;
    assign signal_and_193 = signal_and_300 & signal_eq_215;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_104 <= signal_const_182;
        else
            if (signal_and_193)
                signal_reg_104 <= signal_cat_32;
    end
    assign signal_eq_216 = host_word_addr == signal_const_148;
    assign signal_and_194 = signal_and_300 & signal_eq_216;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_105 <= signal_const_182;
        else
            if (signal_and_194)
                signal_reg_105 <= signal_cat_32;
    end
    assign signal_eq_217 = host_word_addr == signal_const_149;
    assign signal_and_195 = signal_and_300 & signal_eq_217;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_106 <= signal_const_182;
        else
            if (signal_and_195)
                signal_reg_106 <= signal_cat_32;
    end
    assign signal_eq_218 = host_word_addr == signal_const_150;
    assign signal_and_196 = signal_and_300 & signal_eq_218;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_107 <= signal_const_182;
        else
            if (signal_and_196)
                signal_reg_107 <= signal_cat_32;
    end
    assign signal_eq_219 = host_word_addr == signal_const_151;
    assign signal_and_197 = signal_and_300 & signal_eq_219;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_108 <= signal_const_182;
        else
            if (signal_and_197)
                signal_reg_108 <= signal_cat_32;
    end
    assign signal_eq_220 = host_word_addr == signal_const_152;
    assign signal_and_198 = signal_and_300 & signal_eq_220;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_109 <= signal_const_182;
        else
            if (signal_and_198)
                signal_reg_109 <= signal_cat_32;
    end
    assign signal_eq_221 = host_word_addr == signal_const_153;
    assign signal_and_199 = signal_and_300 & signal_eq_221;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_110 <= signal_const_182;
        else
            if (signal_and_199)
                signal_reg_110 <= signal_cat_32;
    end
    assign signal_eq_222 = host_word_addr == signal_const_154;
    assign signal_and_200 = signal_and_300 & signal_eq_222;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_111 <= signal_const_182;
        else
            if (signal_and_200)
                signal_reg_111 <= signal_cat_32;
    end
    assign signal_eq_223 = host_word_addr == signal_const_155;
    assign signal_and_201 = signal_and_300 & signal_eq_223;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_112 <= signal_const_182;
        else
            if (signal_and_201)
                signal_reg_112 <= signal_cat_32;
    end
    assign signal_eq_224 = host_word_addr == signal_const_156;
    assign signal_and_202 = signal_and_300 & signal_eq_224;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_113 <= signal_const_182;
        else
            if (signal_and_202)
                signal_reg_113 <= signal_cat_32;
    end
    assign signal_eq_225 = host_word_addr == signal_const_157;
    assign signal_and_203 = signal_and_300 & signal_eq_225;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_114 <= signal_const_182;
        else
            if (signal_and_203)
                signal_reg_114 <= signal_cat_32;
    end
    assign signal_eq_226 = host_word_addr == signal_const_158;
    assign signal_and_204 = signal_and_300 & signal_eq_226;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_115 <= signal_const_182;
        else
            if (signal_and_204)
                signal_reg_115 <= signal_cat_32;
    end
    assign signal_eq_227 = host_word_addr == signal_const_159;
    assign signal_and_205 = signal_and_300 & signal_eq_227;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_116 <= signal_const_182;
        else
            if (signal_and_205)
                signal_reg_116 <= signal_cat_32;
    end
    assign signal_eq_228 = host_word_addr == signal_const_160;
    assign signal_and_206 = signal_and_300 & signal_eq_228;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_117 <= signal_const_182;
        else
            if (signal_and_206)
                signal_reg_117 <= signal_cat_32;
    end
    assign signal_eq_229 = host_word_addr == signal_const_161;
    assign signal_and_207 = signal_and_300 & signal_eq_229;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_118 <= signal_const_182;
        else
            if (signal_and_207)
                signal_reg_118 <= signal_cat_32;
    end
    assign signal_eq_230 = host_word_addr == signal_const_162;
    assign signal_and_208 = signal_and_300 & signal_eq_230;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_119 <= signal_const_182;
        else
            if (signal_and_208)
                signal_reg_119 <= signal_cat_32;
    end
    assign signal_eq_231 = host_word_addr == signal_const_163;
    assign signal_and_209 = signal_and_300 & signal_eq_231;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_120 <= signal_const_182;
        else
            if (signal_and_209)
                signal_reg_120 <= signal_cat_32;
    end
    assign signal_eq_232 = host_word_addr == signal_const_164;
    assign signal_and_210 = signal_and_300 & signal_eq_232;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_121 <= signal_const_182;
        else
            if (signal_and_210)
                signal_reg_121 <= signal_cat_32;
    end
    assign signal_eq_233 = host_word_addr == signal_const_165;
    assign signal_and_211 = signal_and_300 & signal_eq_233;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_122 <= signal_const_182;
        else
            if (signal_and_211)
                signal_reg_122 <= signal_cat_32;
    end
    assign signal_eq_234 = host_word_addr == signal_const_166;
    assign signal_and_212 = signal_and_300 & signal_eq_234;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_123 <= signal_const_182;
        else
            if (signal_and_212)
                signal_reg_123 <= signal_cat_32;
    end
    assign signal_eq_235 = host_word_addr == signal_const_167;
    assign signal_and_213 = signal_and_300 & signal_eq_235;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_124 <= signal_const_182;
        else
            if (signal_and_213)
                signal_reg_124 <= signal_cat_32;
    end
    assign signal_eq_236 = host_word_addr == signal_const_168;
    assign signal_and_214 = signal_and_300 & signal_eq_236;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_125 <= signal_const_182;
        else
            if (signal_and_214)
                signal_reg_125 <= signal_cat_32;
    end
    assign signal_eq_237 = host_word_addr == signal_const_169;
    assign signal_and_215 = signal_and_300 & signal_eq_237;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_126 <= signal_const_182;
        else
            if (signal_and_215)
                signal_reg_126 <= signal_cat_32;
    end
    assign signal_eq_238 = host_word_addr == signal_const_170;
    assign signal_and_216 = signal_and_300 & signal_eq_238;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_127 <= signal_const_182;
        else
            if (signal_and_216)
                signal_reg_127 <= signal_cat_32;
    end
    assign signal_eq_239 = host_word_addr == signal_const_171;
    assign signal_and_217 = signal_and_300 & signal_eq_239;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_128 <= signal_const_182;
        else
            if (signal_and_217)
                signal_reg_128 <= signal_cat_32;
    end
    assign signal_eq_240 = host_word_addr == signal_const_172;
    assign signal_and_218 = signal_and_300 & signal_eq_240;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_129 <= signal_const_182;
        else
            if (signal_and_218)
                signal_reg_129 <= signal_cat_32;
    end
    assign signal_eq_241 = host_word_addr == signal_const_173;
    assign signal_and_219 = signal_and_300 & signal_eq_241;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_130 <= signal_const_182;
        else
            if (signal_and_219)
                signal_reg_130 <= signal_cat_32;
    end
    assign signal_eq_242 = host_word_addr == signal_const_174;
    assign signal_and_220 = signal_and_300 & signal_eq_242;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_131 <= signal_const_182;
        else
            if (signal_and_220)
                signal_reg_131 <= signal_cat_32;
    end
    assign signal_eq_243 = host_word_addr == signal_const_175;
    assign signal_and_221 = signal_and_300 & signal_eq_243;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_132 <= signal_const_182;
        else
            if (signal_and_221)
                signal_reg_132 <= signal_cat_32;
    end
    assign signal_eq_244 = host_word_addr == signal_const_176;
    assign signal_and_222 = signal_and_300 & signal_eq_244;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_133 <= signal_const_182;
        else
            if (signal_and_222)
                signal_reg_133 <= signal_cat_32;
    end
    assign signal_eq_245 = host_word_addr == signal_const_177;
    assign signal_and_223 = signal_and_300 & signal_eq_245;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_134 <= signal_const_182;
        else
            if (signal_and_223)
                signal_reg_134 <= signal_cat_32;
    end
    assign signal_eq_246 = host_word_addr == signal_const_178;
    assign signal_and_224 = signal_and_300 & signal_eq_246;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_135 <= signal_const_182;
        else
            if (signal_and_224)
                signal_reg_135 <= signal_cat_32;
    end
    assign signal_eq_247 = host_word_addr == signal_const_179;
    assign signal_and_225 = signal_and_300 & signal_eq_247;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_136 <= signal_const_182;
        else
            if (signal_and_225)
                signal_reg_136 <= signal_cat_32;
    end
    assign signal_eq_248 = host_word_addr == signal_const_180;
    assign signal_and_226 = signal_and_300 & signal_eq_248;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_137 <= signal_const_182;
        else
            if (signal_and_226)
                signal_reg_137 <= signal_cat_32;
    end
    assign signal_eq_249 = host_word_addr == signal_const_38;
    assign signal_and_227 = signal_and_300 & signal_eq_249;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_138 <= signal_const_182;
        else
            if (signal_and_227)
                signal_reg_138 <= signal_cat_32;
    end
    assign signal_select_188 = signal_mux_196[5:0];
    assign signal_not_47 = ~ signal_mux_181;
    assign signal_and_228 = signal_mux_135 & signal_not_47;
    assign signal_select_189 = signal_mux_134[7:7];
    assign signal_select_190 = signal_mux_134[6:6];
    assign signal_select_191 = signal_mux_134[5:5];
    assign signal_select_192 = signal_mux_134[4:4];
    assign signal_select_193 = signal_mux_134[3:3];
    assign signal_select_194 = signal_mux_134[2:2];
    assign signal_select_195 = signal_mux_134[1:1];
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_139 <= signal_const_32;
        else
            signal_reg_139 <= signal_and_275;
    end
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_140 <= signal_const_32;
        else
            signal_reg_140 <= signal_reg_148;
    end
    assign signal_eq_250 = signal_select_243 == signal_const_186;
    assign signal_mux_134 = signal_eq_250 ? signal_reg_139 : signal_reg_140;
    assign signal_select_196 = signal_mux_134[0:0];
    always @* begin
        case (signal_select_250)
        0:
            signal_mux_135 <= signal_select_196;
        1:
            signal_mux_135 <= signal_select_195;
        2:
            signal_mux_135 <= signal_select_194;
        3:
            signal_mux_135 <= signal_select_193;
        4:
            signal_mux_135 <= signal_select_192;
        5:
            signal_mux_135 <= signal_select_191;
        6:
            signal_mux_135 <= signal_select_190;
        default:
            signal_mux_135 <= signal_select_189;
        endcase
    end
    assign signal_not_48 = ~ signal_mux_135;
    assign signal_and_229 = signal_not_48 & signal_mux_181;
    assign signal_not_49 = ~ signal_mux_181;
    assign signal_select_197 = signal_mux_196[1:0];
    always @* begin
        case (signal_select_197)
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
    assign signal_eq_251 = signal_select_251 == signal_const_85;
    assign signal_and_230 = signal_eq_251 & signal_not_50;
    assign signal_or_36 = signal_and_290 | signal_and_230;
    assign signal_mux_137 = signal_or_36 ? signal_reg_151 : signal_add_1;
    assign signal_eq_252 = signal_select_250 == signal_const_90;
    assign signal_and_231 = signal_eq_303 & signal_eq_252;
    assign signal_and_232 = signal_and_231 & signal_mux_139;
    assign signal_select_198 = signal_mux_138[7:7];
    assign signal_select_199 = signal_mux_138[6:6];
    assign signal_select_200 = signal_mux_138[5:5];
    assign signal_select_201 = signal_mux_138[4:4];
    assign signal_select_202 = signal_mux_138[3:3];
    assign signal_select_203 = signal_mux_138[2:2];
    assign signal_select_204 = signal_mux_138[1:1];
    assign signal_select_205 = signal_mux_196[9:9];
    assign signal_eq_253 = signal_select_205 == signal_const_186;
    assign signal_mux_138 = signal_eq_253 ? signal_and_275 : signal_reg_148;
    assign signal_select_206 = signal_mux_138[0:0];
    assign signal_select_207 = signal_mux_196[8:6];
    always @* begin
        case (signal_select_207)
        0:
            signal_mux_139 <= signal_select_206;
        1:
            signal_mux_139 <= signal_select_204;
        2:
            signal_mux_139 <= signal_select_203;
        3:
            signal_mux_139 <= signal_select_202;
        4:
            signal_mux_139 <= signal_select_201;
        5:
            signal_mux_139 <= signal_select_200;
        6:
            signal_mux_139 <= signal_select_199;
        default:
            signal_mux_139 <= signal_select_198;
        endcase
    end
    assign signal_not_51 = ~ signal_mux_139;
    assign signal_eq_254 = signal_select_250 == signal_const_89;
    assign signal_and_233 = signal_eq_303 & signal_eq_254;
    assign signal_and_234 = signal_and_233 & signal_not_51;
    assign signal_eq_255 = signal_sub_2 == signal_const_32;
    assign signal_not_52 = ~ signal_eq_255;
    assign signal_and_235 = signal_and_258 & signal_not_59;
    assign signal_and_236 = signal_and_235 & signal_not_52;
    assign signal_eq_256 = signal_reg_143 == signal_const_32;
    assign signal_eq_257 = signal_select_250 == signal_const_87;
    assign signal_and_237 = signal_eq_303 & signal_eq_257;
    assign signal_and_238 = signal_and_237 & signal_eq_256;
    assign signal_eq_258 = signal_reg_144 == signal_const_32;
    assign signal_eq_259 = signal_select_250 == signal_const_86;
    assign signal_and_239 = signal_eq_303 & signal_eq_259;
    assign signal_and_240 = signal_and_239 & signal_eq_258;
    assign signal_xor_4 = signal_reg_141 ^ signal_select_228;
    assign signal_not_53 = ~ signal_select_228;
    assign signal_and_241 = signal_reg_141 & signal_not_53;
    assign signal_or_37 = signal_reg_141 | signal_select_228;
    always @* begin
        case (signal_select_216)
        0:
            signal_mux_140 <= signal_select_228;
        1:
            signal_mux_140 <= signal_or_37;
        2:
            signal_mux_140 <= signal_and_241;
        default:
            signal_mux_140 <= signal_xor_4;
        endcase
    end
    assign signal_select_208 = signal_reg_141[0:0];
    assign signal_eq_260 = signal_select_250 == signal_const_66;
    assign signal_mux_141 = signal_eq_260 ? signal_not_54 : signal_select_208;
    assign signal_select_209 = signal_reg_141[1:1];
    assign signal_eq_261 = signal_select_250 == signal_const_85;
    assign signal_mux_142 = signal_eq_261 ? signal_not_54 : signal_select_209;
    assign signal_select_210 = signal_reg_141[2:2];
    assign signal_eq_262 = signal_select_250 == signal_const_86;
    assign signal_mux_143 = signal_eq_262 ? signal_not_54 : signal_select_210;
    assign signal_select_211 = signal_reg_141[3:3];
    assign signal_eq_263 = signal_select_250 == signal_const_87;
    assign signal_mux_144 = signal_eq_263 ? signal_not_54 : signal_select_211;
    assign signal_select_212 = signal_reg_141[4:4];
    assign signal_eq_264 = signal_select_250 == signal_const_88;
    assign signal_mux_145 = signal_eq_264 ? signal_not_54 : signal_select_212;
    assign signal_select_213 = signal_reg_141[5:5];
    assign signal_eq_265 = signal_select_250 == signal_const_89;
    assign signal_mux_146 = signal_eq_265 ? signal_not_54 : signal_select_213;
    assign signal_select_214 = signal_reg_141[6:6];
    assign signal_eq_266 = signal_select_250 == signal_const_90;
    assign signal_mux_147 = signal_eq_266 ? signal_not_54 : signal_select_214;
    assign signal_not_54 = ~ signal_mux_163;
    assign signal_select_215 = signal_reg_141[7:7];
    assign signal_eq_267 = signal_select_250 == signal_const_91;
    assign signal_mux_148 = signal_eq_267 ? signal_not_54 : signal_select_215;
    assign signal_cat_20 = { signal_mux_148,
                             signal_mux_147,
                             signal_mux_146,
                             signal_mux_145,
                             signal_mux_144,
                             signal_mux_143,
                             signal_mux_142,
                             signal_mux_141 };
    assign signal_and_242 = signal_and_250 & signal_select_227;
    assign signal_and_243 = signal_and_303 & signal_and_242;
    assign signal_mux_149 = signal_and_243 ? signal_cat_20 : signal_reg_141;
    assign signal_eq_268 = signal_select_250 == signal_const_90;
    assign signal_and_244 = signal_eq_296 & signal_eq_268;
    assign signal_and_245 = signal_and_303 & signal_and_244;
    assign signal_mux_150 = signal_and_245 ? signal_mux_179 : signal_mux_149;
    assign signal_eq_269 = signal_select_250 == signal_const_88;
    assign signal_and_246 = signal_eq_298 & signal_eq_269;
    assign signal_and_247 = signal_and_303 & signal_and_246;
    assign signal_mux_151 = signal_and_247 ? signal_mux_140 : signal_mux_150;
    assign signal_eq_270 = host_state_sel == signal_const_88;
    assign signal_and_248 = signal_and_306 & signal_eq_270;
    assign signal_mux_152 = signal_and_248 ? host_data_low : signal_mux_151;
    assign signal_wire_28 = signal_mux_152;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_141 <= signal_const_32;
        else
            signal_reg_141 <= signal_wire_28;
    end
    assign signal_xor_5 = signal_reg_142 ^ signal_select_228;
    assign signal_not_55 = ~ signal_select_228;
    assign signal_and_249 = signal_reg_142 & signal_not_55;
    assign signal_or_38 = signal_reg_142 | signal_select_228;
    assign signal_select_216 = signal_mux_196[9:8];
    always @* begin
        case (signal_select_216)
        0:
            signal_mux_153 <= signal_select_228;
        1:
            signal_mux_153 <= signal_or_38;
        2:
            signal_mux_153 <= signal_and_249;
        default:
            signal_mux_153 <= signal_xor_5;
        endcase
    end
    assign signal_select_217 = signal_reg_142[0:0];
    assign signal_eq_271 = signal_select_250 == signal_const_66;
    assign signal_mux_154 = signal_eq_271 ? signal_mux_163 : signal_select_217;
    assign signal_select_218 = signal_reg_142[1:1];
    assign signal_eq_272 = signal_select_250 == signal_const_85;
    assign signal_mux_155 = signal_eq_272 ? signal_mux_163 : signal_select_218;
    assign signal_select_219 = signal_reg_142[2:2];
    assign signal_eq_273 = signal_select_250 == signal_const_86;
    assign signal_mux_156 = signal_eq_273 ? signal_mux_163 : signal_select_219;
    assign signal_select_220 = signal_reg_142[3:3];
    assign signal_eq_274 = signal_select_250 == signal_const_87;
    assign signal_mux_157 = signal_eq_274 ? signal_mux_163 : signal_select_220;
    assign signal_select_221 = signal_reg_142[4:4];
    assign signal_eq_275 = signal_select_250 == signal_const_88;
    assign signal_mux_158 = signal_eq_275 ? signal_mux_163 : signal_select_221;
    assign signal_select_222 = signal_reg_142[5:5];
    assign signal_eq_276 = signal_select_250 == signal_const_89;
    assign signal_mux_159 = signal_eq_276 ? signal_mux_163 : signal_select_222;
    assign signal_select_223 = signal_reg_142[6:6];
    assign signal_eq_277 = signal_select_250 == signal_const_90;
    assign signal_mux_160 = signal_eq_277 ? signal_mux_163 : signal_select_223;
    assign signal_select_224 = signal_reg_142[7:7];
    assign signal_eq_278 = signal_select_250 == signal_const_91;
    assign signal_mux_161 = signal_eq_278 ? signal_mux_163 : signal_select_224;
    assign signal_cat_21 = { signal_mux_161,
                             signal_mux_160,
                             signal_mux_159,
                             signal_mux_158,
                             signal_mux_157,
                             signal_mux_156,
                             signal_mux_155,
                             signal_mux_154 };
    assign signal_select_225 = signal_mux_162[7:7];
    assign signal_mux_162 = signal_eq_293 ? signal_reg_144 : signal_reg_149;
    assign signal_select_226 = signal_mux_162[0:0];
    assign signal_mux_163 = signal_eq_291 ? signal_select_225 : signal_select_226;
    assign signal_not_56 = ~ signal_mux_163;
    assign signal_select_227 = signal_mux_196[3:3];
    assign signal_not_57 = ~ signal_select_227;
    assign signal_or_39 = signal_not_57 | signal_not_56;
    assign signal_not_58 = ~ signal_select_243;
    assign signal_and_250 = signal_eq_292 & signal_not_58;
    assign signal_and_251 = signal_and_250 & signal_or_39;
    assign signal_and_252 = signal_and_303 & signal_and_251;
    assign signal_mux_164 = signal_and_252 ? signal_cat_21 : signal_reg_142;
    assign signal_eq_279 = signal_select_250 == signal_const_89;
    assign signal_and_253 = signal_eq_296 & signal_eq_279;
    assign signal_and_254 = signal_and_303 & signal_and_253;
    assign signal_mux_165 = signal_and_254 ? signal_mux_179 : signal_mux_164;
    assign signal_eq_280 = signal_select_250 == signal_const_87;
    assign signal_and_255 = signal_eq_298 & signal_eq_280;
    assign signal_and_256 = signal_and_303 & signal_and_255;
    assign signal_mux_166 = signal_and_256 ? signal_mux_153 : signal_mux_165;
    assign signal_eq_281 = host_state_sel == signal_const_87;
    assign signal_and_257 = signal_and_306 & signal_eq_281;
    assign signal_mux_167 = signal_and_257 ? host_data_low : signal_mux_166;
    assign signal_wire_29 = signal_mux_167;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_142 <= signal_const_32;
        else
            signal_reg_142 <= signal_wire_29;
    end
    assign signal_sub_2 = signal_reg_143 - signal_const_223;
    assign signal_eq_282 = signal_reg_143 == signal_const_32;
    assign signal_not_59 = ~ signal_eq_282;
    assign signal_eq_283 = signal_select_250 == signal_const_88;
    assign signal_and_258 = signal_eq_303 & signal_eq_283;
    assign signal_and_259 = signal_and_303 & signal_and_258;
    assign signal_and_260 = signal_and_259 & signal_not_59;
    assign signal_mux_168 = signal_and_260 ? signal_sub_2 : signal_reg_143;
    assign signal_eq_284 = signal_select_250 == signal_const_86;
    assign signal_and_261 = signal_eq_296 & signal_eq_284;
    assign signal_and_262 = signal_and_303 & signal_and_261;
    assign signal_mux_169 = signal_and_262 ? signal_mux_179 : signal_mux_168;
    assign signal_eq_285 = signal_select_250 == signal_const_86;
    assign signal_and_263 = signal_eq_298 & signal_eq_285;
    assign signal_and_264 = signal_and_303 & signal_and_263;
    assign signal_mux_170 = signal_and_264 ? signal_select_228 : signal_mux_169;
    assign signal_eq_286 = host_state_sel == signal_const_86;
    assign signal_and_265 = signal_and_306 & signal_eq_286;
    assign signal_mux_171 = signal_and_265 ? host_data_low : signal_mux_170;
    assign signal_wire_30 = signal_mux_171;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_143 <= signal_const_32;
        else
            signal_reg_143 <= signal_wire_30;
    end
    assign signal_select_228 = signal_mux_196[7:0];
    assign signal_select_229 = signal_reg_144[6:0];
    assign signal_cat_22 = { signal_select_229,
                             signal_mux_181 };
    assign signal_select_230 = signal_reg_144[7:1];
    assign signal_cat_23 = { signal_mux_181,
                             signal_select_230 };
    assign signal_mux_172 = signal_eq_291 ? signal_cat_22 : signal_cat_23;
    assign signal_select_231 = signal_reg_144[6:0];
    assign signal_cat_24 = { signal_select_231,
                             gnd };
    assign signal_select_232 = signal_reg_144[7:1];
    assign signal_cat_25 = { gnd,
                             signal_select_232 };
    assign signal_mux_173 = signal_eq_291 ? signal_cat_24 : signal_cat_25;
    assign signal_and_266 = signal_eq_292 & signal_eq_293;
    assign signal_and_267 = signal_and_303 & signal_and_266;
    assign signal_mux_174 = signal_and_267 ? signal_mux_173 : signal_reg_144;
    assign signal_and_268 = signal_eq_294 & signal_eq_293;
    assign signal_and_269 = signal_and_303 & signal_and_268;
    assign signal_mux_175 = signal_and_269 ? signal_mux_172 : signal_mux_174;
    assign signal_eq_287 = signal_select_250 == signal_const_85;
    assign signal_and_270 = signal_eq_296 & signal_eq_287;
    assign signal_and_271 = signal_and_303 & signal_and_270;
    assign signal_mux_176 = signal_and_271 ? signal_mux_179 : signal_mux_175;
    assign signal_eq_288 = signal_select_250 == signal_const_85;
    assign signal_and_272 = signal_eq_298 & signal_eq_288;
    assign signal_and_273 = signal_and_303 & signal_and_272;
    assign signal_mux_177 = signal_and_273 ? signal_select_228 : signal_mux_176;
    assign signal_eq_289 = host_state_sel == signal_const_85;
    assign signal_and_274 = signal_and_306 & signal_eq_289;
    assign signal_mux_178 = signal_and_274 ? host_data_low : signal_mux_177;
    assign signal_wire_31 = signal_mux_178;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_144 <= signal_const_32;
        else
            signal_reg_144 <= signal_wire_31;
    end
    assign signal_select_233 = signal_mux_196[2:0];
    always @* begin
        case (signal_select_233)
        0:
            signal_mux_179 <= signal_reg_149;
        1:
            signal_mux_179 <= signal_reg_144;
        2:
            signal_mux_179 <= signal_reg_143;
        3:
            signal_mux_179 <= signal_and_275;
        4:
            signal_mux_179 <= signal_reg_148;
        5:
            signal_mux_179 <= signal_reg_142;
        6:
            signal_mux_179 <= signal_reg_141;
        default:
            signal_mux_179 <= signal_reg_153;
        endcase
    end
    assign signal_select_234 = signal_reg_149[6:0];
    assign signal_cat_26 = { signal_select_234,
                             signal_mux_181 };
    assign signal_select_235 = signal_reg_149[7:1];
    assign signal_select_236 = signal_mux_180[7:7];
    assign signal_select_237 = signal_mux_180[6:6];
    assign signal_select_238 = signal_mux_180[5:5];
    assign signal_select_239 = signal_mux_180[4:4];
    assign signal_select_240 = signal_mux_180[3:3];
    assign signal_select_241 = signal_mux_180[2:2];
    assign signal_select_242 = signal_mux_180[1:1];
    assign signal_const_408 = 8'b10001111;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_145 <= signal_const_32;
        else
            signal_reg_145 <= signal_wire_50;
    end
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_146 <= signal_const_32;
        else
            signal_reg_146 <= signal_reg_145;
    end
    assign signal_and_275 = signal_reg_146 & signal_const_408;
    assign signal_wire_32 = uio_in;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_147 <= signal_const_32;
        else
            signal_reg_147 <= signal_wire_32;
    end
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_148 <= signal_const_32;
        else
            signal_reg_148 <= signal_reg_147;
    end
    assign signal_select_243 = signal_mux_196[2:2];
    assign signal_eq_290 = signal_select_243 == signal_const_186;
    assign signal_mux_180 = signal_eq_290 ? signal_and_275 : signal_reg_148;
    assign signal_select_244 = signal_mux_180[0:0];
    always @* begin
        case (signal_select_250)
        0:
            signal_mux_181 <= signal_select_244;
        1:
            signal_mux_181 <= signal_select_242;
        2:
            signal_mux_181 <= signal_select_241;
        3:
            signal_mux_181 <= signal_select_240;
        4:
            signal_mux_181 <= signal_select_239;
        5:
            signal_mux_181 <= signal_select_238;
        6:
            signal_mux_181 <= signal_select_237;
        default:
            signal_mux_181 <= signal_select_236;
        endcase
    end
    assign signal_cat_27 = { signal_mux_181,
                             signal_select_235 };
    assign signal_mux_182 = signal_eq_291 ? signal_cat_26 : signal_cat_27;
    assign signal_select_245 = signal_reg_149[6:0];
    assign signal_cat_28 = { signal_select_245,
                             gnd };
    assign signal_select_246 = signal_reg_149[7:1];
    assign signal_cat_29 = { gnd,
                             signal_select_246 };
    assign signal_select_247 = signal_mux_196[1:1];
    assign signal_eq_291 = signal_select_247 == signal_const_186;
    assign signal_mux_183 = signal_eq_291 ? signal_cat_28 : signal_cat_29;
    assign signal_not_60 = ~ signal_eq_293;
    assign signal_eq_292 = signal_select_251 == signal_const_87;
    assign signal_and_276 = signal_eq_292 & signal_not_60;
    assign signal_and_277 = signal_and_303 & signal_and_276;
    assign signal_mux_184 = signal_and_277 ? signal_mux_183 : signal_reg_149;
    assign signal_select_248 = signal_mux_196[0:0];
    assign signal_eq_293 = signal_select_248 == signal_const_186;
    assign signal_not_61 = ~ signal_eq_293;
    assign signal_eq_294 = signal_select_251 == signal_const_86;
    assign signal_and_278 = signal_eq_294 & signal_not_61;
    assign signal_and_279 = signal_and_303 & signal_and_278;
    assign signal_mux_185 = signal_and_279 ? signal_mux_182 : signal_mux_184;
    assign signal_eq_295 = signal_select_250 == signal_const_66;
    assign signal_eq_296 = signal_select_251 == signal_const_89;
    assign signal_and_280 = signal_eq_296 & signal_eq_295;
    assign signal_and_281 = signal_and_303 & signal_and_280;
    assign signal_mux_186 = signal_and_281 ? signal_mux_179 : signal_mux_185;
    assign signal_eq_297 = signal_select_250 == signal_const_66;
    assign signal_eq_298 = signal_select_251 == signal_const_66;
    assign signal_and_282 = signal_eq_298 & signal_eq_297;
    assign signal_and_283 = signal_and_303 & signal_and_282;
    assign signal_mux_187 = signal_and_283 ? signal_select_228 : signal_mux_186;
    assign signal_eq_299 = host_state_sel == signal_const_66;
    assign signal_and_284 = signal_and_306 & signal_eq_299;
    assign signal_mux_188 = signal_and_284 ? host_data_low : signal_mux_187;
    assign signal_wire_33 = signal_mux_188;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_149 <= signal_const_32;
        else
            signal_reg_149 <= signal_wire_33;
    end
    assign signal_eq_300 = signal_reg_149 == signal_const_32;
    assign signal_eq_301 = signal_select_250 == signal_const_85;
    assign signal_and_285 = signal_eq_303 & signal_eq_301;
    assign signal_and_286 = signal_and_285 & signal_eq_300;
    assign signal_eq_302 = signal_select_250 == signal_const_66;
    assign signal_eq_303 = signal_select_251 == signal_const_88;
    assign signal_and_287 = signal_eq_303 & signal_eq_302;
    assign signal_or_40 = signal_and_287 | signal_and_286;
    assign signal_or_41 = signal_or_40 | signal_and_240;
    assign signal_or_42 = signal_or_41 | signal_and_238;
    assign signal_or_43 = signal_or_42 | signal_and_236;
    assign signal_or_44 = signal_or_43 | signal_and_234;
    assign signal_or_45 = signal_or_44 | signal_and_232;
    assign signal_mux_189 = signal_or_45 ? signal_select_188 : signal_mux_137;
    assign signal_add_1 = signal_reg_151 + signal_const_180;
    assign signal_eq_304 = signal_reg_150 == signal_const_247;
    assign signal_and_288 = host_do_restart & signal_eq_313;
    assign signal_or_46 = signal_not_85 | signal_and_288;
    assign signal_sub_3 = signal_reg_150 - signal_const_247;
    assign signal_select_249 = signal_mux_196[12:0];
    assign signal_eq_305 = signal_select_249 == signal_const_248;
    assign signal_not_62 = ~ signal_eq_305;
    assign signal_eq_306 = signal_select_251 == signal_const_90;
    assign signal_and_289 = signal_and_303 & signal_eq_306;
    assign signal_and_290 = signal_and_289 & signal_not_62;
    assign signal_mux_190 = signal_and_290 ? signal_select_249 : signal_reg_150;
    assign signal_mux_191 = signal_and_292 ? signal_sub_3 : signal_mux_190;
    assign signal_wire_34 = signal_mux_191;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_150 <= signal_const_248;
        else
            signal_reg_150 <= signal_wire_34;
    end
    assign signal_eq_307 = signal_reg_150 == signal_const_248;
    assign signal_not_63 = ~ signal_eq_307;
    assign signal_not_64 = ~ signal_or_47;
    assign signal_and_291 = signal_not_64 & signal_eq_311;
    assign signal_and_292 = signal_and_291 & signal_not_63;
    assign signal_and_293 = signal_and_292 & signal_eq_304;
    assign signal_mux_192 = signal_and_293 ? signal_add_1 : signal_reg_151;
    assign signal_select_250 = signal_mux_196[12:10];
    assign signal_eq_308 = signal_select_250 == signal_const_66;
    assign signal_select_251 = signal_mux_196[15:13];
    assign signal_eq_309 = signal_select_251 == signal_const_91;
    assign signal_and_294 = signal_eq_309 & signal_eq_308;
    assign signal_not_65 = ~ signal_and_294;
    assign signal_and_295 = signal_and_303 & signal_not_65;
    assign signal_mux_193 = signal_and_295 ? signal_mux_189 : signal_mux_192;
    assign signal_mux_194 = signal_and_298 ? signal_add_1 : signal_mux_193;
    assign signal_wire_35 = signal_mux_194;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_151 <= signal_const_38;
        else
            signal_reg_151 <= signal_wire_35;
    end
    assign signal_mux_195 = host_hold_0 ? host_word_addr : signal_reg_151;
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
    assign signal_select_252 = signal_mux_196[15:13];
    always @* begin
        case (signal_select_252)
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
    assign signal_and_296 = signal_and_302 & signal_mux_197;
    assign signal_mux_198 = signal_and_296 ? signal_const_97 : signal_mux_133;
    assign signal_eq_310 = signal_reg_152 == signal_const_98;
    assign signal_and_297 = host_do_resume & signal_eq_313;
    assign signal_and_298 = signal_and_297 & signal_eq_310;
    assign signal_mux_199 = signal_and_298 ? signal_const_35 : signal_mux_198;
    assign signal_wire_36 = signal_mux_199;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_152 <= signal_const_35;
        else
            signal_reg_152 <= signal_wire_36;
    end
    assign signal_eq_311 = signal_reg_152 == signal_const_35;
    assign signal_and_299 = host_accepted & signal_eq_332;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_do_write_instr <= gnd;
        else
            host_do_write_instr <= signal_and_299;
    end
    assign signal_and_300 = host_do_write_instr & signal_eq_313;
    assign signal_or_47 = signal_and_300 | host_hold_0;
    assign signal_not_66 = ~ signal_or_47;
    assign signal_and_301 = signal_not_66 & signal_eq_311;
    assign signal_and_302 = signal_and_301 & signal_not_37;
    assign signal_and_303 = signal_and_302 & signal_not_36;
    assign signal_and_304 = signal_and_303 & signal_and_159;
    assign signal_mux_200 = signal_and_304 ? signal_mux_122 : signal_mux_132;
    assign signal_eq_312 = host_state_sel == signal_const_89;
    assign signal_eq_313 = host_action_core == signal_const_35;
    assign signal_and_305 = host_accepted & signal_eq_329;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_do_write_state <= gnd;
        else
            host_do_write_state <= signal_and_305;
    end
    assign signal_and_306 = host_do_write_state & signal_eq_313;
    assign signal_and_307 = signal_and_306 & signal_eq_312;
    assign signal_mux_201 = signal_and_307 ? host_data_low : signal_mux_200;
    assign signal_wire_37 = signal_mux_201;
    always @(posedge signal_wire_49) begin
        if (signal_or_46)
            signal_reg_153 <= signal_const_32;
        else
            signal_reg_153 <= signal_wire_37;
    end
    assign signal_wire_38 = signal_reg_153;
    assign signal_select_253 = signal_wire_38[7:7];
    assign signal_select_254 = host_address[0:0];
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_action_bank <= gnd;
        else
            if (host_execute)
                host_action_bank <= signal_select_254;
    end
    assign signal_not_67 = ~ host_action_bank;
    assign signal_const_438 = 8'b00000010;
    assign signal_const_439 = 8'b00000100;
    assign signal_const_440 = 8'b00000011;
    assign signal_const_442 = 2'b11;
    assign signal_eq_314 = host_core == signal_const_442;
    assign signal_and_308 = signal_and_321 & signal_eq_314;
    assign signal_and_309 = host_do_stop & signal_eq_315;
    assign signal_or_48 = signal_and_309 | signal_and_308;
    assign signal_mux_202 = signal_or_48 ? vdd : host_hold_3;
    assign signal_eq_315 = host_action_core == signal_const_442;
    assign signal_or_49 = host_do_restart | host_do_resume;
    assign signal_and_310 = signal_or_49 & signal_eq_315;
    assign signal_mux_203 = signal_and_310 ? gnd : signal_mux_202;
    assign signal_wire_39 = signal_mux_203;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_hold_3 <= vdd;
        else
            host_hold_3 <= signal_wire_39;
    end
    assign signal_eq_316 = host_core == signal_const_97;
    assign signal_and_311 = signal_and_321 & signal_eq_316;
    assign signal_and_312 = host_do_stop & signal_eq_317;
    assign signal_or_50 = signal_and_312 | signal_and_311;
    assign signal_mux_204 = signal_or_50 ? vdd : host_hold_2;
    assign signal_eq_317 = host_action_core == signal_const_97;
    assign signal_or_51 = host_do_restart | host_do_resume;
    assign signal_and_313 = signal_or_51 & signal_eq_317;
    assign signal_mux_205 = signal_and_313 ? gnd : signal_mux_204;
    assign signal_wire_40 = signal_mux_205;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_hold_2 <= vdd;
        else
            host_hold_2 <= signal_wire_40;
    end
    assign signal_eq_318 = host_core == signal_const_98;
    assign signal_and_314 = signal_and_321 & signal_eq_318;
    assign signal_and_315 = host_do_stop & signal_eq_319;
    assign signal_or_52 = signal_and_315 | signal_and_314;
    assign signal_mux_206 = signal_or_52 ? vdd : host_hold_1;
    assign signal_eq_319 = host_action_core == signal_const_98;
    assign signal_or_53 = host_do_restart | host_do_resume;
    assign signal_and_316 = signal_or_53 & signal_eq_319;
    assign signal_mux_207 = signal_and_316 ? gnd : signal_mux_206;
    assign signal_wire_41 = signal_mux_207;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_hold_1 <= vdd;
        else
            host_hold_1 <= signal_wire_41;
    end
    assign signal_eq_320 = host_core == signal_const_35;
    assign signal_and_317 = signal_and_321 & signal_eq_320;
    assign signal_and_318 = host_accepted & signal_eq_335;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_do_stop <= gnd;
        else
            host_do_stop <= signal_and_318;
    end
    assign signal_and_319 = host_do_stop & signal_eq_321;
    assign signal_or_54 = signal_and_319 | signal_and_317;
    assign signal_mux_208 = signal_or_54 ? vdd : host_hold_0;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_action_core <= signal_const_35;
        else
            if (host_execute)
                host_action_core <= host_core;
    end
    assign signal_eq_321 = host_action_core == signal_const_35;
    assign signal_and_320 = host_accepted & signal_eq_333;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_do_resume <= gnd;
        else
            host_do_resume <= signal_and_320;
    end
    assign signal_and_321 = host_accepted & signal_eq_334;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_do_restart <= gnd;
        else
            host_do_restart <= signal_and_321;
    end
    assign signal_or_55 = host_do_restart | host_do_resume;
    assign signal_and_322 = signal_or_55 & signal_eq_321;
    assign signal_mux_209 = signal_and_322 ? gnd : signal_mux_208;
    assign signal_wire_42 = signal_mux_209;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_hold_0 <= vdd;
        else
            host_hold_0 <= signal_wire_42;
    end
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
    assign signal_not_68 = ~ host_selected_hold;
    assign signal_or_56 = signal_eq_332 | signal_eq_331;
    assign signal_or_57 = signal_or_56 | signal_eq_329;
    assign signal_or_58 = signal_or_57 | signal_eq_333;
    assign host_bad_hold = signal_or_58 & signal_not_68;
    assign signal_mux_210 = host_bad_hold ? signal_const_440 : signal_const_32;
    assign signal_select_255 = signal_cat_30[15:14];
    assign signal_lt = signal_select_255 < signal_const_97;
    assign signal_not_69 = ~ signal_lt;
    assign signal_select_256 = signal_cat_30[13:12];
    assign signal_lt_1 = signal_select_256 < signal_const_97;
    assign signal_not_70 = ~ signal_lt_1;
    assign signal_select_257 = signal_cat_30[11:10];
    assign signal_lt_2 = signal_select_257 < signal_const_97;
    assign signal_not_71 = ~ signal_lt_2;
    assign signal_select_258 = signal_cat_30[9:8];
    assign signal_lt_3 = signal_select_258 < signal_const_97;
    assign signal_not_72 = ~ signal_lt_3;
    assign signal_select_259 = signal_cat_30[7:6];
    assign signal_lt_4 = signal_select_259 < signal_const_97;
    assign signal_not_73 = ~ signal_lt_4;
    assign signal_select_260 = signal_cat_30[5:4];
    assign signal_lt_5 = signal_select_260 < signal_const_97;
    assign signal_not_74 = ~ signal_lt_5;
    assign signal_select_261 = signal_cat_30[3:2];
    assign signal_lt_6 = signal_select_261 < signal_const_97;
    assign signal_not_75 = ~ signal_lt_6;
    assign signal_select_262 = signal_cat_30[1:0];
    assign signal_lt_7 = signal_select_262 < signal_const_97;
    assign signal_not_76 = ~ signal_lt_7;
    assign signal_or_59 = signal_not_76 | signal_not_75;
    assign signal_or_60 = signal_or_59 | signal_not_74;
    assign signal_or_61 = signal_or_60 | signal_not_73;
    assign signal_or_62 = signal_or_61 | signal_not_72;
    assign signal_or_63 = signal_or_62 | signal_not_71;
    assign signal_or_64 = signal_or_63 | signal_not_70;
    assign signal_or_65 = signal_or_64 | signal_not_69;
    assign signal_and_323 = signal_eq_328 & signal_or_65;
    assign signal_and_324 = signal_eq_327 & signal_not_79;
    assign signal_eq_322 = host_data_high == signal_const_32;
    assign signal_not_77 = ~ signal_eq_322;
    assign signal_or_66 = signal_not_78 | signal_not_77;
    assign signal_and_325 = signal_eq_329 & signal_or_66;
    assign signal_select_263 = host_address[7:3];
    assign host_state_upper = signal_select_263[2:0];
    assign signal_eq_323 = host_state_upper == signal_const_66;
    assign signal_not_78 = ~ signal_eq_323;
    assign signal_or_67 = signal_not_78 | signal_not_79;
    assign signal_and_326 = signal_eq_330 & signal_or_67;
    assign signal_and_327 = signal_eq_331 & signal_not_79;
    assign signal_cat_30 = { host_data_high,
                             spi_rx_shift };
    assign signal_eq_324 = signal_cat_30 == signal_const_34;
    assign signal_not_79 = ~ signal_eq_324;
    assign host_word_addr = host_address[5:0];
    assign signal_eq_325 = host_word_addr == signal_const_38;
    assign signal_not_80 = ~ signal_eq_325;
    assign signal_or_68 = signal_not_80 | signal_not_79;
    assign signal_and_328 = signal_or_79 & signal_or_68;
    assign signal_or_69 = signal_and_328 | signal_and_327;
    assign signal_or_70 = signal_or_69 | signal_and_326;
    assign signal_or_71 = signal_or_70 | signal_and_325;
    assign signal_or_72 = signal_or_71 | signal_and_324;
    assign host_bad_reserved = signal_or_72 | signal_and_323;
    assign signal_mux_211 = host_bad_reserved ? signal_const_439 : signal_mux_210;
    assign signal_lt_8 = signal_const_223 < host_address;
    assign signal_and_329 = signal_or_74 & signal_lt_8;
    assign host_state_sel = host_address[2:0];
    assign signal_lt_9 = signal_const_89 < host_state_sel;
    assign signal_and_330 = signal_or_75 & signal_lt_9;
    assign signal_eq_326 = spi_byte_index == signal_const_85;
    assign signal_and_331 = spi_byte_valid & signal_eq_326;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_address <= signal_const_32;
        else
            if (signal_and_331)
                host_address <= spi_rx_shift;
    end
    assign host_core = host_address[7:6];
    assign host_core_exists = host_core < signal_const_97;
    assign signal_not_81 = ~ host_core_exists;
    assign signal_and_332 = signal_or_81 & signal_not_81;
    assign signal_or_73 = signal_and_332 | signal_and_330;
    assign host_bad_address = signal_or_73 | signal_and_329;
    assign signal_mux_212 = host_bad_address ? signal_const_438 : signal_mux_211;
    assign signal_const_468 = 8'b00110001;
    assign signal_eq_327 = host_command == signal_const_468;
    assign signal_const_469 = 8'b00110000;
    assign signal_eq_328 = host_command == signal_const_469;
    assign signal_or_74 = signal_eq_328 | signal_eq_327;
    assign signal_const_470 = 8'b00100001;
    assign signal_eq_329 = host_command == signal_const_470;
    assign signal_const_471 = 8'b00100000;
    assign signal_eq_330 = host_command == signal_const_471;
    assign signal_or_75 = signal_eq_330 | signal_eq_329;
    assign signal_const_472 = 8'b00010001;
    assign signal_eq_331 = host_command == signal_const_472;
    assign signal_const_473 = 8'b00010000;
    assign signal_eq_332 = host_command == signal_const_473;
    assign signal_or_76 = signal_eq_332 | signal_eq_331;
    assign signal_eq_333 = host_command == signal_const_440;
    assign signal_eq_334 = host_command == signal_const_438;
    assign signal_eq_335 = host_command == signal_const_223;
    assign signal_eq_336 = spi_byte_index == signal_const_66;
    assign signal_and_333 = spi_byte_valid & signal_eq_336;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_command <= signal_const_32;
        else
            if (signal_and_333)
                host_command <= spi_rx_shift;
    end
    assign signal_eq_337 = host_command == signal_const_32;
    assign signal_or_77 = signal_eq_337 | signal_eq_335;
    assign signal_or_78 = signal_or_77 | signal_eq_334;
    assign signal_or_79 = signal_or_78 | signal_eq_333;
    assign signal_or_80 = signal_or_79 | signal_or_76;
    assign signal_or_81 = signal_or_80 | signal_or_75;
    assign signal_or_82 = signal_or_81 | signal_or_74;
    assign host_bad_command = ~ signal_or_82;
    assign host_result = host_bad_command ? signal_const_223 : signal_mux_212;
    assign signal_eq_338 = host_result == signal_const_32;
    assign host_accepted = host_execute & signal_eq_338;
    assign signal_and_334 = host_accepted & signal_eq_328;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_do_write_owners <= gnd;
        else
            host_do_write_owners <= signal_and_334;
    end
    assign signal_and_335 = host_do_write_owners & signal_not_67;
    assign signal_eq_339 = spi_byte_index == signal_const_87;
    assign host_execute = spi_byte_valid & signal_eq_339;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_data_low <= signal_const_32;
        else
            if (host_execute)
                host_data_low <= spi_rx_shift;
    end
    assign signal_mux_213 = spi_byte_completed ? spi_byte_count : spi_byte_index;
    assign signal_wire_43 = signal_mux_213;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            spi_byte_index <= signal_const_66;
        else
            spi_byte_index <= signal_wire_43;
    end
    assign signal_eq_340 = spi_byte_index == signal_const_86;
    assign signal_wire_44 = spi_byte_completed;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            spi_byte_valid <= gnd;
        else
            spi_byte_valid <= signal_wire_44;
    end
    assign signal_and_336 = spi_byte_valid & signal_eq_340;
    assign signal_select_264 = signal_wire_50[6:6];
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_154 <= gnd;
        else
            signal_reg_154 <= signal_select_264;
    end
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_mosi <= gnd;
        else
            host_mosi <= signal_reg_154;
    end
    assign signal_select_265 = spi_rx_shift[6:0];
    assign signal_cat_31 = { signal_select_265,
                             host_mosi };
    assign signal_add_2 = spi_byte_count + signal_const_85;
    assign signal_add_3 = spi_bit_count + signal_const_85;
    assign signal_mux_214 = spi_sample ? signal_add_3 : spi_bit_count;
    assign signal_mux_215 = spi_cs_n ? signal_const_66 : signal_mux_214;
    assign signal_wire_45 = signal_mux_215;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            spi_bit_count <= signal_const_66;
        else
            spi_bit_count <= signal_wire_45;
    end
    assign signal_eq_341 = spi_bit_count == signal_const_91;
    assign spi_byte_completed = spi_sample & signal_eq_341;
    assign signal_mux_216 = spi_byte_completed ? signal_add_2 : spi_byte_count;
    assign signal_mux_217 = spi_cs_n ? signal_const_66 : signal_mux_216;
    assign signal_wire_46 = signal_mux_217;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            spi_byte_count <= signal_const_66;
        else
            spi_byte_count <= signal_wire_46;
    end
    assign spi_frame_full = spi_byte_count == signal_const_91;
    assign signal_not_82 = ~ spi_frame_full;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            spi_sclk_prev <= gnd;
        else
            spi_sclk_prev <= host_sclk;
    end
    assign signal_not_83 = ~ spi_sclk_prev;
    assign signal_select_266 = signal_wire_50[5:5];
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_155 <= gnd;
        else
            signal_reg_155 <= signal_select_266;
    end
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_sclk <= gnd;
        else
            host_sclk <= signal_reg_155;
    end
    assign spi_selected = ~ spi_cs_n;
    assign signal_and_337 = spi_selected & host_sclk;
    assign spi_rise = signal_and_337 & signal_not_83;
    assign spi_sample = spi_rise & signal_not_82;
    assign signal_mux_218 = spi_sample ? signal_cat_31 : spi_rx_shift;
    assign gnd = 1'b0;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_156 <= gnd;
        else
            signal_reg_156 <= vdd;
    end
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_157 <= gnd;
        else
            signal_reg_157 <= signal_reg_156;
    end
    assign signal_and_338 = signal_reg_157 & host_cs_n;
    assign signal_or_83 = host_ready | signal_and_338;
    assign signal_wire_47 = signal_or_83;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_ready <= gnd;
        else
            host_ready <= signal_wire_47;
    end
    assign signal_not_84 = ~ host_ready;
    assign vdd = 1'b1;
    assign signal_wire_48 = rst_n;
    assign signal_not_85 = ~ signal_wire_48;
    assign signal_wire_49 = clk;
    assign signal_wire_50 = ui_in;
    assign signal_select_267 = signal_wire_50[4:4];
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            signal_reg_158 <= vdd;
        else
            signal_reg_158 <= signal_select_267;
    end
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_cs_n <= vdd;
        else
            host_cs_n <= signal_reg_158;
    end
    assign spi_cs_n = host_cs_n | signal_not_84;
    assign signal_mux_219 = spi_cs_n ? signal_const_32 : signal_mux_218;
    assign signal_wire_51 = signal_mux_219;
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            spi_rx_shift <= signal_const_32;
        else
            spi_rx_shift <= signal_wire_51;
    end
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_data_high <= signal_const_32;
        else
            if (signal_and_336)
                host_data_high <= spi_rx_shift;
    end
    assign signal_cat_32 = { host_data_high,
                             host_data_low };
    always @(posedge signal_wire_49) begin
        if (signal_not_85)
            host_uo_owners <= signal_const_34;
        else
            if (signal_and_335)
                host_uo_owners <= signal_cat_32;
    end
    assign signal_select_268 = host_uo_owners[15:14];
    always @* begin
        case (signal_select_268)
        0:
            signal_mux_220 <= signal_select_253;
        1:
            signal_mux_220 <= signal_select_166;
        2:
            signal_mux_220 <= signal_const;
        default:
            signal_mux_220 <= signal_const;
        endcase
    end
    assign signal_cat_33 = { signal_mux_220,
                             signal_mux_41,
                             signal_mux_40,
                             signal_mux_39,
                             signal_mux_38,
                             signal_mux_37,
                             signal_mux_36,
                             signal_mux_35 };
    assign signal_select_269 = signal_cat_33[7:7];
    assign signal_cat_34 = { signal_select_269,
                             signal_select_58,
                             signal_select_57,
                             signal_select_56,
                             signal_select_55,
                             signal_select_54,
                             host_miso,
                             signal_select_48 };
    assign uo_out = signal_cat_34;
    assign uio_out = signal_cat_1;
    assign uio_oe = signal_cat;

endmodule

