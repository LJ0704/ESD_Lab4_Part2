                                      1 ;--------------------------------------------------------
                                      2 ; File Created by SDCC : free open source ISO C Compiler 
                                      3 ; Version 4.4.0 #14620 (MINGW64)
                                      4 ;--------------------------------------------------------
                                      5 	.module main
                                      6 	.optsdcc -mmcs51 --model-large
                                      7 	
                                      8 ;--------------------------------------------------------
                                      9 ; Public variables in this module
                                     10 ;--------------------------------------------------------
                                     11 	.globl _main
                                     12 	.globl _lcd_user_interface
                                     13 	.globl _lcdinit
                                     14 	.globl _lcdclear
                                     15 	.globl _lcdputstr
                                     16 	.globl _lcdgotoaddr
                                     17 	.globl _lcdcmd
                                     18 	.globl _lcdbusywait
                                     19 	.globl _delay_ms
                                     20 	.globl _get_hex_int_value
                                     21 	.globl _hex_to_int
                                     22 	.globl _get_int
                                     23 	.globl _uart_init
                                     24 	.globl _timer0_initialization
                                     25 	.globl _Timer0_ISR
                                     26 	.globl _custom_getchar
                                     27 	.globl _atoi
                                     28 	.globl _printf
                                     29 	.globl _CY
                                     30 	.globl _AC
                                     31 	.globl _F0
                                     32 	.globl _RS1
                                     33 	.globl _RS0
                                     34 	.globl _OV
                                     35 	.globl _F1
                                     36 	.globl _P
                                     37 	.globl _PS
                                     38 	.globl _PT1
                                     39 	.globl _PX1
                                     40 	.globl _PT0
                                     41 	.globl _PX0
                                     42 	.globl _RD
                                     43 	.globl _WR
                                     44 	.globl _T1
                                     45 	.globl _T0
                                     46 	.globl _INT1
                                     47 	.globl _INT0
                                     48 	.globl _TXD
                                     49 	.globl _RXD
                                     50 	.globl _P3_7
                                     51 	.globl _P3_6
                                     52 	.globl _P3_5
                                     53 	.globl _P3_4
                                     54 	.globl _P3_3
                                     55 	.globl _P3_2
                                     56 	.globl _P3_1
                                     57 	.globl _P3_0
                                     58 	.globl _EA
                                     59 	.globl _ES
                                     60 	.globl _ET1
                                     61 	.globl _EX1
                                     62 	.globl _ET0
                                     63 	.globl _EX0
                                     64 	.globl _P2_7
                                     65 	.globl _P2_6
                                     66 	.globl _P2_5
                                     67 	.globl _P2_4
                                     68 	.globl _P2_3
                                     69 	.globl _P2_2
                                     70 	.globl _P2_1
                                     71 	.globl _P2_0
                                     72 	.globl _SM0
                                     73 	.globl _SM1
                                     74 	.globl _SM2
                                     75 	.globl _REN
                                     76 	.globl _TB8
                                     77 	.globl _RB8
                                     78 	.globl _TI
                                     79 	.globl _RI
                                     80 	.globl _P1_7
                                     81 	.globl _P1_6
                                     82 	.globl _P1_5
                                     83 	.globl _P1_4
                                     84 	.globl _P1_3
                                     85 	.globl _P1_2
                                     86 	.globl _P1_1
                                     87 	.globl _P1_0
                                     88 	.globl _TF1
                                     89 	.globl _TR1
                                     90 	.globl _TF0
                                     91 	.globl _TR0
                                     92 	.globl _IE1
                                     93 	.globl _IT1
                                     94 	.globl _IE0
                                     95 	.globl _IT0
                                     96 	.globl _P0_7
                                     97 	.globl _P0_6
                                     98 	.globl _P0_5
                                     99 	.globl _P0_4
                                    100 	.globl _P0_3
                                    101 	.globl _P0_2
                                    102 	.globl _P0_1
                                    103 	.globl _P0_0
                                    104 	.globl _B
                                    105 	.globl _ACC
                                    106 	.globl _PSW
                                    107 	.globl _IP
                                    108 	.globl _P3
                                    109 	.globl _IE
                                    110 	.globl _P2
                                    111 	.globl _SBUF
                                    112 	.globl _SCON
                                    113 	.globl _P1
                                    114 	.globl _TH1
                                    115 	.globl _TH0
                                    116 	.globl _TL1
                                    117 	.globl _TL0
                                    118 	.globl _TMOD
                                    119 	.globl _TCON
                                    120 	.globl _PCON
                                    121 	.globl _DPH
                                    122 	.globl _DPL
                                    123 	.globl _SP
                                    124 	.globl _P0
                                    125 	.globl _user_col
                                    126 	.globl _user_row
                                    127 	.globl _input_index
                                    128 	.globl _sys_state
                                    129 	.globl _lcd_update_flag
                                    130 	.globl _clock_running
                                    131 	.globl _min
                                    132 	.globl _sec
                                    133 	.globl _one_tenth_sec
                                    134 	.globl _HUN_msec
                                    135 	.globl _current_column
                                    136 	.globl _current_row
                                    137 	.globl _lcdgotooxy_PARM_2
                                    138 	.globl _input_buffer
                                    139 	.globl _putchar
                                    140 	.globl _getchar
                                    141 	.globl _lcdputch
                                    142 	.globl _lcdgotooxy
                                    143 ;--------------------------------------------------------
                                    144 ; special function registers
                                    145 ;--------------------------------------------------------
                                    146 	.area RSEG    (ABS,DATA)
      000000                        147 	.org 0x0000
                           000080   148 G$P0$0_0$0 == 0x0080
                           000080   149 _P0	=	0x0080
                           000081   150 G$SP$0_0$0 == 0x0081
                           000081   151 _SP	=	0x0081
                           000082   152 G$DPL$0_0$0 == 0x0082
                           000082   153 _DPL	=	0x0082
                           000083   154 G$DPH$0_0$0 == 0x0083
                           000083   155 _DPH	=	0x0083
                           000087   156 G$PCON$0_0$0 == 0x0087
                           000087   157 _PCON	=	0x0087
                           000088   158 G$TCON$0_0$0 == 0x0088
                           000088   159 _TCON	=	0x0088
                           000089   160 G$TMOD$0_0$0 == 0x0089
                           000089   161 _TMOD	=	0x0089
                           00008A   162 G$TL0$0_0$0 == 0x008a
                           00008A   163 _TL0	=	0x008a
                           00008B   164 G$TL1$0_0$0 == 0x008b
                           00008B   165 _TL1	=	0x008b
                           00008C   166 G$TH0$0_0$0 == 0x008c
                           00008C   167 _TH0	=	0x008c
                           00008D   168 G$TH1$0_0$0 == 0x008d
                           00008D   169 _TH1	=	0x008d
                           000090   170 G$P1$0_0$0 == 0x0090
                           000090   171 _P1	=	0x0090
                           000098   172 G$SCON$0_0$0 == 0x0098
                           000098   173 _SCON	=	0x0098
                           000099   174 G$SBUF$0_0$0 == 0x0099
                           000099   175 _SBUF	=	0x0099
                           0000A0   176 G$P2$0_0$0 == 0x00a0
                           0000A0   177 _P2	=	0x00a0
                           0000A8   178 G$IE$0_0$0 == 0x00a8
                           0000A8   179 _IE	=	0x00a8
                           0000B0   180 G$P3$0_0$0 == 0x00b0
                           0000B0   181 _P3	=	0x00b0
                           0000B8   182 G$IP$0_0$0 == 0x00b8
                           0000B8   183 _IP	=	0x00b8
                           0000D0   184 G$PSW$0_0$0 == 0x00d0
                           0000D0   185 _PSW	=	0x00d0
                           0000E0   186 G$ACC$0_0$0 == 0x00e0
                           0000E0   187 _ACC	=	0x00e0
                           0000F0   188 G$B$0_0$0 == 0x00f0
                           0000F0   189 _B	=	0x00f0
                                    190 ;--------------------------------------------------------
                                    191 ; special function bits
                                    192 ;--------------------------------------------------------
                                    193 	.area RSEG    (ABS,DATA)
      000000                        194 	.org 0x0000
                           000080   195 G$P0_0$0_0$0 == 0x0080
                           000080   196 _P0_0	=	0x0080
                           000081   197 G$P0_1$0_0$0 == 0x0081
                           000081   198 _P0_1	=	0x0081
                           000082   199 G$P0_2$0_0$0 == 0x0082
                           000082   200 _P0_2	=	0x0082
                           000083   201 G$P0_3$0_0$0 == 0x0083
                           000083   202 _P0_3	=	0x0083
                           000084   203 G$P0_4$0_0$0 == 0x0084
                           000084   204 _P0_4	=	0x0084
                           000085   205 G$P0_5$0_0$0 == 0x0085
                           000085   206 _P0_5	=	0x0085
                           000086   207 G$P0_6$0_0$0 == 0x0086
                           000086   208 _P0_6	=	0x0086
                           000087   209 G$P0_7$0_0$0 == 0x0087
                           000087   210 _P0_7	=	0x0087
                           000088   211 G$IT0$0_0$0 == 0x0088
                           000088   212 _IT0	=	0x0088
                           000089   213 G$IE0$0_0$0 == 0x0089
                           000089   214 _IE0	=	0x0089
                           00008A   215 G$IT1$0_0$0 == 0x008a
                           00008A   216 _IT1	=	0x008a
                           00008B   217 G$IE1$0_0$0 == 0x008b
                           00008B   218 _IE1	=	0x008b
                           00008C   219 G$TR0$0_0$0 == 0x008c
                           00008C   220 _TR0	=	0x008c
                           00008D   221 G$TF0$0_0$0 == 0x008d
                           00008D   222 _TF0	=	0x008d
                           00008E   223 G$TR1$0_0$0 == 0x008e
                           00008E   224 _TR1	=	0x008e
                           00008F   225 G$TF1$0_0$0 == 0x008f
                           00008F   226 _TF1	=	0x008f
                           000090   227 G$P1_0$0_0$0 == 0x0090
                           000090   228 _P1_0	=	0x0090
                           000091   229 G$P1_1$0_0$0 == 0x0091
                           000091   230 _P1_1	=	0x0091
                           000092   231 G$P1_2$0_0$0 == 0x0092
                           000092   232 _P1_2	=	0x0092
                           000093   233 G$P1_3$0_0$0 == 0x0093
                           000093   234 _P1_3	=	0x0093
                           000094   235 G$P1_4$0_0$0 == 0x0094
                           000094   236 _P1_4	=	0x0094
                           000095   237 G$P1_5$0_0$0 == 0x0095
                           000095   238 _P1_5	=	0x0095
                           000096   239 G$P1_6$0_0$0 == 0x0096
                           000096   240 _P1_6	=	0x0096
                           000097   241 G$P1_7$0_0$0 == 0x0097
                           000097   242 _P1_7	=	0x0097
                           000098   243 G$RI$0_0$0 == 0x0098
                           000098   244 _RI	=	0x0098
                           000099   245 G$TI$0_0$0 == 0x0099
                           000099   246 _TI	=	0x0099
                           00009A   247 G$RB8$0_0$0 == 0x009a
                           00009A   248 _RB8	=	0x009a
                           00009B   249 G$TB8$0_0$0 == 0x009b
                           00009B   250 _TB8	=	0x009b
                           00009C   251 G$REN$0_0$0 == 0x009c
                           00009C   252 _REN	=	0x009c
                           00009D   253 G$SM2$0_0$0 == 0x009d
                           00009D   254 _SM2	=	0x009d
                           00009E   255 G$SM1$0_0$0 == 0x009e
                           00009E   256 _SM1	=	0x009e
                           00009F   257 G$SM0$0_0$0 == 0x009f
                           00009F   258 _SM0	=	0x009f
                           0000A0   259 G$P2_0$0_0$0 == 0x00a0
                           0000A0   260 _P2_0	=	0x00a0
                           0000A1   261 G$P2_1$0_0$0 == 0x00a1
                           0000A1   262 _P2_1	=	0x00a1
                           0000A2   263 G$P2_2$0_0$0 == 0x00a2
                           0000A2   264 _P2_2	=	0x00a2
                           0000A3   265 G$P2_3$0_0$0 == 0x00a3
                           0000A3   266 _P2_3	=	0x00a3
                           0000A4   267 G$P2_4$0_0$0 == 0x00a4
                           0000A4   268 _P2_4	=	0x00a4
                           0000A5   269 G$P2_5$0_0$0 == 0x00a5
                           0000A5   270 _P2_5	=	0x00a5
                           0000A6   271 G$P2_6$0_0$0 == 0x00a6
                           0000A6   272 _P2_6	=	0x00a6
                           0000A7   273 G$P2_7$0_0$0 == 0x00a7
                           0000A7   274 _P2_7	=	0x00a7
                           0000A8   275 G$EX0$0_0$0 == 0x00a8
                           0000A8   276 _EX0	=	0x00a8
                           0000A9   277 G$ET0$0_0$0 == 0x00a9
                           0000A9   278 _ET0	=	0x00a9
                           0000AA   279 G$EX1$0_0$0 == 0x00aa
                           0000AA   280 _EX1	=	0x00aa
                           0000AB   281 G$ET1$0_0$0 == 0x00ab
                           0000AB   282 _ET1	=	0x00ab
                           0000AC   283 G$ES$0_0$0 == 0x00ac
                           0000AC   284 _ES	=	0x00ac
                           0000AF   285 G$EA$0_0$0 == 0x00af
                           0000AF   286 _EA	=	0x00af
                           0000B0   287 G$P3_0$0_0$0 == 0x00b0
                           0000B0   288 _P3_0	=	0x00b0
                           0000B1   289 G$P3_1$0_0$0 == 0x00b1
                           0000B1   290 _P3_1	=	0x00b1
                           0000B2   291 G$P3_2$0_0$0 == 0x00b2
                           0000B2   292 _P3_2	=	0x00b2
                           0000B3   293 G$P3_3$0_0$0 == 0x00b3
                           0000B3   294 _P3_3	=	0x00b3
                           0000B4   295 G$P3_4$0_0$0 == 0x00b4
                           0000B4   296 _P3_4	=	0x00b4
                           0000B5   297 G$P3_5$0_0$0 == 0x00b5
                           0000B5   298 _P3_5	=	0x00b5
                           0000B6   299 G$P3_6$0_0$0 == 0x00b6
                           0000B6   300 _P3_6	=	0x00b6
                           0000B7   301 G$P3_7$0_0$0 == 0x00b7
                           0000B7   302 _P3_7	=	0x00b7
                           0000B0   303 G$RXD$0_0$0 == 0x00b0
                           0000B0   304 _RXD	=	0x00b0
                           0000B1   305 G$TXD$0_0$0 == 0x00b1
                           0000B1   306 _TXD	=	0x00b1
                           0000B2   307 G$INT0$0_0$0 == 0x00b2
                           0000B2   308 _INT0	=	0x00b2
                           0000B3   309 G$INT1$0_0$0 == 0x00b3
                           0000B3   310 _INT1	=	0x00b3
                           0000B4   311 G$T0$0_0$0 == 0x00b4
                           0000B4   312 _T0	=	0x00b4
                           0000B5   313 G$T1$0_0$0 == 0x00b5
                           0000B5   314 _T1	=	0x00b5
                           0000B6   315 G$WR$0_0$0 == 0x00b6
                           0000B6   316 _WR	=	0x00b6
                           0000B7   317 G$RD$0_0$0 == 0x00b7
                           0000B7   318 _RD	=	0x00b7
                           0000B8   319 G$PX0$0_0$0 == 0x00b8
                           0000B8   320 _PX0	=	0x00b8
                           0000B9   321 G$PT0$0_0$0 == 0x00b9
                           0000B9   322 _PT0	=	0x00b9
                           0000BA   323 G$PX1$0_0$0 == 0x00ba
                           0000BA   324 _PX1	=	0x00ba
                           0000BB   325 G$PT1$0_0$0 == 0x00bb
                           0000BB   326 _PT1	=	0x00bb
                           0000BC   327 G$PS$0_0$0 == 0x00bc
                           0000BC   328 _PS	=	0x00bc
                           0000D0   329 G$P$0_0$0 == 0x00d0
                           0000D0   330 _P	=	0x00d0
                           0000D1   331 G$F1$0_0$0 == 0x00d1
                           0000D1   332 _F1	=	0x00d1
                           0000D2   333 G$OV$0_0$0 == 0x00d2
                           0000D2   334 _OV	=	0x00d2
                           0000D3   335 G$RS0$0_0$0 == 0x00d3
                           0000D3   336 _RS0	=	0x00d3
                           0000D4   337 G$RS1$0_0$0 == 0x00d4
                           0000D4   338 _RS1	=	0x00d4
                           0000D5   339 G$F0$0_0$0 == 0x00d5
                           0000D5   340 _F0	=	0x00d5
                           0000D6   341 G$AC$0_0$0 == 0x00d6
                           0000D6   342 _AC	=	0x00d6
                           0000D7   343 G$CY$0_0$0 == 0x00d7
                           0000D7   344 _CY	=	0x00d7
                                    345 ;--------------------------------------------------------
                                    346 ; overlayable register banks
                                    347 ;--------------------------------------------------------
                                    348 	.area REG_BANK_0	(REL,OVR,DATA)
      000000                        349 	.ds 8
                                    350 ;--------------------------------------------------------
                                    351 ; overlayable bit register bank
                                    352 ;--------------------------------------------------------
                                    353 	.area BIT_BANK	(REL,OVR,DATA)
      000021                        354 bits:
      000021                        355 	.ds 1
                           008000   356 	b0 = bits[0]
                           008100   357 	b1 = bits[1]
                           008200   358 	b2 = bits[2]
                           008300   359 	b3 = bits[3]
                           008400   360 	b4 = bits[4]
                           008500   361 	b5 = bits[5]
                           008600   362 	b6 = bits[6]
                           008700   363 	b7 = bits[7]
                                    364 ;--------------------------------------------------------
                                    365 ; internal ram data
                                    366 ;--------------------------------------------------------
                                    367 	.area DSEG    (DATA)
                                    368 ;--------------------------------------------------------
                                    369 ; overlayable items in internal ram
                                    370 ;--------------------------------------------------------
                                    371 	.area	OSEG    (OVR,DATA)
                           000000   372 Lmain.hex_to_int$sloc0$0_1$0==.
      000014                        373 _hex_to_int_sloc0_1_0:
      000014                        374 	.ds 3
                           000003   375 Lmain.hex_to_int$sloc1$0_1$0==.
      000017                        376 _hex_to_int_sloc1_1_0:
      000017                        377 	.ds 1
                           000004   378 Lmain.hex_to_int$sloc2$0_1$0==.
      000018                        379 _hex_to_int_sloc2_1_0:
      000018                        380 	.ds 2
                                    381 ;--------------------------------------------------------
                                    382 ; Stack segment in internal ram
                                    383 ;--------------------------------------------------------
                                    384 	.area SSEG
      000022                        385 __start__stack:
      000022                        386 	.ds	1
                                    387 
                                    388 ;--------------------------------------------------------
                                    389 ; indirectly addressable internal ram data
                                    390 ;--------------------------------------------------------
                                    391 	.area ISEG    (DATA)
                                    392 ;--------------------------------------------------------
                                    393 ; absolute internal ram data
                                    394 ;--------------------------------------------------------
                                    395 	.area IABS    (ABS,DATA)
                                    396 	.area IABS    (ABS,DATA)
                                    397 ;--------------------------------------------------------
                                    398 ; bit data
                                    399 ;--------------------------------------------------------
                                    400 	.area BSEG    (BIT)
                                    401 ;--------------------------------------------------------
                                    402 ; paged external ram data
                                    403 ;--------------------------------------------------------
                                    404 	.area PSEG    (PAG,XDATA)
                                    405 ;--------------------------------------------------------
                                    406 ; uninitialized external ram data
                                    407 ;--------------------------------------------------------
                                    408 	.area XSEG    (XDATA)
                           000000   409 G$input_buffer$0_0$0==.
      000001                        410 _input_buffer::
      000001                        411 	.ds 32
                           000020   412 Lmain.putchar$c$1_0$63==.
      000021                        413 _putchar_c_10000_63:
      000021                        414 	.ds 2
                           000022   415 Lmain.get_int$input$1_0$70==.
      000023                        416 _get_int_input_10000_70:
      000023                        417 	.ds 6
                           000028   418 Lmain.hex_to_int$hex_str$1_0$75==.
      000029                        419 _hex_to_int_hex_str_10000_75:
      000029                        420 	.ds 3
                           00002B   421 Lmain.hex_to_int$result$1_0$76==.
      00002C                        422 _hex_to_int_result_10000_76:
      00002C                        423 	.ds 2
                           00002D   424 Lmain.get_hex_int_value$input$1_0$83==.
      00002E                        425 _get_hex_int_value_input_10000_83:
      00002E                        426 	.ds 6
                           000033   427 Lmain.delay_ms$ms$1_0$89==.
      000034                        428 _delay_ms_ms_10000_89:
      000034                        429 	.ds 2
                           000035   430 Lmain.lcdcmd$cmd$1_0$96==.
      000036                        431 _lcdcmd_cmd_10000_96:
      000036                        432 	.ds 1
                           000036   433 Lmain.lcdgotoaddr$addr$1_0$98==.
      000037                        434 _lcdgotoaddr_addr_10000_98:
      000037                        435 	.ds 1
                           000037   436 Lmain.lcdputch$cc$1_0$100==.
      000038                        437 _lcdputch_cc_10000_100:
      000038                        438 	.ds 1
                           000038   439 Lmain.lcdgotooxy$col$1_0$102==.
      000039                        440 _lcdgotooxy_PARM_2:
      000039                        441 	.ds 1
                           000039   442 Lmain.lcdgotooxy$row$1_0$102==.
      00003A                        443 _lcdgotooxy_row_10000_102:
      00003A                        444 	.ds 1
                           00003A   445 Lmain.lcdgotooxy$address$1_0$103==.
      00003B                        446 _lcdgotooxy_address_10000_103:
      00003B                        447 	.ds 1
                           00003B   448 Lmain.lcdputstr$ss$1_0$110==.
      00003C                        449 _lcdputstr_ss_10000_110:
      00003C                        450 	.ds 3
                                    451 ;--------------------------------------------------------
                                    452 ; absolute external ram data
                                    453 ;--------------------------------------------------------
                                    454 	.area XABS    (ABS,XDATA)
                                    455 ;--------------------------------------------------------
                                    456 ; initialized external ram data
                                    457 ;--------------------------------------------------------
                                    458 	.area XISEG   (XDATA)
                           000000   459 G$current_row$0_0$0==.
      000089                        460 _current_row::
      000089                        461 	.ds 2
                           000002   462 G$current_column$0_0$0==.
      00008B                        463 _current_column::
      00008B                        464 	.ds 2
                           000004   465 G$HUN_msec$0_0$0==.
      00008D                        466 _HUN_msec::
      00008D                        467 	.ds 2
                           000006   468 G$one_tenth_sec$0_0$0==.
      00008F                        469 _one_tenth_sec::
      00008F                        470 	.ds 2
                           000008   471 G$sec$0_0$0==.
      000091                        472 _sec::
      000091                        473 	.ds 2
                           00000A   474 G$min$0_0$0==.
      000093                        475 _min::
      000093                        476 	.ds 2
                           00000C   477 G$clock_running$0_0$0==.
      000095                        478 _clock_running::
      000095                        479 	.ds 2
                           00000E   480 G$lcd_update_flag$0_0$0==.
      000097                        481 _lcd_update_flag::
      000097                        482 	.ds 2
                           000010   483 G$sys_state$0_0$0==.
      000099                        484 _sys_state::
      000099                        485 	.ds 1
                           000011   486 G$input_index$0_0$0==.
      00009A                        487 _input_index::
      00009A                        488 	.ds 1
                           000012   489 G$user_row$0_0$0==.
      00009B                        490 _user_row::
      00009B                        491 	.ds 2
                           000014   492 G$user_col$0_0$0==.
      00009D                        493 _user_col::
      00009D                        494 	.ds 2
                                    495 	.area HOME    (CODE)
                                    496 	.area GSINIT0 (CODE)
                                    497 	.area GSINIT1 (CODE)
                                    498 	.area GSINIT2 (CODE)
                                    499 	.area GSINIT3 (CODE)
                                    500 	.area GSINIT4 (CODE)
                                    501 	.area GSINIT5 (CODE)
                                    502 	.area GSINIT  (CODE)
                                    503 	.area GSFINAL (CODE)
                                    504 	.area CSEG    (CODE)
                                    505 ;--------------------------------------------------------
                                    506 ; interrupt vector
                                    507 ;--------------------------------------------------------
                                    508 	.area HOME    (CODE)
      000000                        509 __interrupt_vect:
      000000 02 00 11         [24]  510 	ljmp	__sdcc_gsinit_startup
      000003 32               [24]  511 	reti
      000004                        512 	.ds	7
      00000B 02 00 80         [24]  513 	ljmp	_Timer0_ISR
                                    514 ;--------------------------------------------------------
                                    515 ; global & static initialisations
                                    516 ;--------------------------------------------------------
                                    517 	.area HOME    (CODE)
                                    518 	.area GSINIT  (CODE)
                                    519 	.area GSFINAL (CODE)
                                    520 	.area GSINIT  (CODE)
                                    521 	.globl __sdcc_gsinit_startup
                                    522 	.globl __sdcc_program_startup
                                    523 	.globl __start__stack
                                    524 	.globl __mcs51_genXINIT
                                    525 	.globl __mcs51_genXRAMCLEAR
                                    526 	.globl __mcs51_genRAMCLEAR
                                    527 	.area GSFINAL (CODE)
      00006A 02 00 0E         [24]  528 	ljmp	__sdcc_program_startup
                                    529 ;--------------------------------------------------------
                                    530 ; Home
                                    531 ;--------------------------------------------------------
                                    532 	.area HOME    (CODE)
                                    533 	.area HOME    (CODE)
      00000E                        534 __sdcc_program_startup:
      00000E 02 08 3D         [24]  535 	ljmp	_main
                                    536 ;	return from main will return to caller
                                    537 ;--------------------------------------------------------
                                    538 ; code
                                    539 ;--------------------------------------------------------
                                    540 	.area CSEG    (CODE)
                                    541 ;------------------------------------------------------------
                                    542 ;Allocation info for local variables in function 'custom_getchar'
                                    543 ;------------------------------------------------------------
                           000000   544 	G$custom_getchar$0$0 ==.
                           000000   545 	C$main.c$42$0_0$52 ==.
                                    546 ;	main.c:42: int custom_getchar(void) {
                                    547 ;	-----------------------------------------
                                    548 ;	 function custom_getchar
                                    549 ;	-----------------------------------------
      00006D                        550 _custom_getchar:
                           000007   551 	ar7 = 0x07
                           000006   552 	ar6 = 0x06
                           000005   553 	ar5 = 0x05
                           000004   554 	ar4 = 0x04
                           000003   555 	ar3 = 0x03
                           000002   556 	ar2 = 0x02
                           000001   557 	ar1 = 0x01
                           000000   558 	ar0 = 0x00
                           000000   559 	C$main.c$43$1_0$52 ==.
                                    560 ;	main.c:43: if(RI == 1){
                           000000   561 	C$main.c$44$2_0$53 ==.
                                    562 ;	main.c:44: RI = 0;
                                    563 ;	assignBit
      00006D 10 98 02         [24]  564 	jbc	_RI,00112$
      000070 80 0A            [24]  565 	sjmp	00102$
      000072                        566 00112$:
                           000005   567 	C$main.c$45$2_0$53 ==.
                                    568 ;	main.c:45: return SBUF;
      000072 AE 99            [24]  569 	mov	r6,_SBUF
      000074 7F 00            [12]  570 	mov	r7,#0x00
      000076 8E 82            [24]  571 	mov	dpl, r6
      000078 8F 83            [24]  572 	mov	dph, r7
      00007A 80 03            [24]  573 	sjmp	00104$
      00007C                        574 00102$:
                           00000F   575 	C$main.c$47$2_0$54 ==.
                                    576 ;	main.c:47: return -1;
      00007C 90 FF FF         [24]  577 	mov	dptr,#0xffff
      00007F                        578 00104$:
                           000012   579 	C$main.c$49$1_0$52 ==.
                                    580 ;	main.c:49: }
                           000012   581 	C$main.c$49$1_0$52 ==.
                           000012   582 	XG$custom_getchar$0$0 ==.
      00007F 22               [24]  583 	ret
                                    584 ;------------------------------------------------------------
                                    585 ;Allocation info for local variables in function 'Timer0_ISR'
                                    586 ;------------------------------------------------------------
                           000013   587 	G$Timer0_ISR$0$0 ==.
                           000013   588 	C$main.c$52$1_0$56 ==.
                                    589 ;	main.c:52: void Timer0_ISR(void) __interrupt(1)
                                    590 ;	-----------------------------------------
                                    591 ;	 function Timer0_ISR
                                    592 ;	-----------------------------------------
      000080                        593 _Timer0_ISR:
      000080 C0 21            [24]  594 	push	bits
      000082 C0 E0            [24]  595 	push	acc
      000084 C0 F0            [24]  596 	push	b
      000086 C0 82            [24]  597 	push	dpl
      000088 C0 83            [24]  598 	push	dph
      00008A C0 07            [24]  599 	push	(0+7)
      00008C C0 06            [24]  600 	push	(0+6)
      00008E C0 05            [24]  601 	push	(0+5)
      000090 C0 04            [24]  602 	push	(0+4)
      000092 C0 03            [24]  603 	push	(0+3)
      000094 C0 02            [24]  604 	push	(0+2)
      000096 C0 01            [24]  605 	push	(0+1)
      000098 C0 00            [24]  606 	push	(0+0)
      00009A C0 D0            [24]  607 	push	psw
      00009C 75 D0 00         [24]  608 	mov	psw,#0x00
                           000032   609 	C$main.c$96$1_0$56 ==.
                                    610 ;	main.c:96: TH0 = 0x4C;
      00009F 75 8C 4C         [24]  611 	mov	_TH0,#0x4c
                           000035   612 	C$main.c$97$1_0$56 ==.
                                    613 ;	main.c:97: TL0 = 0x00;
      0000A2 75 8A 00         [24]  614 	mov	_TL0,#0x00
                           000038   615 	C$main.c$98$1_0$56 ==.
                                    616 ;	main.c:98: printf("I");
      0000A5 74 84            [12]  617 	mov	a,#___str_0
      0000A7 C0 E0            [24]  618 	push	acc
      0000A9 74 1A            [12]  619 	mov	a,#(___str_0 >> 8)
      0000AB C0 E0            [24]  620 	push	acc
      0000AD 74 80            [12]  621 	mov	a,#0x80
      0000AF C0 E0            [24]  622 	push	acc
      0000B1 12 10 42         [24]  623 	lcall	_printf
      0000B4 15 81            [12]  624 	dec	sp
      0000B6 15 81            [12]  625 	dec	sp
      0000B8 15 81            [12]  626 	dec	sp
                           00004D   627 	C$main.c$99$1_0$56 ==.
                                    628 ;	main.c:99: if(clock_running) {
      0000BA 90 00 95         [24]  629 	mov	dptr,#_clock_running
      0000BD E0               [24]  630 	movx	a,@dptr
      0000BE FE               [12]  631 	mov	r6,a
      0000BF A3               [24]  632 	inc	dptr
      0000C0 E0               [24]  633 	movx	a,@dptr
      0000C1 4E               [12]  634 	orl	a,r6
      0000C2 70 03            [24]  635 	jnz	00143$
      0000C4 02 01 72         [24]  636 	ljmp	00110$
      0000C7                        637 00143$:
                           00005A   638 	C$main.c$100$2_0$57 ==.
                                    639 ;	main.c:100: HUN_msec++;
      0000C7 90 00 8D         [24]  640 	mov	dptr,#_HUN_msec
      0000CA E0               [24]  641 	movx	a,@dptr
      0000CB FE               [12]  642 	mov	r6,a
      0000CC A3               [24]  643 	inc	dptr
      0000CD E0               [24]  644 	movx	a,@dptr
      0000CE FF               [12]  645 	mov	r7,a
      0000CF 90 00 8D         [24]  646 	mov	dptr,#_HUN_msec
      0000D2 74 01            [12]  647 	mov	a,#0x01
      0000D4 2E               [12]  648 	add	a, r6
      0000D5 F0               [24]  649 	movx	@dptr,a
      0000D6 E4               [12]  650 	clr	a
      0000D7 3F               [12]  651 	addc	a, r7
      0000D8 A3               [24]  652 	inc	dptr
      0000D9 F0               [24]  653 	movx	@dptr,a
                           00006D   654 	C$main.c$101$2_0$57 ==.
                                    655 ;	main.c:101: if(HUN_msec == 2) {
      0000DA 90 00 8D         [24]  656 	mov	dptr,#_HUN_msec
      0000DD E0               [24]  657 	movx	a,@dptr
      0000DE FE               [12]  658 	mov	r6,a
      0000DF A3               [24]  659 	inc	dptr
      0000E0 E0               [24]  660 	movx	a,@dptr
      0000E1 FF               [12]  661 	mov	r7,a
      0000E2 BE 02 05         [24]  662 	cjne	r6,#0x02,00144$
      0000E5 BF 00 02         [24]  663 	cjne	r7,#0x00,00144$
      0000E8 80 03            [24]  664 	sjmp	00145$
      0000EA                        665 00144$:
      0000EA 02 01 72         [24]  666 	ljmp	00110$
      0000ED                        667 00145$:
                           000080   668 	C$main.c$102$3_0$58 ==.
                                    669 ;	main.c:102: HUN_msec = 0;
      0000ED 90 00 8D         [24]  670 	mov	dptr,#_HUN_msec
      0000F0 E4               [12]  671 	clr	a
      0000F1 F0               [24]  672 	movx	@dptr,a
      0000F2 A3               [24]  673 	inc	dptr
      0000F3 F0               [24]  674 	movx	@dptr,a
                           000087   675 	C$main.c$103$3_0$58 ==.
                                    676 ;	main.c:103: P1_3 = !P1_3;
      0000F4 B2 93            [12]  677 	cpl	_P1_3
                           000089   678 	C$main.c$104$3_0$58 ==.
                                    679 ;	main.c:104: one_tenth_sec++;
      0000F6 90 00 8F         [24]  680 	mov	dptr,#_one_tenth_sec
      0000F9 E0               [24]  681 	movx	a,@dptr
      0000FA FE               [12]  682 	mov	r6,a
      0000FB A3               [24]  683 	inc	dptr
      0000FC E0               [24]  684 	movx	a,@dptr
      0000FD FF               [12]  685 	mov	r7,a
      0000FE 90 00 8F         [24]  686 	mov	dptr,#_one_tenth_sec
      000101 74 01            [12]  687 	mov	a,#0x01
      000103 2E               [12]  688 	add	a, r6
      000104 F0               [24]  689 	movx	@dptr,a
      000105 E4               [12]  690 	clr	a
      000106 3F               [12]  691 	addc	a, r7
      000107 A3               [24]  692 	inc	dptr
      000108 F0               [24]  693 	movx	@dptr,a
                           00009C   694 	C$main.c$105$3_0$58 ==.
                                    695 ;	main.c:105: if(one_tenth_sec == 10) {
      000109 90 00 8F         [24]  696 	mov	dptr,#_one_tenth_sec
      00010C E0               [24]  697 	movx	a,@dptr
      00010D FE               [12]  698 	mov	r6,a
      00010E A3               [24]  699 	inc	dptr
      00010F E0               [24]  700 	movx	a,@dptr
      000110 FF               [12]  701 	mov	r7,a
      000111 BE 0A 5E         [24]  702 	cjne	r6,#0x0a,00110$
      000114 BF 00 5B         [24]  703 	cjne	r7,#0x00,00110$
                           0000AA   704 	C$main.c$106$4_0$59 ==.
                                    705 ;	main.c:106: one_tenth_sec = 0;
      000117 90 00 8F         [24]  706 	mov	dptr,#_one_tenth_sec
      00011A E4               [12]  707 	clr	a
      00011B F0               [24]  708 	movx	@dptr,a
      00011C A3               [24]  709 	inc	dptr
      00011D F0               [24]  710 	movx	@dptr,a
                           0000B1   711 	C$main.c$107$4_0$59 ==.
                                    712 ;	main.c:107: P1_6 = !P1_6;
      00011E B2 96            [12]  713 	cpl	_P1_6
                           0000B3   714 	C$main.c$108$4_0$59 ==.
                                    715 ;	main.c:108: sec++;
      000120 90 00 91         [24]  716 	mov	dptr,#_sec
      000123 E0               [24]  717 	movx	a,@dptr
      000124 FE               [12]  718 	mov	r6,a
      000125 A3               [24]  719 	inc	dptr
      000126 E0               [24]  720 	movx	a,@dptr
      000127 FF               [12]  721 	mov	r7,a
      000128 90 00 91         [24]  722 	mov	dptr,#_sec
      00012B 74 01            [12]  723 	mov	a,#0x01
      00012D 2E               [12]  724 	add	a, r6
      00012E F0               [24]  725 	movx	@dptr,a
      00012F E4               [12]  726 	clr	a
      000130 3F               [12]  727 	addc	a, r7
      000131 A3               [24]  728 	inc	dptr
      000132 F0               [24]  729 	movx	@dptr,a
                           0000C6   730 	C$main.c$109$4_0$59 ==.
                                    731 ;	main.c:109: if(sec == 60) {
      000133 90 00 91         [24]  732 	mov	dptr,#_sec
      000136 E0               [24]  733 	movx	a,@dptr
      000137 FE               [12]  734 	mov	r6,a
      000138 A3               [24]  735 	inc	dptr
      000139 E0               [24]  736 	movx	a,@dptr
      00013A FF               [12]  737 	mov	r7,a
      00013B BE 3C 34         [24]  738 	cjne	r6,#0x3c,00110$
      00013E BF 00 31         [24]  739 	cjne	r7,#0x00,00110$
                           0000D4   740 	C$main.c$110$5_0$60 ==.
                                    741 ;	main.c:110: sec = 0;
      000141 90 00 91         [24]  742 	mov	dptr,#_sec
      000144 E4               [12]  743 	clr	a
      000145 F0               [24]  744 	movx	@dptr,a
      000146 A3               [24]  745 	inc	dptr
      000147 F0               [24]  746 	movx	@dptr,a
                           0000DB   747 	C$main.c$111$5_0$60 ==.
                                    748 ;	main.c:111: P1_7 = !P1_7;
      000148 B2 97            [12]  749 	cpl	_P1_7
                           0000DD   750 	C$main.c$112$5_0$60 ==.
                                    751 ;	main.c:112: min++;
      00014A 90 00 93         [24]  752 	mov	dptr,#_min
      00014D E0               [24]  753 	movx	a,@dptr
      00014E FE               [12]  754 	mov	r6,a
      00014F A3               [24]  755 	inc	dptr
      000150 E0               [24]  756 	movx	a,@dptr
      000151 FF               [12]  757 	mov	r7,a
      000152 90 00 93         [24]  758 	mov	dptr,#_min
      000155 74 01            [12]  759 	mov	a,#0x01
      000157 2E               [12]  760 	add	a, r6
      000158 F0               [24]  761 	movx	@dptr,a
      000159 E4               [12]  762 	clr	a
      00015A 3F               [12]  763 	addc	a, r7
      00015B A3               [24]  764 	inc	dptr
      00015C F0               [24]  765 	movx	@dptr,a
                           0000F0   766 	C$main.c$113$5_0$60 ==.
                                    767 ;	main.c:113: if(min == 100) min = 0;
      00015D 90 00 93         [24]  768 	mov	dptr,#_min
      000160 E0               [24]  769 	movx	a,@dptr
      000161 FE               [12]  770 	mov	r6,a
      000162 A3               [24]  771 	inc	dptr
      000163 E0               [24]  772 	movx	a,@dptr
      000164 FF               [12]  773 	mov	r7,a
      000165 BE 64 0A         [24]  774 	cjne	r6,#0x64,00110$
      000168 BF 00 07         [24]  775 	cjne	r7,#0x00,00110$
      00016B 90 00 93         [24]  776 	mov	dptr,#_min
      00016E E4               [12]  777 	clr	a
      00016F F0               [24]  778 	movx	@dptr,a
      000170 A3               [24]  779 	inc	dptr
      000171 F0               [24]  780 	movx	@dptr,a
      000172                        781 00110$:
                           000105   782 	C$main.c$120$1_0$56 ==.
                                    783 ;	main.c:120: lcd_update_flag = 1;
      000172 90 00 97         [24]  784 	mov	dptr,#_lcd_update_flag
      000175 74 01            [12]  785 	mov	a,#0x01
      000177 F0               [24]  786 	movx	@dptr,a
      000178 E4               [12]  787 	clr	a
      000179 A3               [24]  788 	inc	dptr
      00017A F0               [24]  789 	movx	@dptr,a
                           00010E   790 	C$main.c$122$1_0$56 ==.
                                    791 ;	main.c:122: TF0 = 0;
                                    792 ;	assignBit
      00017B C2 8D            [12]  793 	clr	_TF0
                           000110   794 	C$main.c$124$1_0$56 ==.
                                    795 ;	main.c:124: }
      00017D D0 D0            [24]  796 	pop	psw
      00017F D0 00            [24]  797 	pop	(0+0)
      000181 D0 01            [24]  798 	pop	(0+1)
      000183 D0 02            [24]  799 	pop	(0+2)
      000185 D0 03            [24]  800 	pop	(0+3)
      000187 D0 04            [24]  801 	pop	(0+4)
      000189 D0 05            [24]  802 	pop	(0+5)
      00018B D0 06            [24]  803 	pop	(0+6)
      00018D D0 07            [24]  804 	pop	(0+7)
      00018F D0 83            [24]  805 	pop	dph
      000191 D0 82            [24]  806 	pop	dpl
      000193 D0 F0            [24]  807 	pop	b
      000195 D0 E0            [24]  808 	pop	acc
      000197 D0 21            [24]  809 	pop	bits
                           00012C   810 	C$main.c$124$1_0$56 ==.
                           00012C   811 	XG$Timer0_ISR$0$0 ==.
      000199 32               [24]  812 	reti
                                    813 ;------------------------------------------------------------
                                    814 ;Allocation info for local variables in function 'timer0_initialization'
                                    815 ;------------------------------------------------------------
                           00012D   816 	G$timer0_initialization$0$0 ==.
                           00012D   817 	C$main.c$128$1_0$62 ==.
                                    818 ;	main.c:128: void timer0_initialization(void) {
                                    819 ;	-----------------------------------------
                                    820 ;	 function timer0_initialization
                                    821 ;	-----------------------------------------
      00019A                        822 _timer0_initialization:
                           00012D   823 	C$main.c$129$1_0$62 ==.
                                    824 ;	main.c:129: TMOD &= 0xF0;
      00019A 53 89 F0         [24]  825 	anl	_TMOD,#0xf0
                           000130   826 	C$main.c$130$1_0$62 ==.
                                    827 ;	main.c:130: TMOD |= 0x01;   // Timer0 mode 1
      00019D 43 89 01         [24]  828 	orl	_TMOD,#0x01
                           000133   829 	C$main.c$132$1_0$62 ==.
                                    830 ;	main.c:132: TH0 = 0x4C;
      0001A0 75 8C 4C         [24]  831 	mov	_TH0,#0x4c
                           000136   832 	C$main.c$133$1_0$62 ==.
                                    833 ;	main.c:133: TL0 = 0x00;
      0001A3 75 8A 00         [24]  834 	mov	_TL0,#0x00
                           000139   835 	C$main.c$134$1_0$62 ==.
                                    836 ;	main.c:134: TF0 = 0;
                                    837 ;	assignBit
      0001A6 C2 8D            [12]  838 	clr	_TF0
                           00013B   839 	C$main.c$135$1_0$62 ==.
                                    840 ;	main.c:135: ET0 = 1;        // Enable Timer0 interrupt
                                    841 ;	assignBit
      0001A8 D2 A9            [12]  842 	setb	_ET0
                           00013D   843 	C$main.c$136$1_0$62 ==.
                                    844 ;	main.c:136: TR0 = 1;        // Start Timer0
                                    845 ;	assignBit
      0001AA D2 8C            [12]  846 	setb	_TR0
                           00013F   847 	C$main.c$137$1_0$62 ==.
                                    848 ;	main.c:137: EA = 1;         // Enable global interrupts
                                    849 ;	assignBit
      0001AC D2 AF            [12]  850 	setb	_EA
                           000141   851 	C$main.c$138$1_0$62 ==.
                                    852 ;	main.c:138: }
                           000141   853 	C$main.c$138$1_0$62 ==.
                           000141   854 	XG$timer0_initialization$0$0 ==.
      0001AE 22               [24]  855 	ret
                                    856 ;------------------------------------------------------------
                                    857 ;Allocation info for local variables in function 'putchar'
                                    858 ;------------------------------------------------------------
                                    859 ;c                         Allocated with name '_putchar_c_10000_63'
                                    860 ;------------------------------------------------------------
                           000142   861 	G$putchar$0$0 ==.
                           000142   862 	C$main.c$142$1_0$64 ==.
                                    863 ;	main.c:142: int putchar(int c) {
                                    864 ;	-----------------------------------------
                                    865 ;	 function putchar
                                    866 ;	-----------------------------------------
      0001AF                        867 _putchar:
      0001AF AF 83            [24]  868 	mov	r7,dph
      0001B1 E5 82            [12]  869 	mov	a,dpl
      0001B3 90 00 21         [24]  870 	mov	dptr,#_putchar_c_10000_63
      0001B6 F0               [24]  871 	movx	@dptr,a
      0001B7 EF               [12]  872 	mov	a,r7
      0001B8 A3               [24]  873 	inc	dptr
      0001B9 F0               [24]  874 	movx	@dptr,a
                           00014D   875 	C$main.c$143$1_0$64 ==.
                                    876 ;	main.c:143: while (!TI);
      0001BA                        877 00101$:
                           00014D   878 	C$main.c$144$1_0$64 ==.
                                    879 ;	main.c:144: TI = 0;
                                    880 ;	assignBit
      0001BA 10 99 02         [24]  881 	jbc	_TI,00118$
      0001BD 80 FB            [24]  882 	sjmp	00101$
      0001BF                        883 00118$:
                           000152   884 	C$main.c$145$1_0$64 ==.
                                    885 ;	main.c:145: SBUF = c;
      0001BF 90 00 21         [24]  886 	mov	dptr,#_putchar_c_10000_63
      0001C2 E0               [24]  887 	movx	a,@dptr
      0001C3 FE               [12]  888 	mov	r6,a
      0001C4 A3               [24]  889 	inc	dptr
      0001C5 E0               [24]  890 	movx	a,@dptr
      0001C6 FF               [12]  891 	mov	r7,a
      0001C7 8E 99            [24]  892 	mov	_SBUF,r6
                           00015C   893 	C$main.c$146$1_0$64 ==.
                                    894 ;	main.c:146: return c;
      0001C9 8E 82            [24]  895 	mov	dpl, r6
      0001CB 8F 83            [24]  896 	mov	dph, r7
                           000160   897 	C$main.c$147$1_0$64 ==.
                                    898 ;	main.c:147: }
                           000160   899 	C$main.c$147$1_0$64 ==.
                           000160   900 	XG$putchar$0$0 ==.
      0001CD 22               [24]  901 	ret
                                    902 ;------------------------------------------------------------
                                    903 ;Allocation info for local variables in function 'getchar'
                                    904 ;------------------------------------------------------------
                           000161   905 	G$getchar$0$0 ==.
                           000161   906 	C$main.c$151$1_0$66 ==.
                                    907 ;	main.c:151: int getchar(void) {
                                    908 ;	-----------------------------------------
                                    909 ;	 function getchar
                                    910 ;	-----------------------------------------
      0001CE                        911 _getchar:
                           000161   912 	C$main.c$152$1_0$66 ==.
                                    913 ;	main.c:152: while (!RI);
      0001CE                        914 00101$:
                           000161   915 	C$main.c$153$1_0$66 ==.
                                    916 ;	main.c:153: RI = 0;
                                    917 ;	assignBit
      0001CE 10 98 02         [24]  918 	jbc	_RI,00118$
      0001D1 80 FB            [24]  919 	sjmp	00101$
      0001D3                        920 00118$:
                           000166   921 	C$main.c$154$1_0$66 ==.
                                    922 ;	main.c:154: return SBUF;
      0001D3 AE 99            [24]  923 	mov	r6,_SBUF
      0001D5 7F 00            [12]  924 	mov	r7,#0x00
      0001D7 8E 82            [24]  925 	mov	dpl, r6
      0001D9 8F 83            [24]  926 	mov	dph, r7
                           00016E   927 	C$main.c$155$1_0$66 ==.
                                    928 ;	main.c:155: }
                           00016E   929 	C$main.c$155$1_0$66 ==.
                           00016E   930 	XG$getchar$0$0 ==.
      0001DB 22               [24]  931 	ret
                                    932 ;------------------------------------------------------------
                                    933 ;Allocation info for local variables in function 'uart_init'
                                    934 ;------------------------------------------------------------
                           00016F   935 	G$uart_init$0$0 ==.
                           00016F   936 	C$main.c$157$1_0$68 ==.
                                    937 ;	main.c:157: void uart_init(void)
                                    938 ;	-----------------------------------------
                                    939 ;	 function uart_init
                                    940 ;	-----------------------------------------
      0001DC                        941 _uart_init:
                           00016F   942 	C$main.c$159$1_0$68 ==.
                                    943 ;	main.c:159: TR1 = 0;          // Stop Timer 1
                                    944 ;	assignBit
      0001DC C2 8E            [12]  945 	clr	_TR1
                           000171   946 	C$main.c$160$1_0$68 ==.
                                    947 ;	main.c:160: SCON = 0x50;      // UART mode 1 (8-bit), enable reception
      0001DE 75 98 50         [24]  948 	mov	_SCON,#0x50
                           000174   949 	C$main.c$161$1_0$68 ==.
                                    950 ;	main.c:161: TMOD &= 0x0F;     // Clear Timer1 control bits
      0001E1 53 89 0F         [24]  951 	anl	_TMOD,#0x0f
                           000177   952 	C$main.c$162$1_0$68 ==.
                                    953 ;	main.c:162: TMOD |= 0x20;     // Timer1 in mode 2 (8-bit auto-reload)
      0001E4 43 89 20         [24]  954 	orl	_TMOD,#0x20
                           00017A   955 	C$main.c$163$1_0$68 ==.
                                    956 ;	main.c:163: TH1 = 0xFD;
      0001E7 75 8D FD         [24]  957 	mov	_TH1,#0xfd
                           00017D   958 	C$main.c$164$1_0$68 ==.
                                    959 ;	main.c:164: TL1 = 0xFD;
      0001EA 75 8B FD         [24]  960 	mov	_TL1,#0xfd
                           000180   961 	C$main.c$166$1_0$68 ==.
                                    962 ;	main.c:166: TR1 = 1;          // Start Timer 1
                                    963 ;	assignBit
      0001ED D2 8E            [12]  964 	setb	_TR1
                           000182   965 	C$main.c$167$1_0$68 ==.
                                    966 ;	main.c:167: TI = 1;           // Set transmit flag (ready to send)
                                    967 ;	assignBit
      0001EF D2 99            [12]  968 	setb	_TI
                           000184   969 	C$main.c$168$1_0$68 ==.
                                    970 ;	main.c:168: }
                           000184   971 	C$main.c$168$1_0$68 ==.
                           000184   972 	XG$uart_init$0$0 ==.
      0001F1 22               [24]  973 	ret
                                    974 ;------------------------------------------------------------
                                    975 ;Allocation info for local variables in function 'get_int'
                                    976 ;------------------------------------------------------------
                                    977 ;input                     Allocated with name '_get_int_input_10000_70'
                                    978 ;i                         Allocated with name '_get_int_i_10000_70'
                                    979 ;ch                        Allocated with name '_get_int_ch_10000_70'
                                    980 ;------------------------------------------------------------
                           000185   981 	G$get_int$0$0 ==.
                           000185   982 	C$main.c$171$1_0$70 ==.
                                    983 ;	main.c:171: int get_int(void) {
                                    984 ;	-----------------------------------------
                                    985 ;	 function get_int
                                    986 ;	-----------------------------------------
      0001F2                        987 _get_int:
                           000185   988 	C$main.c$176$3_0$73 ==.
                                    989 ;	main.c:176: while (1) {
      0001F2 7E 00            [12]  990 	mov	r6,#0x00
      0001F4 7F 00            [12]  991 	mov	r7,#0x00
      0001F6                        992 00111$:
                           000189   993 	C$main.c$177$2_0$71 ==.
                                    994 ;	main.c:177: ch = getchar();
      0001F6 C0 07            [24]  995 	push	ar7
      0001F8 C0 06            [24]  996 	push	ar6
      0001FA 12 01 CE         [24]  997 	lcall	_getchar
      0001FD AC 82            [24]  998 	mov	r4, dpl
      0001FF D0 06            [24]  999 	pop	ar6
      000201 D0 07            [24] 1000 	pop	ar7
                           000196  1001 	C$main.c$178$2_0$71 ==.
                                   1002 ;	main.c:178: if (ch == '\r' || ch == '\n') { //if newline or carriage return received then break
      000203 BC 0D 02         [24] 1003 	cjne	r4,#0x0d,00146$
      000206 80 03            [24] 1004 	sjmp	00106$
      000208                       1005 00146$:
      000208 BC 0A 1C         [24] 1006 	cjne	r4,#0x0a,00107$
      00020B                       1007 00106$:
                           00019E  1008 	C$main.c$179$3_0$72 ==.
                                   1009 ;	main.c:179: putchar('\n');
      00020B 90 00 0A         [24] 1010 	mov	dptr,#0x000a
      00020E C0 07            [24] 1011 	push	ar7
      000210 C0 06            [24] 1012 	push	ar6
      000212 12 01 AF         [24] 1013 	lcall	_putchar
      000215 D0 06            [24] 1014 	pop	ar6
      000217 D0 07            [24] 1015 	pop	ar7
                           0001AC  1016 	C$main.c$180$3_0$72 ==.
                                   1017 ;	main.c:180: input[i] = '\0';
      000219 EE               [12] 1018 	mov	a,r6
      00021A 24 23            [12] 1019 	add	a, #_get_int_input_10000_70
      00021C F5 82            [12] 1020 	mov	dpl,a
      00021E EF               [12] 1021 	mov	a,r7
      00021F 34 00            [12] 1022 	addc	a, #(_get_int_input_10000_70 >> 8)
      000221 F5 83            [12] 1023 	mov	dph,a
      000223 E4               [12] 1024 	clr	a
      000224 F0               [24] 1025 	movx	@dptr,a
                           0001B8  1026 	C$main.c$181$3_0$72 ==.
                                   1027 ;	main.c:181: break;
      000225 80 58            [24] 1028 	sjmp	00112$
      000227                       1029 00107$:
                           0001BA  1030 	C$main.c$182$2_0$71 ==.
                                   1031 ;	main.c:182: } else if (ch >= '0' && ch <= '9' && i < 5) {
      000227 BC 30 00         [24] 1032 	cjne	r4,#0x30,00149$
      00022A                       1033 00149$:
      00022A 40 33            [24] 1034 	jc	00102$
      00022C EC               [12] 1035 	mov	a,r4
      00022D 24 C6            [12] 1036 	add	a,#0xff - 0x39
      00022F 40 2E            [24] 1037 	jc	00102$
      000231 EE               [12] 1038 	mov	a,r6
      000232 94 05            [12] 1039 	subb	a,#0x05
      000234 EF               [12] 1040 	mov	a,r7
      000235 64 80            [12] 1041 	xrl	a,#0x80
      000237 94 80            [12] 1042 	subb	a,#0x80
      000239 50 24            [24] 1043 	jnc	00102$
                           0001CE  1044 	C$main.c$183$3_0$73 ==.
                                   1045 ;	main.c:183: input[i++] = ch;
      00023B EE               [12] 1046 	mov	a,r6
      00023C 24 23            [12] 1047 	add	a, #_get_int_input_10000_70
      00023E F5 82            [12] 1048 	mov	dpl,a
      000240 EF               [12] 1049 	mov	a,r7
      000241 34 00            [12] 1050 	addc	a, #(_get_int_input_10000_70 >> 8)
      000243 F5 83            [12] 1051 	mov	dph,a
      000245 0E               [12] 1052 	inc	r6
      000246 BE 00 01         [24] 1053 	cjne	r6,#0x00,00153$
      000249 0F               [12] 1054 	inc	r7
      00024A                       1055 00153$:
      00024A EC               [12] 1056 	mov	a,r4
      00024B F0               [24] 1057 	movx	@dptr,a
                           0001DF  1058 	C$main.c$184$3_0$73 ==.
                                   1059 ;	main.c:184: putchar(ch);
      00024C 7D 00            [12] 1060 	mov	r5,#0x00
      00024E 8C 82            [24] 1061 	mov	dpl, r4
      000250 8D 83            [24] 1062 	mov	dph, r5
      000252 C0 07            [24] 1063 	push	ar7
      000254 C0 06            [24] 1064 	push	ar6
      000256 12 01 AF         [24] 1065 	lcall	_putchar
      000259 D0 06            [24] 1066 	pop	ar6
      00025B D0 07            [24] 1067 	pop	ar7
      00025D 80 97            [24] 1068 	sjmp	00111$
      00025F                       1069 00102$:
                           0001F2  1070 	C$main.c$186$3_0$74 ==.
                                   1071 ;	main.c:186: printf("Please enter a digit \r \n");
      00025F C0 07            [24] 1072 	push	ar7
      000261 C0 06            [24] 1073 	push	ar6
      000263 74 86            [12] 1074 	mov	a,#___str_1
      000265 C0 E0            [24] 1075 	push	acc
      000267 74 1A            [12] 1076 	mov	a,#(___str_1 >> 8)
      000269 C0 E0            [24] 1077 	push	acc
      00026B 74 80            [12] 1078 	mov	a,#0x80
      00026D C0 E0            [24] 1079 	push	acc
      00026F 12 10 42         [24] 1080 	lcall	_printf
      000272 15 81            [12] 1081 	dec	sp
      000274 15 81            [12] 1082 	dec	sp
      000276 15 81            [12] 1083 	dec	sp
      000278 D0 06            [24] 1084 	pop	ar6
      00027A D0 07            [24] 1085 	pop	ar7
      00027C 02 01 F6         [24] 1086 	ljmp	00111$
      00027F                       1087 00112$:
                           000212  1088 	C$main.c$189$1_0$70 ==.
                                   1089 ;	main.c:189: return atoi(input); //converts string to integer
      00027F 90 00 23         [24] 1090 	mov	dptr,#_get_int_input_10000_70
      000282 75 F0 00         [24] 1091 	mov	b, #0x00
      000285 12 0E 09         [24] 1092 	lcall	_atoi
                           00021B  1093 	C$main.c$190$1_0$70 ==.
                                   1094 ;	main.c:190: }
                           00021B  1095 	C$main.c$190$1_0$70 ==.
                           00021B  1096 	XG$get_int$0$0 ==.
      000288 22               [24] 1097 	ret
                                   1098 ;------------------------------------------------------------
                                   1099 ;Allocation info for local variables in function 'hex_to_int'
                                   1100 ;------------------------------------------------------------
                                   1101 ;hex_str                   Allocated with name '_hex_to_int_hex_str_10000_75'
                                   1102 ;result                    Allocated with name '_hex_to_int_result_10000_76'
                                   1103 ;i                         Allocated with name '_hex_to_int_i_10000_76'
                                   1104 ;sloc0                     Allocated with name '_hex_to_int_sloc0_1_0'
                                   1105 ;sloc1                     Allocated with name '_hex_to_int_sloc1_1_0'
                                   1106 ;sloc2                     Allocated with name '_hex_to_int_sloc2_1_0'
                                   1107 ;------------------------------------------------------------
                           00021C  1108 	G$hex_to_int$0$0 ==.
                           00021C  1109 	C$main.c$191$1_0$76 ==.
                                   1110 ;	main.c:191: int hex_to_int(char *hex_str) {
                                   1111 ;	-----------------------------------------
                                   1112 ;	 function hex_to_int
                                   1113 ;	-----------------------------------------
      000289                       1114 _hex_to_int:
      000289 AF F0            [24] 1115 	mov	r7,b
      00028B AE 83            [24] 1116 	mov	r6,dph
      00028D E5 82            [12] 1117 	mov	a,dpl
      00028F 90 00 29         [24] 1118 	mov	dptr,#_hex_to_int_hex_str_10000_75
      000292 F0               [24] 1119 	movx	@dptr,a
      000293 EE               [12] 1120 	mov	a,r6
      000294 A3               [24] 1121 	inc	dptr
      000295 F0               [24] 1122 	movx	@dptr,a
      000296 EF               [12] 1123 	mov	a,r7
      000297 A3               [24] 1124 	inc	dptr
      000298 F0               [24] 1125 	movx	@dptr,a
                           00022C  1126 	C$main.c$192$2_0$76 ==.
                                   1127 ;	main.c:192: int result = 0;
      000299 90 00 2C         [24] 1128 	mov	dptr,#_hex_to_int_result_10000_76
      00029C E4               [12] 1129 	clr	a
      00029D F0               [24] 1130 	movx	@dptr,a
      00029E A3               [24] 1131 	inc	dptr
      00029F F0               [24] 1132 	movx	@dptr,a
                           000233  1133 	C$main.c$196$2_0$77 ==.
                                   1134 ;	main.c:196: while (hex_str[i] != '\0') {
      0002A0 90 00 29         [24] 1135 	mov	dptr,#_hex_to_int_hex_str_10000_75
      0002A3 E0               [24] 1136 	movx	a,@dptr
      0002A4 FD               [12] 1137 	mov	r5,a
      0002A5 A3               [24] 1138 	inc	dptr
      0002A6 E0               [24] 1139 	movx	a,@dptr
      0002A7 FE               [12] 1140 	mov	r6,a
      0002A8 A3               [24] 1141 	inc	dptr
      0002A9 E0               [24] 1142 	movx	a,@dptr
      0002AA FF               [12] 1143 	mov	r7,a
      0002AB 8D 02            [24] 1144 	mov	ar2,r5
      0002AD 8E 03            [24] 1145 	mov	ar3,r6
      0002AF 8F 04            [24] 1146 	mov	ar4,r7
      0002B1 8D 14            [24] 1147 	mov	_hex_to_int_sloc0_1_0,r5
      0002B3 8E 15            [24] 1148 	mov	(_hex_to_int_sloc0_1_0 + 1),r6
      0002B5 8F 16            [24] 1149 	mov	(_hex_to_int_sloc0_1_0 + 2),r7
      0002B7 78 00            [12] 1150 	mov	r0,#0x00
      0002B9 79 00            [12] 1151 	mov	r1,#0x00
      0002BB                       1152 00113$:
      0002BB C0 02            [24] 1153 	push	ar2
      0002BD C0 03            [24] 1154 	push	ar3
      0002BF C0 04            [24] 1155 	push	ar4
      0002C1 E8               [12] 1156 	mov	a,r0
      0002C2 25 14            [12] 1157 	add	a, _hex_to_int_sloc0_1_0
      0002C4 FA               [12] 1158 	mov	r2,a
      0002C5 E9               [12] 1159 	mov	a,r1
      0002C6 35 15            [12] 1160 	addc	a, (_hex_to_int_sloc0_1_0 + 1)
      0002C8 FB               [12] 1161 	mov	r3,a
      0002C9 AC 16            [24] 1162 	mov	r4,(_hex_to_int_sloc0_1_0 + 2)
      0002CB 8A 82            [24] 1163 	mov	dpl,r2
      0002CD 8B 83            [24] 1164 	mov	dph,r3
      0002CF 8C F0            [24] 1165 	mov	b,r4
      0002D1 12 1A 64         [24] 1166 	lcall	__gptrget
      0002D4 F5 17            [12] 1167 	mov	_hex_to_int_sloc1_1_0,a
      0002D6 D0 04            [24] 1168 	pop	ar4
      0002D8 D0 03            [24] 1169 	pop	ar3
      0002DA D0 02            [24] 1170 	pop	ar2
      0002DC E5 17            [12] 1171 	mov	a,_hex_to_int_sloc1_1_0
      0002DE 70 03            [24] 1172 	jnz	00166$
      0002E0 02 04 08         [24] 1173 	ljmp	00115$
      0002E3                       1174 00166$:
                           000276  1175 	C$main.c$197$1_0$76 ==.
                                   1176 ;	main.c:197: result = result << 4;  // Shift left by 4 bits
      0002E3 C0 02            [24] 1177 	push	ar2
      0002E5 C0 03            [24] 1178 	push	ar3
      0002E7 C0 04            [24] 1179 	push	ar4
      0002E9 90 00 2C         [24] 1180 	mov	dptr,#_hex_to_int_result_10000_76
      0002EC E0               [24] 1181 	movx	a,@dptr
      0002ED FB               [12] 1182 	mov	r3,a
      0002EE A3               [24] 1183 	inc	dptr
      0002EF E0               [24] 1184 	movx	a,@dptr
      0002F0 C4               [12] 1185 	swap	a
      0002F1 54 F0            [12] 1186 	anl	a,#0xf0
      0002F3 CB               [12] 1187 	xch	a,r3
      0002F4 C4               [12] 1188 	swap	a
      0002F5 CB               [12] 1189 	xch	a,r3
      0002F6 6B               [12] 1190 	xrl	a,r3
      0002F7 CB               [12] 1191 	xch	a,r3
      0002F8 54 F0            [12] 1192 	anl	a,#0xf0
      0002FA CB               [12] 1193 	xch	a,r3
      0002FB 6B               [12] 1194 	xrl	a,r3
      0002FC FC               [12] 1195 	mov	r4,a
      0002FD 90 00 2C         [24] 1196 	mov	dptr,#_hex_to_int_result_10000_76
      000300 EB               [12] 1197 	mov	a,r3
      000301 F0               [24] 1198 	movx	@dptr,a
      000302 EC               [12] 1199 	mov	a,r4
      000303 A3               [24] 1200 	inc	dptr
      000304 F0               [24] 1201 	movx	@dptr,a
                           000298  1202 	C$main.c$200$2_0$77 ==.
                                   1203 ;	main.c:200: if (hex_str[i] >= '0' && hex_str[i] <= '9') {
      000305 C3               [12] 1204 	clr	c
      000306 E5 17            [12] 1205 	mov	a,_hex_to_int_sloc1_1_0
      000308 94 30            [12] 1206 	subb	a,#0x30
      00030A D0 04            [24] 1207 	pop	ar4
      00030C D0 03            [24] 1208 	pop	ar3
      00030E D0 02            [24] 1209 	pop	ar2
      000310 40 3B            [24] 1210 	jc	00110$
      000312 E5 17            [12] 1211 	mov	a,_hex_to_int_sloc1_1_0
      000314 24 C6            [12] 1212 	add	a,#0xff - 0x39
      000316 40 35            [24] 1213 	jc	00110$
                           0002AB  1214 	C$main.c$201$1_0$76 ==.
                                   1215 ;	main.c:201: result = result + hex_str[i] - '0';
      000318 C0 02            [24] 1216 	push	ar2
      00031A C0 03            [24] 1217 	push	ar3
      00031C C0 04            [24] 1218 	push	ar4
      00031E 85 17 18         [24] 1219 	mov	_hex_to_int_sloc2_1_0,_hex_to_int_sloc1_1_0
      000321 75 19 00         [24] 1220 	mov	(_hex_to_int_sloc2_1_0 + 1),#0x00
      000324 90 00 2C         [24] 1221 	mov	dptr,#_hex_to_int_result_10000_76
      000327 E0               [24] 1222 	movx	a,@dptr
      000328 FA               [12] 1223 	mov	r2,a
      000329 A3               [24] 1224 	inc	dptr
      00032A E0               [24] 1225 	movx	a,@dptr
      00032B FC               [12] 1226 	mov	r4,a
      00032C E5 18            [12] 1227 	mov	a,_hex_to_int_sloc2_1_0
      00032E 2A               [12] 1228 	add	a, r2
      00032F FA               [12] 1229 	mov	r2,a
      000330 E5 19            [12] 1230 	mov	a,(_hex_to_int_sloc2_1_0 + 1)
      000332 3C               [12] 1231 	addc	a, r4
      000333 FC               [12] 1232 	mov	r4,a
      000334 EA               [12] 1233 	mov	a,r2
      000335 24 D0            [12] 1234 	add	a,#0xd0
      000337 FA               [12] 1235 	mov	r2,a
      000338 EC               [12] 1236 	mov	a,r4
      000339 34 FF            [12] 1237 	addc	a,#0xff
      00033B FC               [12] 1238 	mov	r4,a
      00033C 90 00 2C         [24] 1239 	mov	dptr,#_hex_to_int_result_10000_76
      00033F EA               [12] 1240 	mov	a,r2
      000340 F0               [24] 1241 	movx	@dptr,a
      000341 EC               [12] 1242 	mov	a,r4
      000342 A3               [24] 1243 	inc	dptr
      000343 F0               [24] 1244 	movx	@dptr,a
      000344 D0 04            [24] 1245 	pop	ar4
      000346 D0 03            [24] 1246 	pop	ar3
      000348 D0 02            [24] 1247 	pop	ar2
      00034A 02 04 00         [24] 1248 	ljmp	00111$
      00034D                       1249 00110$:
                           0002E0  1250 	C$main.c$202$1_0$76 ==.
                                   1251 ;	main.c:202: } else if (hex_str[i] >= 'A' && hex_str[i] <= 'F') {
      00034D C0 02            [24] 1252 	push	ar2
      00034F C0 03            [24] 1253 	push	ar3
      000351 C0 04            [24] 1254 	push	ar4
      000353 E8               [12] 1255 	mov	a,r0
      000354 2D               [12] 1256 	add	a, r5
      000355 FA               [12] 1257 	mov	r2,a
      000356 E9               [12] 1258 	mov	a,r1
      000357 3E               [12] 1259 	addc	a, r6
      000358 FB               [12] 1260 	mov	r3,a
      000359 8F 04            [24] 1261 	mov	ar4,r7
      00035B 8A 82            [24] 1262 	mov	dpl,r2
      00035D 8B 83            [24] 1263 	mov	dph,r3
      00035F 8C F0            [24] 1264 	mov	b,r4
      000361 12 1A 64         [24] 1265 	lcall	__gptrget
      000364 F5 18            [12] 1266 	mov	_hex_to_int_sloc2_1_0,a
      000366 C3               [12] 1267 	clr	c
      000367 94 41            [12] 1268 	subb	a,#0x41
      000369 D0 04            [24] 1269 	pop	ar4
      00036B D0 03            [24] 1270 	pop	ar3
      00036D D0 02            [24] 1271 	pop	ar2
      00036F 40 33            [24] 1272 	jc	00106$
      000371 E5 18            [12] 1273 	mov	a,_hex_to_int_sloc2_1_0
      000373 24 B9            [12] 1274 	add	a,#0xff - 0x46
      000375 40 2D            [24] 1275 	jc	00106$
                           00030A  1276 	C$main.c$203$1_0$76 ==.
                                   1277 ;	main.c:203: result = result + hex_str[i] - 'A' + 10;
      000377 C0 02            [24] 1278 	push	ar2
      000379 C0 03            [24] 1279 	push	ar3
      00037B C0 04            [24] 1280 	push	ar4
      00037D 75 19 00         [24] 1281 	mov	(_hex_to_int_sloc2_1_0 + 1),#0x00
      000380 90 00 2C         [24] 1282 	mov	dptr,#_hex_to_int_result_10000_76
      000383 E0               [24] 1283 	movx	a,@dptr
      000384 FA               [12] 1284 	mov	r2,a
      000385 A3               [24] 1285 	inc	dptr
      000386 E0               [24] 1286 	movx	a,@dptr
      000387 FC               [12] 1287 	mov	r4,a
      000388 E5 18            [12] 1288 	mov	a,_hex_to_int_sloc2_1_0
      00038A 2A               [12] 1289 	add	a, r2
      00038B FA               [12] 1290 	mov	r2,a
      00038C E5 19            [12] 1291 	mov	a,(_hex_to_int_sloc2_1_0 + 1)
      00038E 3C               [12] 1292 	addc	a, r4
      00038F FC               [12] 1293 	mov	r4,a
      000390 90 00 2C         [24] 1294 	mov	dptr,#_hex_to_int_result_10000_76
      000393 74 C9            [12] 1295 	mov	a,#0xc9
      000395 2A               [12] 1296 	add	a, r2
      000396 F0               [24] 1297 	movx	@dptr,a
      000397 74 FF            [12] 1298 	mov	a,#0xff
      000399 3C               [12] 1299 	addc	a, r4
      00039A A3               [24] 1300 	inc	dptr
      00039B F0               [24] 1301 	movx	@dptr,a
      00039C D0 04            [24] 1302 	pop	ar4
      00039E D0 03            [24] 1303 	pop	ar3
      0003A0 D0 02            [24] 1304 	pop	ar2
      0003A2 80 5C            [24] 1305 	sjmp	00111$
      0003A4                       1306 00106$:
                           000337  1307 	C$main.c$204$1_0$76 ==.
                                   1308 ;	main.c:204: } else if (hex_str[i] >= 'a' && hex_str[i] <= 'f') {
      0003A4 C0 05            [24] 1309 	push	ar5
      0003A6 C0 06            [24] 1310 	push	ar6
      0003A8 C0 07            [24] 1311 	push	ar7
      0003AA E8               [12] 1312 	mov	a,r0
      0003AB 2A               [12] 1313 	add	a, r2
      0003AC FD               [12] 1314 	mov	r5,a
      0003AD E9               [12] 1315 	mov	a,r1
      0003AE 3B               [12] 1316 	addc	a, r3
      0003AF FE               [12] 1317 	mov	r6,a
      0003B0 8C 07            [24] 1318 	mov	ar7,r4
      0003B2 8D 82            [24] 1319 	mov	dpl,r5
      0003B4 8E 83            [24] 1320 	mov	dph,r6
      0003B6 8F F0            [24] 1321 	mov	b,r7
      0003B8 12 1A 64         [24] 1322 	lcall	__gptrget
      0003BB F5 18            [12] 1323 	mov	_hex_to_int_sloc2_1_0,a
      0003BD C3               [12] 1324 	clr	c
      0003BE 94 61            [12] 1325 	subb	a,#0x61
      0003C0 D0 07            [24] 1326 	pop	ar7
      0003C2 D0 06            [24] 1327 	pop	ar6
      0003C4 D0 05            [24] 1328 	pop	ar5
      0003C6 40 33            [24] 1329 	jc	00102$
      0003C8 E5 18            [12] 1330 	mov	a,_hex_to_int_sloc2_1_0
      0003CA 24 99            [12] 1331 	add	a,#0xff - 0x66
      0003CC 40 2D            [24] 1332 	jc	00102$
                           000361  1333 	C$main.c$205$1_0$76 ==.
                                   1334 ;	main.c:205: result = result + hex_str[i] - 'a' + 10;
      0003CE C0 02            [24] 1335 	push	ar2
      0003D0 C0 03            [24] 1336 	push	ar3
      0003D2 C0 04            [24] 1337 	push	ar4
      0003D4 75 19 00         [24] 1338 	mov	(_hex_to_int_sloc2_1_0 + 1),#0x00
      0003D7 90 00 2C         [24] 1339 	mov	dptr,#_hex_to_int_result_10000_76
      0003DA E0               [24] 1340 	movx	a,@dptr
      0003DB FA               [12] 1341 	mov	r2,a
      0003DC A3               [24] 1342 	inc	dptr
      0003DD E0               [24] 1343 	movx	a,@dptr
      0003DE FC               [12] 1344 	mov	r4,a
      0003DF E5 18            [12] 1345 	mov	a,_hex_to_int_sloc2_1_0
      0003E1 2A               [12] 1346 	add	a, r2
      0003E2 FA               [12] 1347 	mov	r2,a
      0003E3 E5 19            [12] 1348 	mov	a,(_hex_to_int_sloc2_1_0 + 1)
      0003E5 3C               [12] 1349 	addc	a, r4
      0003E6 FC               [12] 1350 	mov	r4,a
      0003E7 90 00 2C         [24] 1351 	mov	dptr,#_hex_to_int_result_10000_76
      0003EA 74 A9            [12] 1352 	mov	a,#0xa9
      0003EC 2A               [12] 1353 	add	a, r2
      0003ED F0               [24] 1354 	movx	@dptr,a
      0003EE 74 FF            [12] 1355 	mov	a,#0xff
      0003F0 3C               [12] 1356 	addc	a, r4
      0003F1 A3               [24] 1357 	inc	dptr
      0003F2 F0               [24] 1358 	movx	@dptr,a
      0003F3 D0 04            [24] 1359 	pop	ar4
      0003F5 D0 03            [24] 1360 	pop	ar3
      0003F7 D0 02            [24] 1361 	pop	ar2
      0003F9 80 05            [24] 1362 	sjmp	00111$
      0003FB                       1363 00102$:
                           00038E  1364 	C$main.c$207$3_0$81 ==.
                                   1365 ;	main.c:207: return -1;
      0003FB 90 FF FF         [24] 1366 	mov	dptr,#0xffff
      0003FE 80 13            [24] 1367 	sjmp	00116$
      000400                       1368 00111$:
                           000393  1369 	C$main.c$209$2_0$77 ==.
                                   1370 ;	main.c:209: i++;
      000400 08               [12] 1371 	inc	r0
      000401 B8 00 01         [24] 1372 	cjne	r0,#0x00,00173$
      000404 09               [12] 1373 	inc	r1
      000405                       1374 00173$:
      000405 02 02 BB         [24] 1375 	ljmp	00113$
      000408                       1376 00115$:
                           00039B  1377 	C$main.c$211$1_0$76 ==.
                                   1378 ;	main.c:211: return result;
      000408 90 00 2C         [24] 1379 	mov	dptr,#_hex_to_int_result_10000_76
      00040B E0               [24] 1380 	movx	a,@dptr
      00040C FE               [12] 1381 	mov	r6,a
      00040D A3               [24] 1382 	inc	dptr
      00040E E0               [24] 1383 	movx	a,@dptr
                           0003A2  1384 	C$main.c$212$1_0$76 ==.
                                   1385 ;	main.c:212: }
                           0003A2  1386 	C$main.c$212$1_0$76 ==.
                           0003A2  1387 	XG$hex_to_int$0$0 ==.
      00040F 8E 82            [24] 1388 	mov	dpl,r6
      000411 F5 83            [12] 1389 	mov	dph,a
      000413                       1390 00116$:
      000413 22               [24] 1391 	ret
                                   1392 ;------------------------------------------------------------
                                   1393 ;Allocation info for local variables in function 'get_hex_int_value'
                                   1394 ;------------------------------------------------------------
                                   1395 ;input                     Allocated with name '_get_hex_int_value_input_10000_83'
                                   1396 ;i                         Allocated with name '_get_hex_int_value_i_10000_83'
                                   1397 ;ch                        Allocated with name '_get_hex_int_value_ch_10000_83'
                                   1398 ;result                    Allocated with name '_get_hex_int_value_result_10001_88'
                                   1399 ;------------------------------------------------------------
                           0003A7  1400 	G$get_hex_int_value$0$0 ==.
                           0003A7  1401 	C$main.c$214$1_0$83 ==.
                                   1402 ;	main.c:214: int get_hex_int_value(void) {
                                   1403 ;	-----------------------------------------
                                   1404 ;	 function get_hex_int_value
                                   1405 ;	-----------------------------------------
      000414                       1406 _get_hex_int_value:
                           0003A7  1407 	C$main.c$219$3_0$86 ==.
                                   1408 ;	main.c:219: while (1) {
      000414 7E 00            [12] 1409 	mov	r6,#0x00
      000416 7F 00            [12] 1410 	mov	r7,#0x00
      000418                       1411 00115$:
                           0003AB  1412 	C$main.c$220$2_0$84 ==.
                                   1413 ;	main.c:220: ch = getchar();   // waits for char
      000418 C0 07            [24] 1414 	push	ar7
      00041A C0 06            [24] 1415 	push	ar6
      00041C 12 01 CE         [24] 1416 	lcall	_getchar
      00041F AC 82            [24] 1417 	mov	r4, dpl
                           0003B4  1418 	C$main.c$221$2_0$84 ==.
                                   1419 ;	main.c:221: putchar(ch);      // echo back
      000421 8C 03            [24] 1420 	mov	ar3,r4
      000423 7D 00            [12] 1421 	mov	r5,#0x00
      000425 8B 82            [24] 1422 	mov	dpl, r3
      000427 8D 83            [24] 1423 	mov	dph, r5
      000429 C0 04            [24] 1424 	push	ar4
      00042B 12 01 AF         [24] 1425 	lcall	_putchar
      00042E D0 04            [24] 1426 	pop	ar4
      000430 D0 06            [24] 1427 	pop	ar6
      000432 D0 07            [24] 1428 	pop	ar7
                           0003C7  1429 	C$main.c$223$2_0$84 ==.
                                   1430 ;	main.c:223: if (ch == '\r' || ch == '\n') {   // Enter pressed
      000434 BC 0D 02         [24] 1431 	cjne	r4,#0x0d,00164$
      000437 80 03            [24] 1432 	sjmp	00110$
      000439                       1433 00164$:
      000439 BC 0A 0E         [24] 1434 	cjne	r4,#0x0a,00111$
      00043C                       1435 00110$:
                           0003CF  1436 	C$main.c$224$3_0$85 ==.
                                   1437 ;	main.c:224: input[i] = '\0';
      00043C EE               [12] 1438 	mov	a,r6
      00043D 24 2E            [12] 1439 	add	a, #_get_hex_int_value_input_10000_83
      00043F F5 82            [12] 1440 	mov	dpl,a
      000441 EF               [12] 1441 	mov	a,r7
      000442 34 00            [12] 1442 	addc	a, #(_get_hex_int_value_input_10000_83 >> 8)
      000444 F5 83            [12] 1443 	mov	dph,a
      000446 E4               [12] 1444 	clr	a
      000447 F0               [24] 1445 	movx	@dptr,a
                           0003DB  1446 	C$main.c$225$3_0$85 ==.
                                   1447 ;	main.c:225: break;
      000448 80 5C            [24] 1448 	sjmp	00116$
      00044A                       1449 00111$:
                           0003DD  1450 	C$main.c$227$2_0$84 ==.
                                   1451 ;	main.c:227: else if (((ch >= '0' && ch <= '9') ||
      00044A BC 30 00         [24] 1452 	cjne	r4,#0x30,00167$
      00044D                       1453 00167$:
      00044D 40 05            [24] 1454 	jc	00106$
      00044F EC               [12] 1455 	mov	a,r4
      000450 24 C6            [12] 1456 	add	a,#0xff - 0x39
      000452 50 14            [24] 1457 	jnc	00109$
      000454                       1458 00106$:
                           0003E7  1459 	C$main.c$228$2_0$84 ==.
                                   1460 ;	main.c:228: (ch >= 'A' && ch <= 'F') ||
      000454 BC 41 00         [24] 1461 	cjne	r4,#0x41,00170$
      000457                       1462 00170$:
      000457 40 05            [24] 1463 	jc	00108$
      000459 EC               [12] 1464 	mov	a,r4
      00045A 24 B9            [12] 1465 	add	a,#0xff - 0x46
      00045C 50 0A            [24] 1466 	jnc	00109$
      00045E                       1467 00108$:
                           0003F1  1468 	C$main.c$229$2_0$84 ==.
                                   1469 ;	main.c:229: (ch >= 'a' && ch <= 'f')) && i < 5) {
      00045E BC 61 00         [24] 1470 	cjne	r4,#0x61,00173$
      000461                       1471 00173$:
      000461 40 23            [24] 1472 	jc	00102$
      000463 EC               [12] 1473 	mov	a,r4
      000464 24 99            [12] 1474 	add	a,#0xff - 0x66
      000466 40 1E            [24] 1475 	jc	00102$
      000468                       1476 00109$:
      000468 C3               [12] 1477 	clr	c
      000469 EE               [12] 1478 	mov	a,r6
      00046A 94 05            [12] 1479 	subb	a,#0x05
      00046C EF               [12] 1480 	mov	a,r7
      00046D 64 80            [12] 1481 	xrl	a,#0x80
      00046F 94 80            [12] 1482 	subb	a,#0x80
      000471 50 13            [24] 1483 	jnc	00102$
                           000406  1484 	C$main.c$230$3_0$86 ==.
                                   1485 ;	main.c:230: input[i++] = ch;
      000473 EE               [12] 1486 	mov	a,r6
      000474 24 2E            [12] 1487 	add	a, #_get_hex_int_value_input_10000_83
      000476 F5 82            [12] 1488 	mov	dpl,a
      000478 EF               [12] 1489 	mov	a,r7
      000479 34 00            [12] 1490 	addc	a, #(_get_hex_int_value_input_10000_83 >> 8)
      00047B F5 83            [12] 1491 	mov	dph,a
      00047D 0E               [12] 1492 	inc	r6
      00047E BE 00 01         [24] 1493 	cjne	r6,#0x00,00177$
      000481 0F               [12] 1494 	inc	r7
      000482                       1495 00177$:
      000482 EC               [12] 1496 	mov	a,r4
      000483 F0               [24] 1497 	movx	@dptr,a
      000484 80 92            [24] 1498 	sjmp	00115$
      000486                       1499 00102$:
                           000419  1500 	C$main.c$233$3_0$87 ==.
                                   1501 ;	main.c:233: printf("\r\nPlease enter a valid Hex value\r\n");
      000486 C0 07            [24] 1502 	push	ar7
      000488 C0 06            [24] 1503 	push	ar6
      00048A 74 9F            [12] 1504 	mov	a,#___str_2
      00048C C0 E0            [24] 1505 	push	acc
      00048E 74 1A            [12] 1506 	mov	a,#(___str_2 >> 8)
      000490 C0 E0            [24] 1507 	push	acc
      000492 74 80            [12] 1508 	mov	a,#0x80
      000494 C0 E0            [24] 1509 	push	acc
      000496 12 10 42         [24] 1510 	lcall	_printf
      000499 15 81            [12] 1511 	dec	sp
      00049B 15 81            [12] 1512 	dec	sp
      00049D 15 81            [12] 1513 	dec	sp
      00049F D0 06            [24] 1514 	pop	ar6
      0004A1 D0 07            [24] 1515 	pop	ar7
      0004A3 02 04 18         [24] 1516 	ljmp	00115$
      0004A6                       1517 00116$:
                           000439  1518 	C$main.c$237$1_1$88 ==.
                                   1519 ;	main.c:237: int result = hex_to_int(input);
      0004A6 90 00 2E         [24] 1520 	mov	dptr,#_get_hex_int_value_input_10000_83
      0004A9 75 F0 00         [24] 1521 	mov	b, #0x00
      0004AC 12 02 89         [24] 1522 	lcall	_hex_to_int
      0004AF AE 82            [24] 1523 	mov	r6, dpl
      0004B1 AF 83            [24] 1524 	mov	r7, dph
                           000446  1525 	C$main.c$238$1_1$88 ==.
                                   1526 ;	main.c:238: if (result == -1)
      0004B3 BE FF 20         [24] 1527 	cjne	r6,#0xff,00118$
      0004B6 BF FF 1D         [24] 1528 	cjne	r7,#0xff,00118$
                           00044C  1529 	C$main.c$239$1_1$88 ==.
                                   1530 ;	main.c:239: printf("Invalid hexadecimal input.\r\n");
      0004B9 C0 07            [24] 1531 	push	ar7
      0004BB C0 06            [24] 1532 	push	ar6
      0004BD 74 C2            [12] 1533 	mov	a,#___str_3
      0004BF C0 E0            [24] 1534 	push	acc
      0004C1 74 1A            [12] 1535 	mov	a,#(___str_3 >> 8)
      0004C3 C0 E0            [24] 1536 	push	acc
      0004C5 74 80            [12] 1537 	mov	a,#0x80
      0004C7 C0 E0            [24] 1538 	push	acc
      0004C9 12 10 42         [24] 1539 	lcall	_printf
      0004CC 15 81            [12] 1540 	dec	sp
      0004CE 15 81            [12] 1541 	dec	sp
      0004D0 15 81            [12] 1542 	dec	sp
      0004D2 D0 06            [24] 1543 	pop	ar6
      0004D4 D0 07            [24] 1544 	pop	ar7
      0004D6                       1545 00118$:
                           000469  1546 	C$main.c$241$1_1$88 ==.
                                   1547 ;	main.c:241: return result;
      0004D6 8E 82            [24] 1548 	mov	dpl, r6
      0004D8 8F 83            [24] 1549 	mov	dph, r7
                           00046D  1550 	C$main.c$242$1_1$83 ==.
                                   1551 ;	main.c:242: }
                           00046D  1552 	C$main.c$242$1_1$83 ==.
                           00046D  1553 	XG$get_hex_int_value$0$0 ==.
      0004DA 22               [24] 1554 	ret
                                   1555 ;------------------------------------------------------------
                                   1556 ;Allocation info for local variables in function 'delay_ms'
                                   1557 ;------------------------------------------------------------
                                   1558 ;ms                        Allocated with name '_delay_ms_ms_10000_89'
                                   1559 ;i                         Allocated with name '_delay_ms_i_20000_91'
                                   1560 ;------------------------------------------------------------
                           00046E  1561 	G$delay_ms$0$0 ==.
                           00046E  1562 	C$main.c$244$1_1$90 ==.
                                   1563 ;	main.c:244: void delay_ms(unsigned int ms)
                                   1564 ;	-----------------------------------------
                                   1565 ;	 function delay_ms
                                   1566 ;	-----------------------------------------
      0004DB                       1567 _delay_ms:
      0004DB AF 83            [24] 1568 	mov	r7,dph
      0004DD E5 82            [12] 1569 	mov	a,dpl
      0004DF 90 00 34         [24] 1570 	mov	dptr,#_delay_ms_ms_10000_89
      0004E2 F0               [24] 1571 	movx	@dptr,a
      0004E3 EF               [12] 1572 	mov	a,r7
      0004E4 A3               [24] 1573 	inc	dptr
      0004E5 F0               [24] 1574 	movx	@dptr,a
                           000479  1575 	C$main.c$246$1_0$90 ==.
                                   1576 ;	main.c:246: P1_1 = !P1_1;
      0004E6 B2 91            [12] 1577 	cpl	_P1_1
                           00047B  1578 	C$main.c$247$2_0$91 ==.
                                   1579 ;	main.c:247: for(unsigned int i = 0; i< ms; i++)
      0004E8 90 00 34         [24] 1580 	mov	dptr,#_delay_ms_ms_10000_89
      0004EB E0               [24] 1581 	movx	a,@dptr
      0004EC FE               [12] 1582 	mov	r6,a
      0004ED A3               [24] 1583 	inc	dptr
      0004EE E0               [24] 1584 	movx	a,@dptr
      0004EF FF               [12] 1585 	mov	r7,a
      0004F0 7C 00            [12] 1586 	mov	r4,#0x00
      0004F2 7D 00            [12] 1587 	mov	r5,#0x00
      0004F4                       1588 00106$:
      0004F4 C3               [12] 1589 	clr	c
      0004F5 EC               [12] 1590 	mov	a,r4
      0004F6 9E               [12] 1591 	subb	a,r6
      0004F7 ED               [12] 1592 	mov	a,r5
      0004F8 9F               [12] 1593 	subb	a,r7
      0004F9 50 1C            [24] 1594 	jnc	00104$
                           00048E  1595 	C$main.c$251$3_0$92 ==.
                                   1596 ;	main.c:251: TMOD = TMOD & 0xF0;
      0004FB 53 89 F0         [24] 1597 	anl	_TMOD,#0xf0
                           000491  1598 	C$main.c$252$3_0$92 ==.
                                   1599 ;	main.c:252: TMOD = TMOD | 0x01; //Timer 0 mode 1
      0004FE 43 89 01         [24] 1600 	orl	_TMOD,#0x01
                           000494  1601 	C$main.c$254$3_0$92 ==.
                                   1602 ;	main.c:254: TH0 = 0xFC;
      000501 75 8C FC         [24] 1603 	mov	_TH0,#0xfc
                           000497  1604 	C$main.c$255$3_0$92 ==.
                                   1605 ;	main.c:255: TL0 = 0x77;
      000504 75 8A 77         [24] 1606 	mov	_TL0,#0x77
                           00049A  1607 	C$main.c$256$3_0$92 ==.
                                   1608 ;	main.c:256: TR0 = 1; //Start Timer 0
                                   1609 ;	assignBit
      000507 D2 8C            [12] 1610 	setb	_TR0
                           00049C  1611 	C$main.c$257$3_0$92 ==.
                                   1612 ;	main.c:257: while(TF0 == 0);
      000509                       1613 00101$:
      000509 30 8D FD         [24] 1614 	jnb	_TF0,00101$
                           00049F  1615 	C$main.c$258$3_0$92 ==.
                                   1616 ;	main.c:258: TR0 = 0;
                                   1617 ;	assignBit
      00050C C2 8C            [12] 1618 	clr	_TR0
                           0004A1  1619 	C$main.c$259$3_0$92 ==.
                                   1620 ;	main.c:259: TF0 = 0;
                                   1621 ;	assignBit
      00050E C2 8D            [12] 1622 	clr	_TF0
                           0004A3  1623 	C$main.c$247$2_0$91 ==.
                                   1624 ;	main.c:247: for(unsigned int i = 0; i< ms; i++)
      000510 0C               [12] 1625 	inc	r4
      000511 BC 00 E0         [24] 1626 	cjne	r4,#0x00,00106$
      000514 0D               [12] 1627 	inc	r5
      000515 80 DD            [24] 1628 	sjmp	00106$
      000517                       1629 00104$:
                           0004AA  1630 	C$main.c$262$1_0$90 ==.
                                   1631 ;	main.c:262: P1_1 = !P1_1;
      000517 B2 91            [12] 1632 	cpl	_P1_1
                           0004AC  1633 	C$main.c$263$1_0$90 ==.
                                   1634 ;	main.c:263: }
                           0004AC  1635 	C$main.c$263$1_0$90 ==.
                           0004AC  1636 	XG$delay_ms$0$0 ==.
      000519 22               [24] 1637 	ret
                                   1638 ;------------------------------------------------------------
                                   1639 ;Allocation info for local variables in function 'lcdbusywait'
                                   1640 ;------------------------------------------------------------
                                   1641 ;status                    Allocated with name '_lcdbusywait_status_10000_94'
                                   1642 ;------------------------------------------------------------
                           0004AD  1643 	G$lcdbusywait$0$0 ==.
                           0004AD  1644 	C$main.c$265$1_0$94 ==.
                                   1645 ;	main.c:265: void lcdbusywait(void) {
                                   1646 ;	-----------------------------------------
                                   1647 ;	 function lcdbusywait
                                   1648 ;	-----------------------------------------
      00051A                       1649 _lcdbusywait:
                           0004AD  1650 	C$main.c$267$1_0$94 ==.
                                   1651 ;	main.c:267: do {
      00051A                       1652 00101$:
                           0004AD  1653 	C$main.c$268$2_0$95 ==.
                                   1654 ;	main.c:268: status = LCD_CMD_BF;         // Read busy flag MOVX A,@DPTR
      00051A 90 80 02         [24] 1655 	mov	dptr,#0x8002
      00051D E0               [24] 1656 	movx	a,@dptr
                           0004B1  1657 	C$main.c$269$1_0$94 ==.
                                   1658 ;	main.c:269: } while (status & 0x80);      // Wait until not busy
      00051E 20 E7 F9         [24] 1659 	jb	acc.7,00101$
                           0004B4  1660 	C$main.c$270$1_0$94 ==.
                                   1661 ;	main.c:270: }
                           0004B4  1662 	C$main.c$270$1_0$94 ==.
                           0004B4  1663 	XG$lcdbusywait$0$0 ==.
      000521 22               [24] 1664 	ret
                                   1665 ;------------------------------------------------------------
                                   1666 ;Allocation info for local variables in function 'lcdcmd'
                                   1667 ;------------------------------------------------------------
                                   1668 ;cmd                       Allocated with name '_lcdcmd_cmd_10000_96'
                                   1669 ;------------------------------------------------------------
                           0004B5  1670 	G$lcdcmd$0$0 ==.
                           0004B5  1671 	C$main.c$272$1_0$97 ==.
                                   1672 ;	main.c:272: void lcdcmd(unsigned char cmd) {
                                   1673 ;	-----------------------------------------
                                   1674 ;	 function lcdcmd
                                   1675 ;	-----------------------------------------
      000522                       1676 _lcdcmd:
      000522 E5 82            [12] 1677 	mov	a,dpl
      000524 90 00 36         [24] 1678 	mov	dptr,#_lcdcmd_cmd_10000_96
      000527 F0               [24] 1679 	movx	@dptr,a
                           0004BB  1680 	C$main.c$273$1_0$97 ==.
                                   1681 ;	main.c:273: lcdbusywait();
      000528 12 05 1A         [24] 1682 	lcall	_lcdbusywait
                           0004BE  1683 	C$main.c$274$1_0$97 ==.
                                   1684 ;	main.c:274: LCD_CMD_INT = cmd;  // Write MOVX @DPTR,A
      00052B 90 00 36         [24] 1685 	mov	dptr,#_lcdcmd_cmd_10000_96
      00052E E0               [24] 1686 	movx	a,@dptr
      00052F 90 80 00         [24] 1687 	mov	dptr,#0x8000
      000532 F0               [24] 1688 	movx	@dptr,a
                           0004C6  1689 	C$main.c$275$1_0$97 ==.
                                   1690 ;	main.c:275: }
                           0004C6  1691 	C$main.c$275$1_0$97 ==.
                           0004C6  1692 	XG$lcdcmd$0$0 ==.
      000533 22               [24] 1693 	ret
                                   1694 ;------------------------------------------------------------
                                   1695 ;Allocation info for local variables in function 'lcdgotoaddr'
                                   1696 ;------------------------------------------------------------
                                   1697 ;addr                      Allocated with name '_lcdgotoaddr_addr_10000_98'
                                   1698 ;------------------------------------------------------------
                           0004C7  1699 	G$lcdgotoaddr$0$0 ==.
                           0004C7  1700 	C$main.c$280$1_0$99 ==.
                                   1701 ;	main.c:280: void lcdgotoaddr(unsigned char addr)
                                   1702 ;	-----------------------------------------
                                   1703 ;	 function lcdgotoaddr
                                   1704 ;	-----------------------------------------
      000534                       1705 _lcdgotoaddr:
      000534 E5 82            [12] 1706 	mov	a,dpl
      000536 90 00 37         [24] 1707 	mov	dptr,#_lcdgotoaddr_addr_10000_98
      000539 F0               [24] 1708 	movx	@dptr,a
                           0004CD  1709 	C$main.c$283$1_0$99 ==.
                                   1710 ;	main.c:283: lcdbusywait();
      00053A 12 05 1A         [24] 1711 	lcall	_lcdbusywait
                           0004D0  1712 	C$main.c$284$1_0$99 ==.
                                   1713 ;	main.c:284: LCD_CMD_INT = (0x80 | addr);
      00053D 90 00 37         [24] 1714 	mov	dptr,#_lcdgotoaddr_addr_10000_98
      000540 E0               [24] 1715 	movx	a,@dptr
      000541 44 80            [12] 1716 	orl	a,#0x80
      000543 90 80 00         [24] 1717 	mov	dptr,#0x8000
      000546 F0               [24] 1718 	movx	@dptr,a
                           0004DA  1719 	C$main.c$285$1_0$99 ==.
                                   1720 ;	main.c:285: }
                           0004DA  1721 	C$main.c$285$1_0$99 ==.
                           0004DA  1722 	XG$lcdgotoaddr$0$0 ==.
      000547 22               [24] 1723 	ret
                                   1724 ;------------------------------------------------------------
                                   1725 ;Allocation info for local variables in function 'lcdputch'
                                   1726 ;------------------------------------------------------------
                                   1727 ;cc                        Allocated with name '_lcdputch_cc_10000_100'
                                   1728 ;------------------------------------------------------------
                           0004DB  1729 	G$lcdputch$0$0 ==.
                           0004DB  1730 	C$main.c$286$1_0$101 ==.
                                   1731 ;	main.c:286: void lcdputch(char cc) {
                                   1732 ;	-----------------------------------------
                                   1733 ;	 function lcdputch
                                   1734 ;	-----------------------------------------
      000548                       1735 _lcdputch:
      000548 E5 82            [12] 1736 	mov	a,dpl
      00054A 90 00 38         [24] 1737 	mov	dptr,#_lcdputch_cc_10000_100
      00054D F0               [24] 1738 	movx	@dptr,a
                           0004E1  1739 	C$main.c$287$1_0$101 ==.
                                   1740 ;	main.c:287: lcdbusywait();
      00054E 12 05 1A         [24] 1741 	lcall	_lcdbusywait
                           0004E4  1742 	C$main.c$288$1_0$101 ==.
                                   1743 ;	main.c:288: LCD_DATA_WR = cc;
      000551 90 00 38         [24] 1744 	mov	dptr,#_lcdputch_cc_10000_100
      000554 E0               [24] 1745 	movx	a,@dptr
      000555 90 80 01         [24] 1746 	mov	dptr,#0x8001
      000558 F0               [24] 1747 	movx	@dptr,a
                           0004EC  1748 	C$main.c$289$1_0$101 ==.
                                   1749 ;	main.c:289: }
                           0004EC  1750 	C$main.c$289$1_0$101 ==.
                           0004EC  1751 	XG$lcdputch$0$0 ==.
      000559 22               [24] 1752 	ret
                                   1753 ;------------------------------------------------------------
                                   1754 ;Allocation info for local variables in function 'lcdgotooxy'
                                   1755 ;------------------------------------------------------------
                                   1756 ;col                       Allocated with name '_lcdgotooxy_PARM_2'
                                   1757 ;row                       Allocated with name '_lcdgotooxy_row_10000_102'
                                   1758 ;address                   Allocated with name '_lcdgotooxy_address_10000_103'
                                   1759 ;------------------------------------------------------------
                           0004ED  1760 	G$lcdgotooxy$0$0 ==.
                           0004ED  1761 	C$main.c$290$1_0$103 ==.
                                   1762 ;	main.c:290: void lcdgotooxy(unsigned char row, unsigned char col)
                                   1763 ;	-----------------------------------------
                                   1764 ;	 function lcdgotooxy
                                   1765 ;	-----------------------------------------
      00055A                       1766 _lcdgotooxy:
      00055A E5 82            [12] 1767 	mov	a,dpl
      00055C 90 00 3A         [24] 1768 	mov	dptr,#_lcdgotooxy_row_10000_102
      00055F F0               [24] 1769 	movx	@dptr,a
                           0004F3  1770 	C$main.c$295$1_0$103 ==.
                                   1771 ;	main.c:295: if(lcd_update_flag == 1)
      000560 90 00 97         [24] 1772 	mov	dptr,#_lcd_update_flag
      000563 E0               [24] 1773 	movx	a,@dptr
      000564 FE               [12] 1774 	mov	r6,a
      000565 A3               [24] 1775 	inc	dptr
      000566 E0               [24] 1776 	movx	a,@dptr
      000567 FF               [12] 1777 	mov	r7,a
      000568 BE 01 11         [24] 1778 	cjne	r6,#0x01,00111$
      00056B BF 00 0E         [24] 1779 	cjne	r7,#0x00,00111$
                           000501  1780 	C$main.c$297$2_0$104 ==.
                                   1781 ;	main.c:297: address = 0x50 +col;
      00056E 90 00 39         [24] 1782 	mov	dptr,#_lcdgotooxy_PARM_2
      000571 E0               [24] 1783 	movx	a,@dptr
      000572 FF               [12] 1784 	mov	r7,a
      000573 90 00 3B         [24] 1785 	mov	dptr,#_lcdgotooxy_address_10000_103
      000576 74 50            [12] 1786 	mov	a,#0x50
      000578 2F               [12] 1787 	add	a, r7
      000579 F0               [24] 1788 	movx	@dptr,a
      00057A 80 4A            [24] 1789 	sjmp	00112$
      00057C                       1790 00111$:
                           00050F  1791 	C$main.c$299$2_0$105 ==.
                                   1792 ;	main.c:299: if(row == 0)
      00057C 90 00 3A         [24] 1793 	mov	dptr,#_lcdgotooxy_row_10000_102
      00057F E0               [24] 1794 	movx	a,@dptr
      000580 FF               [12] 1795 	mov	r7,a
      000581 70 0A            [24] 1796 	jnz	00108$
                           000516  1797 	C$main.c$301$3_0$106 ==.
                                   1798 ;	main.c:301: address = 0x00 + col;
      000583 90 00 39         [24] 1799 	mov	dptr,#_lcdgotooxy_PARM_2
      000586 E0               [24] 1800 	movx	a,@dptr
      000587 90 00 3B         [24] 1801 	mov	dptr,#_lcdgotooxy_address_10000_103
      00058A F0               [24] 1802 	movx	@dptr,a
      00058B 80 39            [24] 1803 	sjmp	00112$
      00058D                       1804 00108$:
                           000520  1805 	C$main.c$302$2_0$105 ==.
                                   1806 ;	main.c:302: }else if(row == 1)
      00058D BF 01 0E         [24] 1807 	cjne	r7,#0x01,00105$
                           000523  1808 	C$main.c$304$3_0$107 ==.
                                   1809 ;	main.c:304: address = 0x040 + col;
      000590 90 00 39         [24] 1810 	mov	dptr,#_lcdgotooxy_PARM_2
      000593 E0               [24] 1811 	movx	a,@dptr
      000594 FE               [12] 1812 	mov	r6,a
      000595 90 00 3B         [24] 1813 	mov	dptr,#_lcdgotooxy_address_10000_103
      000598 74 40            [12] 1814 	mov	a,#0x40
      00059A 2E               [12] 1815 	add	a, r6
      00059B F0               [24] 1816 	movx	@dptr,a
      00059C 80 28            [24] 1817 	sjmp	00112$
      00059E                       1818 00105$:
                           000531  1819 	C$main.c$305$2_0$105 ==.
                                   1820 ;	main.c:305: }else if(row == 2)
      00059E BF 02 0E         [24] 1821 	cjne	r7,#0x02,00102$
                           000534  1822 	C$main.c$307$3_0$108 ==.
                                   1823 ;	main.c:307: address = 0x10 + col;
      0005A1 90 00 39         [24] 1824 	mov	dptr,#_lcdgotooxy_PARM_2
      0005A4 E0               [24] 1825 	movx	a,@dptr
      0005A5 FF               [12] 1826 	mov	r7,a
      0005A6 90 00 3B         [24] 1827 	mov	dptr,#_lcdgotooxy_address_10000_103
      0005A9 74 10            [12] 1828 	mov	a,#0x10
      0005AB 2F               [12] 1829 	add	a, r7
      0005AC F0               [24] 1830 	movx	@dptr,a
      0005AD 80 17            [24] 1831 	sjmp	00112$
      0005AF                       1832 00102$:
                           000542  1833 	C$main.c$310$3_0$109 ==.
                                   1834 ;	main.c:310: printf("Enter a reasonable coordinate by retrying only 0-2 allowed\r\n");
      0005AF 74 DF            [12] 1835 	mov	a,#___str_4
      0005B1 C0 E0            [24] 1836 	push	acc
      0005B3 74 1A            [12] 1837 	mov	a,#(___str_4 >> 8)
      0005B5 C0 E0            [24] 1838 	push	acc
      0005B7 74 80            [12] 1839 	mov	a,#0x80
      0005B9 C0 E0            [24] 1840 	push	acc
      0005BB 12 10 42         [24] 1841 	lcall	_printf
      0005BE 15 81            [12] 1842 	dec	sp
      0005C0 15 81            [12] 1843 	dec	sp
      0005C2 15 81            [12] 1844 	dec	sp
                           000557  1845 	C$main.c$311$3_0$109 ==.
                                   1846 ;	main.c:311: return;
      0005C4 80 1F            [24] 1847 	sjmp	00113$
      0005C6                       1848 00112$:
                           000559  1849 	C$main.c$314$1_0$103 ==.
                                   1850 ;	main.c:314: lcdgotoaddr(address);
      0005C6 90 00 3B         [24] 1851 	mov	dptr,#_lcdgotooxy_address_10000_103
      0005C9 E0               [24] 1852 	movx	a,@dptr
      0005CA F5 82            [12] 1853 	mov	dpl,a
      0005CC 12 05 34         [24] 1854 	lcall	_lcdgotoaddr
                           000562  1855 	C$main.c$315$1_0$103 ==.
                                   1856 ;	main.c:315: current_row = row;
      0005CF 90 00 3A         [24] 1857 	mov	dptr,#_lcdgotooxy_row_10000_102
      0005D2 E0               [24] 1858 	movx	a,@dptr
      0005D3 90 00 89         [24] 1859 	mov	dptr,#_current_row
      0005D6 F0               [24] 1860 	movx	@dptr,a
      0005D7 E4               [12] 1861 	clr	a
      0005D8 A3               [24] 1862 	inc	dptr
      0005D9 F0               [24] 1863 	movx	@dptr,a
                           00056D  1864 	C$main.c$316$1_0$103 ==.
                                   1865 ;	main.c:316: current_column = col;
      0005DA 90 00 39         [24] 1866 	mov	dptr,#_lcdgotooxy_PARM_2
      0005DD E0               [24] 1867 	movx	a,@dptr
      0005DE 90 00 8B         [24] 1868 	mov	dptr,#_current_column
      0005E1 F0               [24] 1869 	movx	@dptr,a
      0005E2 E4               [12] 1870 	clr	a
      0005E3 A3               [24] 1871 	inc	dptr
      0005E4 F0               [24] 1872 	movx	@dptr,a
      0005E5                       1873 00113$:
                           000578  1874 	C$main.c$317$1_0$103 ==.
                                   1875 ;	main.c:317: }
                           000578  1876 	C$main.c$317$1_0$103 ==.
                           000578  1877 	XG$lcdgotooxy$0$0 ==.
      0005E5 22               [24] 1878 	ret
                                   1879 ;------------------------------------------------------------
                                   1880 ;Allocation info for local variables in function 'lcdputstr'
                                   1881 ;------------------------------------------------------------
                                   1882 ;ss                        Allocated with name '_lcdputstr_ss_10000_110'
                                   1883 ;------------------------------------------------------------
                           000579  1884 	G$lcdputstr$0$0 ==.
                           000579  1885 	C$main.c$319$1_0$111 ==.
                                   1886 ;	main.c:319: void lcdputstr(char *ss)
                                   1887 ;	-----------------------------------------
                                   1888 ;	 function lcdputstr
                                   1889 ;	-----------------------------------------
      0005E6                       1890 _lcdputstr:
      0005E6 AF F0            [24] 1891 	mov	r7,b
      0005E8 AE 83            [24] 1892 	mov	r6,dph
      0005EA E5 82            [12] 1893 	mov	a,dpl
      0005EC 90 00 3C         [24] 1894 	mov	dptr,#_lcdputstr_ss_10000_110
      0005EF F0               [24] 1895 	movx	@dptr,a
      0005F0 EE               [12] 1896 	mov	a,r6
      0005F1 A3               [24] 1897 	inc	dptr
      0005F2 F0               [24] 1898 	movx	@dptr,a
      0005F3 EF               [12] 1899 	mov	a,r7
      0005F4 A3               [24] 1900 	inc	dptr
      0005F5 F0               [24] 1901 	movx	@dptr,a
                           000589  1902 	C$main.c$321$1_0$111 ==.
                                   1903 ;	main.c:321: while(*ss != '\0')
      0005F6 90 00 3C         [24] 1904 	mov	dptr,#_lcdputstr_ss_10000_110
      0005F9 E0               [24] 1905 	movx	a,@dptr
      0005FA FD               [12] 1906 	mov	r5,a
      0005FB A3               [24] 1907 	inc	dptr
      0005FC E0               [24] 1908 	movx	a,@dptr
      0005FD FE               [12] 1909 	mov	r6,a
      0005FE A3               [24] 1910 	inc	dptr
      0005FF E0               [24] 1911 	movx	a,@dptr
      000600 FF               [12] 1912 	mov	r7,a
      000601                       1913 00110$:
      000601 8D 82            [24] 1914 	mov	dpl,r5
      000603 8E 83            [24] 1915 	mov	dph,r6
      000605 8F F0            [24] 1916 	mov	b,r7
      000607 12 1A 64         [24] 1917 	lcall	__gptrget
      00060A FC               [12] 1918 	mov	r4,a
      00060B 70 03            [24] 1919 	jnz	00152$
      00060D 02 06 EF         [24] 1920 	ljmp	00121$
      000610                       1921 00152$:
                           0005A3  1922 	C$main.c$323$2_0$112 ==.
                                   1923 ;	main.c:323: if(*ss == '\n')
      000610 BC 0A 37         [24] 1924 	cjne	r4,#0x0a,00108$
                           0005A6  1925 	C$main.c$325$3_0$113 ==.
                                   1926 ;	main.c:325: current_row++;
      000613 90 00 89         [24] 1927 	mov	dptr,#_current_row
      000616 E0               [24] 1928 	movx	a,@dptr
      000617 FB               [12] 1929 	mov	r3,a
      000618 A3               [24] 1930 	inc	dptr
      000619 E0               [24] 1931 	movx	a,@dptr
      00061A FC               [12] 1932 	mov	r4,a
      00061B 90 00 89         [24] 1933 	mov	dptr,#_current_row
      00061E 74 01            [12] 1934 	mov	a,#0x01
      000620 2B               [12] 1935 	add	a, r3
      000621 F0               [24] 1936 	movx	@dptr,a
      000622 E4               [12] 1937 	clr	a
      000623 3C               [12] 1938 	addc	a, r4
      000624 A3               [24] 1939 	inc	dptr
      000625 F0               [24] 1940 	movx	@dptr,a
                           0005B9  1941 	C$main.c$326$3_0$113 ==.
                                   1942 ;	main.c:326: current_column =0;
      000626 90 00 8B         [24] 1943 	mov	dptr,#_current_column
      000629 E4               [12] 1944 	clr	a
      00062A F0               [24] 1945 	movx	@dptr,a
      00062B A3               [24] 1946 	inc	dptr
      00062C F0               [24] 1947 	movx	@dptr,a
                           0005C0  1948 	C$main.c$327$3_0$113 ==.
                                   1949 ;	main.c:327: if(current_row > 2)
      00062D 90 00 89         [24] 1950 	mov	dptr,#_current_row
      000630 E0               [24] 1951 	movx	a,@dptr
      000631 FB               [12] 1952 	mov	r3,a
      000632 A3               [24] 1953 	inc	dptr
      000633 E0               [24] 1954 	movx	a,@dptr
      000634 FC               [12] 1955 	mov	r4,a
      000635 C3               [12] 1956 	clr	c
      000636 74 02            [12] 1957 	mov	a,#0x02
      000638 9B               [12] 1958 	subb	a,r3
      000639 E4               [12] 1959 	clr	a
      00063A 9C               [12] 1960 	subb	a,r4
      00063B 40 03            [24] 1961 	jc	00155$
      00063D 02 06 DC         [24] 1962 	ljmp	00109$
      000640                       1963 00155$:
                           0005D3  1964 	C$main.c$329$4_0$114 ==.
                                   1965 ;	main.c:329: current_row = 0;
      000640 90 00 89         [24] 1966 	mov	dptr,#_current_row
      000643 E4               [12] 1967 	clr	a
      000644 F0               [24] 1968 	movx	@dptr,a
      000645 A3               [24] 1969 	inc	dptr
      000646 F0               [24] 1970 	movx	@dptr,a
      000647 02 06 DC         [24] 1971 	ljmp	00109$
      00064A                       1972 00108$:
                           0005DD  1973 	C$main.c$333$3_0$115 ==.
                                   1974 ;	main.c:333: lcdgotooxy(current_row, current_column);
      00064A 90 00 89         [24] 1975 	mov	dptr,#_current_row
      00064D E0               [24] 1976 	movx	a,@dptr
      00064E FB               [12] 1977 	mov	r3,a
      00064F A3               [24] 1978 	inc	dptr
      000650 E0               [24] 1979 	movx	a,@dptr
      000651 90 00 8B         [24] 1980 	mov	dptr,#_current_column
      000654 E0               [24] 1981 	movx	a,@dptr
      000655 FA               [12] 1982 	mov	r2,a
      000656 A3               [24] 1983 	inc	dptr
      000657 E0               [24] 1984 	movx	a,@dptr
      000658 90 00 39         [24] 1985 	mov	dptr,#_lcdgotooxy_PARM_2
      00065B EA               [12] 1986 	mov	a,r2
      00065C F0               [24] 1987 	movx	@dptr,a
      00065D 8B 82            [24] 1988 	mov	dpl, r3
      00065F C0 07            [24] 1989 	push	ar7
      000661 C0 06            [24] 1990 	push	ar6
      000663 C0 05            [24] 1991 	push	ar5
      000665 12 05 5A         [24] 1992 	lcall	_lcdgotooxy
      000668 D0 05            [24] 1993 	pop	ar5
      00066A D0 06            [24] 1994 	pop	ar6
      00066C D0 07            [24] 1995 	pop	ar7
                           000601  1996 	C$main.c$334$3_0$115 ==.
                                   1997 ;	main.c:334: lcdputch(*ss);
      00066E 8D 82            [24] 1998 	mov	dpl,r5
      000670 8E 83            [24] 1999 	mov	dph,r6
      000672 8F F0            [24] 2000 	mov	b,r7
      000674 12 1A 64         [24] 2001 	lcall	__gptrget
      000677 F5 82            [12] 2002 	mov	dpl,a
      000679 C0 07            [24] 2003 	push	ar7
      00067B C0 06            [24] 2004 	push	ar6
      00067D C0 05            [24] 2005 	push	ar5
      00067F 12 05 48         [24] 2006 	lcall	_lcdputch
      000682 D0 05            [24] 2007 	pop	ar5
      000684 D0 06            [24] 2008 	pop	ar6
      000686 D0 07            [24] 2009 	pop	ar7
                           00061B  2010 	C$main.c$335$3_0$115 ==.
                                   2011 ;	main.c:335: current_column++;
      000688 90 00 8B         [24] 2012 	mov	dptr,#_current_column
      00068B E0               [24] 2013 	movx	a,@dptr
      00068C FB               [12] 2014 	mov	r3,a
      00068D A3               [24] 2015 	inc	dptr
      00068E E0               [24] 2016 	movx	a,@dptr
      00068F FC               [12] 2017 	mov	r4,a
      000690 90 00 8B         [24] 2018 	mov	dptr,#_current_column
      000693 74 01            [12] 2019 	mov	a,#0x01
      000695 2B               [12] 2020 	add	a, r3
      000696 F0               [24] 2021 	movx	@dptr,a
      000697 E4               [12] 2022 	clr	a
      000698 3C               [12] 2023 	addc	a, r4
      000699 A3               [24] 2024 	inc	dptr
      00069A F0               [24] 2025 	movx	@dptr,a
                           00062E  2026 	C$main.c$337$3_0$115 ==.
                                   2027 ;	main.c:337: if((current_column > 15))
      00069B 90 00 8B         [24] 2028 	mov	dptr,#_current_column
      00069E E0               [24] 2029 	movx	a,@dptr
      00069F FB               [12] 2030 	mov	r3,a
      0006A0 A3               [24] 2031 	inc	dptr
      0006A1 E0               [24] 2032 	movx	a,@dptr
      0006A2 FC               [12] 2033 	mov	r4,a
      0006A3 C3               [12] 2034 	clr	c
      0006A4 74 0F            [12] 2035 	mov	a,#0x0f
      0006A6 9B               [12] 2036 	subb	a,r3
      0006A7 E4               [12] 2037 	clr	a
      0006A8 9C               [12] 2038 	subb	a,r4
      0006A9 50 31            [24] 2039 	jnc	00109$
                           00063E  2040 	C$main.c$339$4_0$116 ==.
                                   2041 ;	main.c:339: current_column =0;
      0006AB 90 00 8B         [24] 2042 	mov	dptr,#_current_column
      0006AE E4               [12] 2043 	clr	a
      0006AF F0               [24] 2044 	movx	@dptr,a
      0006B0 A3               [24] 2045 	inc	dptr
      0006B1 F0               [24] 2046 	movx	@dptr,a
                           000645  2047 	C$main.c$340$4_0$116 ==.
                                   2048 ;	main.c:340: current_row++;
      0006B2 90 00 89         [24] 2049 	mov	dptr,#_current_row
      0006B5 E0               [24] 2050 	movx	a,@dptr
      0006B6 FB               [12] 2051 	mov	r3,a
      0006B7 A3               [24] 2052 	inc	dptr
      0006B8 E0               [24] 2053 	movx	a,@dptr
      0006B9 FC               [12] 2054 	mov	r4,a
      0006BA 90 00 89         [24] 2055 	mov	dptr,#_current_row
      0006BD 74 01            [12] 2056 	mov	a,#0x01
      0006BF 2B               [12] 2057 	add	a, r3
      0006C0 F0               [24] 2058 	movx	@dptr,a
      0006C1 E4               [12] 2059 	clr	a
      0006C2 3C               [12] 2060 	addc	a, r4
      0006C3 A3               [24] 2061 	inc	dptr
      0006C4 F0               [24] 2062 	movx	@dptr,a
                           000658  2063 	C$main.c$341$4_0$116 ==.
                                   2064 ;	main.c:341: if(current_row >2)
      0006C5 90 00 89         [24] 2065 	mov	dptr,#_current_row
      0006C8 E0               [24] 2066 	movx	a,@dptr
      0006C9 FB               [12] 2067 	mov	r3,a
      0006CA A3               [24] 2068 	inc	dptr
      0006CB E0               [24] 2069 	movx	a,@dptr
      0006CC FC               [12] 2070 	mov	r4,a
      0006CD C3               [12] 2071 	clr	c
      0006CE 74 02            [12] 2072 	mov	a,#0x02
      0006D0 9B               [12] 2073 	subb	a,r3
      0006D1 E4               [12] 2074 	clr	a
      0006D2 9C               [12] 2075 	subb	a,r4
      0006D3 50 07            [24] 2076 	jnc	00109$
                           000668  2077 	C$main.c$343$5_0$117 ==.
                                   2078 ;	main.c:343: current_row = 0;
      0006D5 90 00 89         [24] 2079 	mov	dptr,#_current_row
      0006D8 E4               [12] 2080 	clr	a
      0006D9 F0               [24] 2081 	movx	@dptr,a
      0006DA A3               [24] 2082 	inc	dptr
      0006DB F0               [24] 2083 	movx	@dptr,a
      0006DC                       2084 00109$:
                           00066F  2085 	C$main.c$347$2_0$112 ==.
                                   2086 ;	main.c:347: ss++;
      0006DC 0D               [12] 2087 	inc	r5
      0006DD BD 00 01         [24] 2088 	cjne	r5,#0x00,00158$
      0006E0 0E               [12] 2089 	inc	r6
      0006E1                       2090 00158$:
      0006E1 90 00 3C         [24] 2091 	mov	dptr,#_lcdputstr_ss_10000_110
      0006E4 ED               [12] 2092 	mov	a,r5
      0006E5 F0               [24] 2093 	movx	@dptr,a
      0006E6 EE               [12] 2094 	mov	a,r6
      0006E7 A3               [24] 2095 	inc	dptr
      0006E8 F0               [24] 2096 	movx	@dptr,a
      0006E9 EF               [12] 2097 	mov	a,r7
      0006EA A3               [24] 2098 	inc	dptr
      0006EB F0               [24] 2099 	movx	@dptr,a
      0006EC 02 06 01         [24] 2100 	ljmp	00110$
      0006EF                       2101 00121$:
      0006EF 90 00 3C         [24] 2102 	mov	dptr,#_lcdputstr_ss_10000_110
      0006F2 ED               [12] 2103 	mov	a,r5
      0006F3 F0               [24] 2104 	movx	@dptr,a
      0006F4 EE               [12] 2105 	mov	a,r6
      0006F5 A3               [24] 2106 	inc	dptr
      0006F6 F0               [24] 2107 	movx	@dptr,a
      0006F7 EF               [12] 2108 	mov	a,r7
      0006F8 A3               [24] 2109 	inc	dptr
      0006F9 F0               [24] 2110 	movx	@dptr,a
                           00068D  2111 	C$main.c$349$1_0$111 ==.
                                   2112 ;	main.c:349: }
                           00068D  2113 	C$main.c$349$1_0$111 ==.
                           00068D  2114 	XG$lcdputstr$0$0 ==.
      0006FA 22               [24] 2115 	ret
                                   2116 ;------------------------------------------------------------
                                   2117 ;Allocation info for local variables in function 'lcdclear'
                                   2118 ;------------------------------------------------------------
                           00068E  2119 	G$lcdclear$0$0 ==.
                           00068E  2120 	C$main.c$351$1_0$119 ==.
                                   2121 ;	main.c:351: void lcdclear(void)__critical
                                   2122 ;	-----------------------------------------
                                   2123 ;	 function lcdclear
                                   2124 ;	-----------------------------------------
      0006FB                       2125 _lcdclear:
      0006FB D3               [12] 2126 	setb	c
      0006FC 10 AF 01         [24] 2127 	jbc	ea,00103$
      0006FF C3               [12] 2128 	clr	c
      000700                       2129 00103$:
      000700 C0 D0            [24] 2130 	push	psw
                           000695  2131 	C$main.c$354$1_0$119 ==.
                                   2132 ;	main.c:354: lcdcmd(0x01);
      000702 75 82 01         [24] 2133 	mov	dpl, #0x01
      000705 12 05 22         [24] 2134 	lcall	_lcdcmd
                           00069B  2135 	C$main.c$355$1_0$119 ==.
                                   2136 ;	main.c:355: delay_ms(2);
      000708 90 00 02         [24] 2137 	mov	dptr,#0x0002
      00070B 12 04 DB         [24] 2138 	lcall	_delay_ms
                           0006A1  2139 	C$main.c$356$1_0$119 ==.
                                   2140 ;	main.c:356: lcdgotooxy(0,0); //Move to Left Edge of LCD
      00070E 90 00 39         [24] 2141 	mov	dptr,#_lcdgotooxy_PARM_2
      000711 E4               [12] 2142 	clr	a
      000712 F0               [24] 2143 	movx	@dptr,a
      000713 75 82 00         [24] 2144 	mov	dpl, #0x00
      000716 12 05 5A         [24] 2145 	lcall	_lcdgotooxy
                           0006AC  2146 	C$main.c$358$1_0$119 ==.
                                   2147 ;	main.c:358: }
      000719 D0 D0            [24] 2148 	pop	psw
      00071B 92 AF            [24] 2149 	mov	ea,c
                           0006B0  2150 	C$main.c$358$1_0$119 ==.
                           0006B0  2151 	XG$lcdclear$0$0 ==.
      00071D 22               [24] 2152 	ret
                                   2153 ;------------------------------------------------------------
                                   2154 ;Allocation info for local variables in function 'lcdinit'
                                   2155 ;------------------------------------------------------------
                           0006B1  2156 	G$lcdinit$0$0 ==.
                           0006B1  2157 	C$main.c$360$1_0$121 ==.
                                   2158 ;	main.c:360: void lcdinit(void) {
                                   2159 ;	-----------------------------------------
                                   2160 ;	 function lcdinit
                                   2161 ;	-----------------------------------------
      00071E                       2162 _lcdinit:
                           0006B1  2163 	C$main.c$362$1_0$121 ==.
                                   2164 ;	main.c:362: delay_ms(30);
      00071E 90 00 1E         [24] 2165 	mov	dptr,#0x001e
      000721 12 04 DB         [24] 2166 	lcall	_delay_ms
                           0006B7  2167 	C$main.c$363$1_0$121 ==.
                                   2168 ;	main.c:363: LCD_CMD_INT = 0x30;
      000724 90 80 00         [24] 2169 	mov	dptr,#0x8000
      000727 74 30            [12] 2170 	mov	a,#0x30
      000729 F0               [24] 2171 	movx	@dptr,a
                           0006BD  2172 	C$main.c$365$1_0$121 ==.
                                   2173 ;	main.c:365: delay_ms(70);
      00072A 90 00 46         [24] 2174 	mov	dptr,#0x0046
      00072D 12 04 DB         [24] 2175 	lcall	_delay_ms
                           0006C3  2176 	C$main.c$366$1_0$121 ==.
                                   2177 ;	main.c:366: LCD_CMD_INT = 0x30;
      000730 90 80 00         [24] 2178 	mov	dptr,#0x8000
      000733 74 30            [12] 2179 	mov	a,#0x30
      000735 F0               [24] 2180 	movx	@dptr,a
                           0006C9  2181 	C$main.c$368$1_0$121 ==.
                                   2182 ;	main.c:368: delay_ms(30);
      000736 90 00 1E         [24] 2183 	mov	dptr,#0x001e
      000739 12 04 DB         [24] 2184 	lcall	_delay_ms
                           0006CF  2185 	C$main.c$370$1_0$121 ==.
                                   2186 ;	main.c:370: LCD_CMD_INT = 0x30;
      00073C 90 80 00         [24] 2187 	mov	dptr,#0x8000
      00073F 74 30            [12] 2188 	mov	a,#0x30
      000741 F0               [24] 2189 	movx	@dptr,a
                           0006D5  2190 	C$main.c$371$1_0$121 ==.
                                   2191 ;	main.c:371: lcdbusywait();
      000742 12 05 1A         [24] 2192 	lcall	_lcdbusywait
                           0006D8  2193 	C$main.c$372$1_0$121 ==.
                                   2194 ;	main.c:372: lcdcmd(0x38);   // Function set: 8-bit, 2 lines, 5x7 dots
      000745 75 82 38         [24] 2195 	mov	dpl, #0x38
      000748 12 05 22         [24] 2196 	lcall	_lcdcmd
                           0006DE  2197 	C$main.c$373$1_0$121 ==.
                                   2198 ;	main.c:373: lcdcmd(0x08);
      00074B 75 82 08         [24] 2199 	mov	dpl, #0x08
      00074E 12 05 22         [24] 2200 	lcall	_lcdcmd
                           0006E4  2201 	C$main.c$374$1_0$121 ==.
                                   2202 ;	main.c:374: lcdcmd(0x0c);   // Display ON, cursor OFF
      000751 75 82 0C         [24] 2203 	mov	dpl, #0x0c
      000754 12 05 22         [24] 2204 	lcall	_lcdcmd
                           0006EA  2205 	C$main.c$375$1_0$121 ==.
                                   2206 ;	main.c:375: lcdcmd(0x0F);   // Function Cursor ON
      000757 75 82 0F         [24] 2207 	mov	dpl, #0x0f
      00075A 12 05 22         [24] 2208 	lcall	_lcdcmd
                           0006F0  2209 	C$main.c$376$1_0$121 ==.
                                   2210 ;	main.c:376: lcdcmd(0x06);   // Entry mode set (auto-increment)
      00075D 75 82 06         [24] 2211 	mov	dpl, #0x06
      000760 12 05 22         [24] 2212 	lcall	_lcdcmd
                           0006F6  2213 	C$main.c$377$1_0$121 ==.
                                   2214 ;	main.c:377: lcdcmd(0x01); //Clear screen
      000763 75 82 01         [24] 2215 	mov	dpl, #0x01
      000766 12 05 22         [24] 2216 	lcall	_lcdcmd
                           0006FC  2217 	C$main.c$378$1_0$121 ==.
                                   2218 ;	main.c:378: printf("LCD Initialization Completed");
      000769 74 1C            [12] 2219 	mov	a,#___str_5
      00076B C0 E0            [24] 2220 	push	acc
      00076D 74 1B            [12] 2221 	mov	a,#(___str_5 >> 8)
      00076F C0 E0            [24] 2222 	push	acc
      000771 74 80            [12] 2223 	mov	a,#0x80
      000773 C0 E0            [24] 2224 	push	acc
      000775 12 10 42         [24] 2225 	lcall	_printf
      000778 15 81            [12] 2226 	dec	sp
      00077A 15 81            [12] 2227 	dec	sp
      00077C 15 81            [12] 2228 	dec	sp
                           000711  2229 	C$main.c$379$1_0$121 ==.
                                   2230 ;	main.c:379: }
                           000711  2231 	C$main.c$379$1_0$121 ==.
                           000711  2232 	XG$lcdinit$0$0 ==.
      00077E 22               [24] 2233 	ret
                                   2234 ;------------------------------------------------------------
                                   2235 ;Allocation info for local variables in function 'lcd_user_interface'
                                   2236 ;------------------------------------------------------------
                           000712  2237 	G$lcd_user_interface$0$0 ==.
                           000712  2238 	C$main.c$381$1_0$123 ==.
                                   2239 ;	main.c:381: void lcd_user_interface(void)
                                   2240 ;	-----------------------------------------
                                   2241 ;	 function lcd_user_interface
                                   2242 ;	-----------------------------------------
      00077F                       2243 _lcd_user_interface:
                           000712  2244 	C$main.c$384$1_0$123 ==.
                                   2245 ;	main.c:384: printf("\r\n LCD User Interface \r\n");
      00077F 74 39            [12] 2246 	mov	a,#___str_6
      000781 C0 E0            [24] 2247 	push	acc
      000783 74 1B            [12] 2248 	mov	a,#(___str_6 >> 8)
      000785 C0 E0            [24] 2249 	push	acc
      000787 74 80            [12] 2250 	mov	a,#0x80
      000789 C0 E0            [24] 2251 	push	acc
      00078B 12 10 42         [24] 2252 	lcall	_printf
      00078E 15 81            [12] 2253 	dec	sp
      000790 15 81            [12] 2254 	dec	sp
      000792 15 81            [12] 2255 	dec	sp
                           000727  2256 	C$main.c$385$1_0$123 ==.
                                   2257 ;	main.c:385: printf("Enter 1 to print a character \r\n");
      000794 74 52            [12] 2258 	mov	a,#___str_7
      000796 C0 E0            [24] 2259 	push	acc
      000798 74 1B            [12] 2260 	mov	a,#(___str_7 >> 8)
      00079A C0 E0            [24] 2261 	push	acc
      00079C 74 80            [12] 2262 	mov	a,#0x80
      00079E C0 E0            [24] 2263 	push	acc
      0007A0 12 10 42         [24] 2264 	lcall	_printf
      0007A3 15 81            [12] 2265 	dec	sp
      0007A5 15 81            [12] 2266 	dec	sp
      0007A7 15 81            [12] 2267 	dec	sp
                           00073C  2268 	C$main.c$386$1_0$123 ==.
                                   2269 ;	main.c:386: printf("Enter 2 to input a string to print \r\n");
      0007A9 74 72            [12] 2270 	mov	a,#___str_8
      0007AB C0 E0            [24] 2271 	push	acc
      0007AD 74 1B            [12] 2272 	mov	a,#(___str_8 >> 8)
      0007AF C0 E0            [24] 2273 	push	acc
      0007B1 74 80            [12] 2274 	mov	a,#0x80
      0007B3 C0 E0            [24] 2275 	push	acc
      0007B5 12 10 42         [24] 2276 	lcall	_printf
      0007B8 15 81            [12] 2277 	dec	sp
      0007BA 15 81            [12] 2278 	dec	sp
      0007BC 15 81            [12] 2279 	dec	sp
                           000751  2280 	C$main.c$387$1_0$123 ==.
                                   2281 ;	main.c:387: printf("Enter 3 to Clear the LCD screen \r\n");
      0007BE 74 98            [12] 2282 	mov	a,#___str_9
      0007C0 C0 E0            [24] 2283 	push	acc
      0007C2 74 1B            [12] 2284 	mov	a,#(___str_9 >> 8)
      0007C4 C0 E0            [24] 2285 	push	acc
      0007C6 74 80            [12] 2286 	mov	a,#0x80
      0007C8 C0 E0            [24] 2287 	push	acc
      0007CA 12 10 42         [24] 2288 	lcall	_printf
      0007CD 15 81            [12] 2289 	dec	sp
      0007CF 15 81            [12] 2290 	dec	sp
      0007D1 15 81            [12] 2291 	dec	sp
                           000766  2292 	C$main.c$388$1_0$123 ==.
                                   2293 ;	main.c:388: printf("Enter 4 to Move cursor to a specific row and column \r\n");
      0007D3 74 BB            [12] 2294 	mov	a,#___str_10
      0007D5 C0 E0            [24] 2295 	push	acc
      0007D7 74 1B            [12] 2296 	mov	a,#(___str_10 >> 8)
      0007D9 C0 E0            [24] 2297 	push	acc
      0007DB 74 80            [12] 2298 	mov	a,#0x80
      0007DD C0 E0            [24] 2299 	push	acc
      0007DF 12 10 42         [24] 2300 	lcall	_printf
      0007E2 15 81            [12] 2301 	dec	sp
      0007E4 15 81            [12] 2302 	dec	sp
      0007E6 15 81            [12] 2303 	dec	sp
                           00077B  2304 	C$main.c$389$1_0$123 ==.
                                   2305 ;	main.c:389: printf("Enter 5 Stop the Clock...... \r\n");
      0007E8 74 F2            [12] 2306 	mov	a,#___str_11
      0007EA C0 E0            [24] 2307 	push	acc
      0007EC 74 1B            [12] 2308 	mov	a,#(___str_11 >> 8)
      0007EE C0 E0            [24] 2309 	push	acc
      0007F0 74 80            [12] 2310 	mov	a,#0x80
      0007F2 C0 E0            [24] 2311 	push	acc
      0007F4 12 10 42         [24] 2312 	lcall	_printf
      0007F7 15 81            [12] 2313 	dec	sp
      0007F9 15 81            [12] 2314 	dec	sp
      0007FB 15 81            [12] 2315 	dec	sp
                           000790  2316 	C$main.c$390$1_0$123 ==.
                                   2317 ;	main.c:390: printf("Enter 6 Restart the clock from its current time...... \r\n");
      0007FD 74 12            [12] 2318 	mov	a,#___str_12
      0007FF C0 E0            [24] 2319 	push	acc
      000801 74 1C            [12] 2320 	mov	a,#(___str_12 >> 8)
      000803 C0 E0            [24] 2321 	push	acc
      000805 74 80            [12] 2322 	mov	a,#0x80
      000807 C0 E0            [24] 2323 	push	acc
      000809 12 10 42         [24] 2324 	lcall	_printf
      00080C 15 81            [12] 2325 	dec	sp
      00080E 15 81            [12] 2326 	dec	sp
      000810 15 81            [12] 2327 	dec	sp
                           0007A5  2328 	C$main.c$391$1_0$123 ==.
                                   2329 ;	main.c:391: printf("Enter 7 Reset the clock to 00.00.0...... \r\n");
      000812 74 4B            [12] 2330 	mov	a,#___str_13
      000814 C0 E0            [24] 2331 	push	acc
      000816 74 1C            [12] 2332 	mov	a,#(___str_13 >> 8)
      000818 C0 E0            [24] 2333 	push	acc
      00081A 74 80            [12] 2334 	mov	a,#0x80
      00081C C0 E0            [24] 2335 	push	acc
      00081E 12 10 42         [24] 2336 	lcall	_printf
      000821 15 81            [12] 2337 	dec	sp
      000823 15 81            [12] 2338 	dec	sp
      000825 15 81            [12] 2339 	dec	sp
                           0007BA  2340 	C$main.c$392$1_0$123 ==.
                                   2341 ;	main.c:392: printf("Enter 8 Exit...... \r\n");
      000827 74 77            [12] 2342 	mov	a,#___str_14
      000829 C0 E0            [24] 2343 	push	acc
      00082B 74 1C            [12] 2344 	mov	a,#(___str_14 >> 8)
      00082D C0 E0            [24] 2345 	push	acc
      00082F 74 80            [12] 2346 	mov	a,#0x80
      000831 C0 E0            [24] 2347 	push	acc
      000833 12 10 42         [24] 2348 	lcall	_printf
      000836 15 81            [12] 2349 	dec	sp
      000838 15 81            [12] 2350 	dec	sp
      00083A 15 81            [12] 2351 	dec	sp
                           0007CF  2352 	C$main.c$393$1_0$123 ==.
                                   2353 ;	main.c:393: }
                           0007CF  2354 	C$main.c$393$1_0$123 ==.
                           0007CF  2355 	XG$lcd_user_interface$0$0 ==.
      00083C 22               [24] 2356 	ret
                                   2357 ;------------------------------------------------------------
                                   2358 ;Allocation info for local variables in function 'main'
                                   2359 ;------------------------------------------------------------
                                   2360 ;saved_row                 Allocated with name '_main_saved_row_30000_127'
                                   2361 ;saved_col                 Allocated with name '_main_saved_col_30000_127'
                                   2362 ;choice                    Allocated with name '_main_choice_20001_128'
                                   2363 ;------------------------------------------------------------
                           0007D0  2364 	G$main$0$0 ==.
                           0007D0  2365 	C$main.c$394$1_0$125 ==.
                                   2366 ;	main.c:394: void main(void) {
                                   2367 ;	-----------------------------------------
                                   2368 ;	 function main
                                   2369 ;	-----------------------------------------
      00083D                       2370 _main:
                           0007D0  2371 	C$main.c$395$1_0$125 ==.
                                   2372 ;	main.c:395: uart_init();
      00083D 12 01 DC         [24] 2373 	lcall	_uart_init
                           0007D3  2374 	C$main.c$396$1_0$125 ==.
                                   2375 ;	main.c:396: delay_ms(40);
      000840 90 00 28         [24] 2376 	mov	dptr,#0x0028
      000843 12 04 DB         [24] 2377 	lcall	_delay_ms
                           0007D9  2378 	C$main.c$397$1_0$125 ==.
                                   2379 ;	main.c:397: lcdinit();
      000846 12 07 1E         [24] 2380 	lcall	_lcdinit
                           0007DC  2381 	C$main.c$398$1_0$125 ==.
                                   2382 ;	main.c:398: lcdcmd(0x0C);
      000849 75 82 0C         [24] 2383 	mov	dpl, #0x0c
      00084C 12 05 22         [24] 2384 	lcall	_lcdcmd
                           0007E2  2385 	C$main.c$399$1_0$125 ==.
                                   2386 ;	main.c:399: lcdclear();
      00084F 12 06 FB         [24] 2387 	lcall	_lcdclear
                           0007E5  2388 	C$main.c$400$1_0$125 ==.
                                   2389 ;	main.c:400: printf("Stuck 8");
      000852 74 8D            [12] 2390 	mov	a,#___str_15
      000854 C0 E0            [24] 2391 	push	acc
      000856 74 1C            [12] 2392 	mov	a,#(___str_15 >> 8)
      000858 C0 E0            [24] 2393 	push	acc
      00085A 74 80            [12] 2394 	mov	a,#0x80
      00085C C0 E0            [24] 2395 	push	acc
      00085E 12 10 42         [24] 2396 	lcall	_printf
      000861 15 81            [12] 2397 	dec	sp
      000863 15 81            [12] 2398 	dec	sp
      000865 15 81            [12] 2399 	dec	sp
                           0007FA  2400 	C$main.c$401$1_0$125 ==.
                                   2401 ;	main.c:401: lcdgotooxy(0,0);
      000867 90 00 39         [24] 2402 	mov	dptr,#_lcdgotooxy_PARM_2
      00086A E4               [12] 2403 	clr	a
      00086B F0               [24] 2404 	movx	@dptr,a
      00086C 75 82 00         [24] 2405 	mov	dpl, #0x00
      00086F 12 05 5A         [24] 2406 	lcall	_lcdgotooxy
                           000805  2407 	C$main.c$402$1_0$125 ==.
                                   2408 ;	main.c:402: printf("Stuck 9");
      000872 74 95            [12] 2409 	mov	a,#___str_16
      000874 C0 E0            [24] 2410 	push	acc
      000876 74 1C            [12] 2411 	mov	a,#(___str_16 >> 8)
      000878 C0 E0            [24] 2412 	push	acc
      00087A 74 80            [12] 2413 	mov	a,#0x80
      00087C C0 E0            [24] 2414 	push	acc
      00087E 12 10 42         [24] 2415 	lcall	_printf
      000881 15 81            [12] 2416 	dec	sp
      000883 15 81            [12] 2417 	dec	sp
      000885 15 81            [12] 2418 	dec	sp
                           00081A  2419 	C$main.c$403$1_0$125 ==.
                                   2420 ;	main.c:403: lcdputstr("LCD Clock");
      000887 90 1C 9D         [24] 2421 	mov	dptr,#___str_17
      00088A 75 F0 80         [24] 2422 	mov	b, #0x80
      00088D 12 05 E6         [24] 2423 	lcall	_lcdputstr
                           000823  2424 	C$main.c$404$1_0$125 ==.
                                   2425 ;	main.c:404: printf("Stuck 10");
      000890 74 A7            [12] 2426 	mov	a,#___str_18
      000892 C0 E0            [24] 2427 	push	acc
      000894 74 1C            [12] 2428 	mov	a,#(___str_18 >> 8)
      000896 C0 E0            [24] 2429 	push	acc
      000898 74 80            [12] 2430 	mov	a,#0x80
      00089A C0 E0            [24] 2431 	push	acc
      00089C 12 10 42         [24] 2432 	lcall	_printf
      00089F 15 81            [12] 2433 	dec	sp
      0008A1 15 81            [12] 2434 	dec	sp
      0008A3 15 81            [12] 2435 	dec	sp
                           000838  2436 	C$main.c$405$1_0$125 ==.
                                   2437 ;	main.c:405: timer0_initialization();
      0008A5 12 01 9A         [24] 2438 	lcall	_timer0_initialization
                           00083B  2439 	C$main.c$406$1_0$125 ==.
                                   2440 ;	main.c:406: EA = 0;
                                   2441 ;	assignBit
      0008A8 C2 AF            [12] 2442 	clr	_EA
                           00083D  2443 	C$main.c$407$1_0$125 ==.
                                   2444 ;	main.c:407: printf("Stuck 11");
      0008AA 74 B0            [12] 2445 	mov	a,#___str_19
      0008AC C0 E0            [24] 2446 	push	acc
      0008AE 74 1C            [12] 2447 	mov	a,#(___str_19 >> 8)
      0008B0 C0 E0            [24] 2448 	push	acc
      0008B2 74 80            [12] 2449 	mov	a,#0x80
      0008B4 C0 E0            [24] 2450 	push	acc
      0008B6 12 10 42         [24] 2451 	lcall	_printf
      0008B9 15 81            [12] 2452 	dec	sp
      0008BB 15 81            [12] 2453 	dec	sp
      0008BD 15 81            [12] 2454 	dec	sp
                           000852  2455 	C$main.c$408$1_0$125 ==.
                                   2456 ;	main.c:408: EA =1;
                                   2457 ;	assignBit
      0008BF D2 AF            [12] 2458 	setb	_EA
                           000854  2459 	C$main.c$409$1_0$125 ==.
                                   2460 ;	main.c:409: lcd_user_interface();
      0008C1 12 07 7F         [24] 2461 	lcall	_lcd_user_interface
                           000857  2462 	C$main.c$410$1_0$125 ==.
                                   2463 ;	main.c:410: lcdgotooxy(0,0);
      0008C4 90 00 39         [24] 2464 	mov	dptr,#_lcdgotooxy_PARM_2
      0008C7 E4               [12] 2465 	clr	a
      0008C8 F0               [24] 2466 	movx	@dptr,a
      0008C9 75 82 00         [24] 2467 	mov	dpl, #0x00
      0008CC 12 05 5A         [24] 2468 	lcall	_lcdgotooxy
                           000862  2469 	C$main.c$411$5_1$131 ==.
                                   2470 ;	main.c:411: while(1){
      0008CF                       2471 00147$:
                           000862  2472 	C$main.c$412$2_0$126 ==.
                                   2473 ;	main.c:412: if(lcd_update_flag) {
      0008CF 90 00 97         [24] 2474 	mov	dptr,#_lcd_update_flag
      0008D2 E0               [24] 2475 	movx	a,@dptr
      0008D3 FE               [12] 2476 	mov	r6,a
      0008D4 A3               [24] 2477 	inc	dptr
      0008D5 E0               [24] 2478 	movx	a,@dptr
      0008D6 4E               [12] 2479 	orl	a,r6
      0008D7 70 03            [24] 2480 	jnz	00253$
      0008D9 02 09 B2         [24] 2481 	ljmp	00102$
      0008DC                       2482 00253$:
                           00086F  2483 	C$main.c$413$4_0$127 ==.
                                   2484 ;	main.c:413: unsigned char saved_row = current_row;
      0008DC 90 00 89         [24] 2485 	mov	dptr,#_current_row
      0008DF E0               [24] 2486 	movx	a,@dptr
      0008E0 FE               [12] 2487 	mov	r6,a
      0008E1 A3               [24] 2488 	inc	dptr
      0008E2 E0               [24] 2489 	movx	a,@dptr
                           000876  2490 	C$main.c$414$4_0$127 ==.
                                   2491 ;	main.c:414: unsigned char saved_col = current_column;
      0008E3 90 00 8B         [24] 2492 	mov	dptr,#_current_column
      0008E6 E0               [24] 2493 	movx	a,@dptr
      0008E7 FD               [12] 2494 	mov	r5,a
      0008E8 A3               [24] 2495 	inc	dptr
      0008E9 E0               [24] 2496 	movx	a,@dptr
                           00087D  2497 	C$main.c$415$3_0$127 ==.
                                   2498 ;	main.c:415: lcdgotooxy(3,9);
      0008EA 90 00 39         [24] 2499 	mov	dptr,#_lcdgotooxy_PARM_2
      0008ED 74 09            [12] 2500 	mov	a,#0x09
      0008EF F0               [24] 2501 	movx	@dptr,a
      0008F0 75 82 03         [24] 2502 	mov	dpl, #0x03
      0008F3 C0 06            [24] 2503 	push	ar6
      0008F5 C0 05            [24] 2504 	push	ar5
      0008F7 12 05 5A         [24] 2505 	lcall	_lcdgotooxy
                           00088D  2506 	C$main.c$416$3_0$127 ==.
                                   2507 ;	main.c:416: lcdputch((min/10) + '0');
      0008FA 90 00 93         [24] 2508 	mov	dptr,#_min
      0008FD E0               [24] 2509 	movx	a,@dptr
      0008FE FC               [12] 2510 	mov	r4,a
      0008FF A3               [24] 2511 	inc	dptr
      000900 E0               [24] 2512 	movx	a,@dptr
      000901 FF               [12] 2513 	mov	r7,a
      000902 90 00 3F         [24] 2514 	mov	dptr,#__divuint_PARM_2
      000905 74 0A            [12] 2515 	mov	a,#0x0a
      000907 F0               [24] 2516 	movx	@dptr,a
      000908 E4               [12] 2517 	clr	a
      000909 A3               [24] 2518 	inc	dptr
      00090A F0               [24] 2519 	movx	@dptr,a
      00090B 8C 82            [24] 2520 	mov	dpl, r4
      00090D 8F 83            [24] 2521 	mov	dph, r7
      00090F 12 0D 7C         [24] 2522 	lcall	__divuint
      000912 AC 82            [24] 2523 	mov	r4, dpl
      000914 74 30            [12] 2524 	mov	a,#0x30
      000916 2C               [12] 2525 	add	a, r4
      000917 F5 82            [12] 2526 	mov	dpl,a
      000919 12 05 48         [24] 2527 	lcall	_lcdputch
                           0008AF  2528 	C$main.c$417$3_0$127 ==.
                                   2529 ;	main.c:417: lcdputch((min%10) + '0');
      00091C 90 00 93         [24] 2530 	mov	dptr,#_min
      00091F E0               [24] 2531 	movx	a,@dptr
      000920 FC               [12] 2532 	mov	r4,a
      000921 A3               [24] 2533 	inc	dptr
      000922 E0               [24] 2534 	movx	a,@dptr
      000923 FF               [12] 2535 	mov	r7,a
      000924 90 00 4D         [24] 2536 	mov	dptr,#__moduint_PARM_2
      000927 74 0A            [12] 2537 	mov	a,#0x0a
      000929 F0               [24] 2538 	movx	@dptr,a
      00092A E4               [12] 2539 	clr	a
      00092B A3               [24] 2540 	inc	dptr
      00092C F0               [24] 2541 	movx	@dptr,a
      00092D 8C 82            [24] 2542 	mov	dpl, r4
      00092F 8F 83            [24] 2543 	mov	dph, r7
      000931 12 0F 49         [24] 2544 	lcall	__moduint
      000934 AC 82            [24] 2545 	mov	r4, dpl
      000936 74 30            [12] 2546 	mov	a,#0x30
      000938 2C               [12] 2547 	add	a, r4
      000939 F5 82            [12] 2548 	mov	dpl,a
      00093B 12 05 48         [24] 2549 	lcall	_lcdputch
                           0008D1  2550 	C$main.c$418$3_0$127 ==.
                                   2551 ;	main.c:418: lcdputch(':');
      00093E 75 82 3A         [24] 2552 	mov	dpl, #0x3a
      000941 12 05 48         [24] 2553 	lcall	_lcdputch
                           0008D7  2554 	C$main.c$419$3_0$127 ==.
                                   2555 ;	main.c:419: lcdputch((sec/10) + '0');
      000944 90 00 91         [24] 2556 	mov	dptr,#_sec
      000947 E0               [24] 2557 	movx	a,@dptr
      000948 FC               [12] 2558 	mov	r4,a
      000949 A3               [24] 2559 	inc	dptr
      00094A E0               [24] 2560 	movx	a,@dptr
      00094B FF               [12] 2561 	mov	r7,a
      00094C 90 00 3F         [24] 2562 	mov	dptr,#__divuint_PARM_2
      00094F 74 0A            [12] 2563 	mov	a,#0x0a
      000951 F0               [24] 2564 	movx	@dptr,a
      000952 E4               [12] 2565 	clr	a
      000953 A3               [24] 2566 	inc	dptr
      000954 F0               [24] 2567 	movx	@dptr,a
      000955 8C 82            [24] 2568 	mov	dpl, r4
      000957 8F 83            [24] 2569 	mov	dph, r7
      000959 12 0D 7C         [24] 2570 	lcall	__divuint
      00095C AC 82            [24] 2571 	mov	r4, dpl
      00095E 74 30            [12] 2572 	mov	a,#0x30
      000960 2C               [12] 2573 	add	a, r4
      000961 F5 82            [12] 2574 	mov	dpl,a
      000963 12 05 48         [24] 2575 	lcall	_lcdputch
                           0008F9  2576 	C$main.c$420$3_0$127 ==.
                                   2577 ;	main.c:420: lcdputch((sec%10) + '0');
      000966 90 00 91         [24] 2578 	mov	dptr,#_sec
      000969 E0               [24] 2579 	movx	a,@dptr
      00096A FC               [12] 2580 	mov	r4,a
      00096B A3               [24] 2581 	inc	dptr
      00096C E0               [24] 2582 	movx	a,@dptr
      00096D FF               [12] 2583 	mov	r7,a
      00096E 90 00 4D         [24] 2584 	mov	dptr,#__moduint_PARM_2
      000971 74 0A            [12] 2585 	mov	a,#0x0a
      000973 F0               [24] 2586 	movx	@dptr,a
      000974 E4               [12] 2587 	clr	a
      000975 A3               [24] 2588 	inc	dptr
      000976 F0               [24] 2589 	movx	@dptr,a
      000977 8C 82            [24] 2590 	mov	dpl, r4
      000979 8F 83            [24] 2591 	mov	dph, r7
      00097B 12 0F 49         [24] 2592 	lcall	__moduint
      00097E AC 82            [24] 2593 	mov	r4, dpl
      000980 74 30            [12] 2594 	mov	a,#0x30
      000982 2C               [12] 2595 	add	a, r4
      000983 F5 82            [12] 2596 	mov	dpl,a
      000985 12 05 48         [24] 2597 	lcall	_lcdputch
                           00091B  2598 	C$main.c$421$3_0$127 ==.
                                   2599 ;	main.c:421: lcdputch('.');
      000988 75 82 2E         [24] 2600 	mov	dpl, #0x2e
      00098B 12 05 48         [24] 2601 	lcall	_lcdputch
                           000921  2602 	C$main.c$422$3_0$127 ==.
                                   2603 ;	main.c:422: lcdputch(one_tenth_sec + '0');
      00098E 90 00 8F         [24] 2604 	mov	dptr,#_one_tenth_sec
      000991 E0               [24] 2605 	movx	a,@dptr
      000992 FC               [12] 2606 	mov	r4,a
      000993 A3               [24] 2607 	inc	dptr
      000994 E0               [24] 2608 	movx	a,@dptr
      000995 74 30            [12] 2609 	mov	a,#0x30
      000997 2C               [12] 2610 	add	a, r4
      000998 F5 82            [12] 2611 	mov	dpl,a
      00099A 12 05 48         [24] 2612 	lcall	_lcdputch
      00099D D0 05            [24] 2613 	pop	ar5
      00099F D0 06            [24] 2614 	pop	ar6
                           000934  2615 	C$main.c$423$3_0$127 ==.
                                   2616 ;	main.c:423: lcdgotooxy(saved_row, saved_col);//Restore older cursor values
      0009A1 90 00 39         [24] 2617 	mov	dptr,#_lcdgotooxy_PARM_2
      0009A4 ED               [12] 2618 	mov	a,r5
      0009A5 F0               [24] 2619 	movx	@dptr,a
      0009A6 8E 82            [24] 2620 	mov	dpl, r6
      0009A8 12 05 5A         [24] 2621 	lcall	_lcdgotooxy
                           00093E  2622 	C$main.c$424$3_0$127 ==.
                                   2623 ;	main.c:424: lcd_update_flag = 0;
      0009AB 90 00 97         [24] 2624 	mov	dptr,#_lcd_update_flag
      0009AE E4               [12] 2625 	clr	a
      0009AF F0               [24] 2626 	movx	@dptr,a
      0009B0 A3               [24] 2627 	inc	dptr
      0009B1 F0               [24] 2628 	movx	@dptr,a
      0009B2                       2629 00102$:
                           000945  2630 	C$main.c$430$2_1$128 ==.
                                   2631 ;	main.c:430: int choice = custom_getchar();
      0009B2 12 00 6D         [24] 2632 	lcall	_custom_getchar
      0009B5 AE 82            [24] 2633 	mov	r6, dpl
      0009B7 AF 83            [24] 2634 	mov	r7, dph
                           00094C  2635 	C$main.c$431$2_1$128 ==.
                                   2636 ;	main.c:431: if(choice == -1)continue;
      0009B9 BE FF 06         [24] 2637 	cjne	r6,#0xff,00254$
      0009BC BF FF 03         [24] 2638 	cjne	r7,#0xff,00254$
      0009BF 02 08 CF         [24] 2639 	ljmp	00147$
      0009C2                       2640 00254$:
                           000955  2641 	C$main.c$433$2_1$128 ==.
                                   2642 ;	main.c:433: switch(sys_state)
      0009C2 90 00 99         [24] 2643 	mov	dptr,#_sys_state
      0009C5 E0               [24] 2644 	movx	a,@dptr
      0009C6 FD               [12] 2645 	mov  r5,a
      0009C7 24 FB            [12] 2646 	add	a,#0xff - 0x04
      0009C9 50 03            [24] 2647 	jnc	00255$
      0009CB 02 0D 73         [24] 2648 	ljmp	00144$
      0009CE                       2649 00255$:
      0009CE ED               [12] 2650 	mov	a,r5
      0009CF 2D               [12] 2651 	add	a,r5
      0009D0 2D               [12] 2652 	add	a,r5
      0009D1 90 09 D5         [24] 2653 	mov	dptr,#00256$
      0009D4 73               [24] 2654 	jmp	@a+dptr
      0009D5                       2655 00256$:
      0009D5 02 09 E4         [24] 2656 	ljmp	00105$
      0009D8 02 0B 36         [24] 2657 	ljmp	00116$
      0009DB 02 0B 98         [24] 2658 	ljmp	00117$
      0009DE 02 0B F3         [24] 2659 	ljmp	00124$
      0009E1 02 0C C1         [24] 2660 	ljmp	00135$
                           000977  2661 	C$main.c$435$3_1$129 ==.
                                   2662 ;	main.c:435: case STATE_MENU:
      0009E4                       2663 00105$:
                           000977  2664 	C$main.c$436$3_1$129 ==.
                                   2665 ;	main.c:436: switch(choice){
      0009E4 C3               [12] 2666 	clr	c
      0009E5 EE               [12] 2667 	mov	a,r6
      0009E6 94 31            [12] 2668 	subb	a,#0x31
      0009E8 EF               [12] 2669 	mov	a,r7
      0009E9 64 80            [12] 2670 	xrl	a,#0x80
      0009EB 94 80            [12] 2671 	subb	a,#0x80
      0009ED 50 03            [24] 2672 	jnc	00257$
      0009EF 02 0B 1E         [24] 2673 	ljmp	00114$
      0009F2                       2674 00257$:
      0009F2 C3               [12] 2675 	clr	c
      0009F3 74 38            [12] 2676 	mov	a,#0x38
      0009F5 9E               [12] 2677 	subb	a,r6
      0009F6 74 80            [12] 2678 	mov	a,#(0x00 ^ 0x80)
      0009F8 8F F0            [24] 2679 	mov	b,r7
      0009FA 63 F0 80         [24] 2680 	xrl	b,#0x80
      0009FD 95 F0            [12] 2681 	subb	a,b
      0009FF 50 03            [24] 2682 	jnc	00258$
      000A01 02 0B 1E         [24] 2683 	ljmp	00114$
      000A04                       2684 00258$:
      000A04 EE               [12] 2685 	mov	a,r6
      000A05 24 CF            [12] 2686 	add	a,#0xcf
      000A07 FD               [12] 2687 	mov	r5,a
      000A08 24 0A            [12] 2688 	add	a,#(00259$-3-.)
      000A0A 83               [24] 2689 	movc	a,@a+pc
      000A0B F5 82            [12] 2690 	mov	dpl,a
      000A0D ED               [12] 2691 	mov	a,r5
      000A0E 24 0C            [12] 2692 	add	a,#(00260$-3-.)
      000A10 83               [24] 2693 	movc	a,@a+pc
      000A11 F5 83            [12] 2694 	mov	dph,a
      000A13 E4               [12] 2695 	clr	a
      000A14 73               [24] 2696 	jmp	@a+dptr
      000A15                       2697 00259$:
      000A15 25                    2698 	.db	00106$
      000A16 43                    2699 	.db	00107$
      000A17 66                    2700 	.db	00108$
      000A18 72                    2701 	.db	00109$
      000A19 95                    2702 	.db	00110$
      000A1A B4                    2703 	.db	00111$
      000A1B D5                    2704 	.db	00112$
      000A1C 06                    2705 	.db	00113$
      000A1D                       2706 00260$:
      000A1D 0A                    2707 	.db	00106$>>8
      000A1E 0A                    2708 	.db	00107$>>8
      000A1F 0A                    2709 	.db	00108$>>8
      000A20 0A                    2710 	.db	00109$>>8
      000A21 0A                    2711 	.db	00110$>>8
      000A22 0A                    2712 	.db	00111$>>8
      000A23 0A                    2713 	.db	00112$>>8
      000A24 0B                    2714 	.db	00113$>>8
                           0009B8  2715 	C$main.c$437$4_1$130 ==.
                                   2716 ;	main.c:437: case '1':
      000A25                       2717 00106$:
                           0009B8  2718 	C$main.c$439$5_1$131 ==.
                                   2719 ;	main.c:439: printf("Enter a character to print:");
      000A25 74 B9            [12] 2720 	mov	a,#___str_20
      000A27 C0 E0            [24] 2721 	push	acc
      000A29 74 1C            [12] 2722 	mov	a,#(___str_20 >> 8)
      000A2B C0 E0            [24] 2723 	push	acc
      000A2D 74 80            [12] 2724 	mov	a,#0x80
      000A2F C0 E0            [24] 2725 	push	acc
      000A31 12 10 42         [24] 2726 	lcall	_printf
      000A34 15 81            [12] 2727 	dec	sp
      000A36 15 81            [12] 2728 	dec	sp
      000A38 15 81            [12] 2729 	dec	sp
                           0009CD  2730 	C$main.c$440$5_1$131 ==.
                                   2731 ;	main.c:440: sys_state = STATE_WAIT_CHAR;
      000A3A 90 00 99         [24] 2732 	mov	dptr,#_sys_state
      000A3D 74 01            [12] 2733 	mov	a,#0x01
      000A3F F0               [24] 2734 	movx	@dptr,a
                           0009D3  2735 	C$main.c$441$5_1$131 ==.
                                   2736 ;	main.c:441: break;
      000A40 02 08 CF         [24] 2737 	ljmp	00147$
                           0009D6  2738 	C$main.c$443$4_1$130 ==.
                                   2739 ;	main.c:443: case '2':
      000A43                       2740 00107$:
                           0009D6  2741 	C$main.c$445$5_1$132 ==.
                                   2742 ;	main.c:445: printf("Enter a string to print:");
      000A43 74 D5            [12] 2743 	mov	a,#___str_21
      000A45 C0 E0            [24] 2744 	push	acc
      000A47 74 1C            [12] 2745 	mov	a,#(___str_21 >> 8)
      000A49 C0 E0            [24] 2746 	push	acc
      000A4B 74 80            [12] 2747 	mov	a,#0x80
      000A4D C0 E0            [24] 2748 	push	acc
      000A4F 12 10 42         [24] 2749 	lcall	_printf
      000A52 15 81            [12] 2750 	dec	sp
      000A54 15 81            [12] 2751 	dec	sp
      000A56 15 81            [12] 2752 	dec	sp
                           0009EB  2753 	C$main.c$446$5_1$132 ==.
                                   2754 ;	main.c:446: input_index = 0;
      000A58 90 00 9A         [24] 2755 	mov	dptr,#_input_index
      000A5B E4               [12] 2756 	clr	a
      000A5C F0               [24] 2757 	movx	@dptr,a
                           0009F0  2758 	C$main.c$447$5_1$132 ==.
                                   2759 ;	main.c:447: sys_state = STATE_WAIT_STRING;
      000A5D 90 00 99         [24] 2760 	mov	dptr,#_sys_state
      000A60 74 02            [12] 2761 	mov	a,#0x02
      000A62 F0               [24] 2762 	movx	@dptr,a
                           0009F6  2763 	C$main.c$448$5_1$132 ==.
                                   2764 ;	main.c:448: break;
      000A63 02 08 CF         [24] 2765 	ljmp	00147$
                           0009F9  2766 	C$main.c$450$4_1$130 ==.
                                   2767 ;	main.c:450: case '3':
      000A66                       2768 00108$:
                           0009F9  2769 	C$main.c$452$5_1$133 ==.
                                   2770 ;	main.c:452: lcdclear();
      000A66 12 06 FB         [24] 2771 	lcall	_lcdclear
                           0009FC  2772 	C$main.c$453$5_1$133 ==.
                                   2773 ;	main.c:453: ET0 = 1;        // Enable Timer0 interrupt
                                   2774 ;	assignBit
      000A69 D2 A9            [12] 2775 	setb	_ET0
                           0009FE  2776 	C$main.c$454$5_1$133 ==.
                                   2777 ;	main.c:454: TR0 = 1;        // Start Timer0
                                   2778 ;	assignBit
      000A6B D2 8C            [12] 2779 	setb	_TR0
                           000A00  2780 	C$main.c$455$5_1$133 ==.
                                   2781 ;	main.c:455: EA = 1;
                                   2782 ;	assignBit
      000A6D D2 AF            [12] 2783 	setb	_EA
                           000A02  2784 	C$main.c$456$5_1$133 ==.
                                   2785 ;	main.c:456: break;
      000A6F 02 08 CF         [24] 2786 	ljmp	00147$
                           000A05  2787 	C$main.c$458$4_1$130 ==.
                                   2788 ;	main.c:458: case '4':
      000A72                       2789 00109$:
                           000A05  2790 	C$main.c$460$5_1$134 ==.
                                   2791 ;	main.c:460: printf("Enter a row (0-3) at which the cursor needs to be present\r\n");
      000A72 74 EE            [12] 2792 	mov	a,#___str_22
      000A74 C0 E0            [24] 2793 	push	acc
      000A76 74 1C            [12] 2794 	mov	a,#(___str_22 >> 8)
      000A78 C0 E0            [24] 2795 	push	acc
      000A7A 74 80            [12] 2796 	mov	a,#0x80
      000A7C C0 E0            [24] 2797 	push	acc
      000A7E 12 10 42         [24] 2798 	lcall	_printf
      000A81 15 81            [12] 2799 	dec	sp
      000A83 15 81            [12] 2800 	dec	sp
      000A85 15 81            [12] 2801 	dec	sp
                           000A1A  2802 	C$main.c$461$5_1$134 ==.
                                   2803 ;	main.c:461: input_index = 0;
      000A87 90 00 9A         [24] 2804 	mov	dptr,#_input_index
      000A8A E4               [12] 2805 	clr	a
      000A8B F0               [24] 2806 	movx	@dptr,a
                           000A1F  2807 	C$main.c$462$5_1$134 ==.
                                   2808 ;	main.c:462: sys_state = STATE_WAIT_ROW;
      000A8C 90 00 99         [24] 2809 	mov	dptr,#_sys_state
      000A8F 74 03            [12] 2810 	mov	a,#0x03
      000A91 F0               [24] 2811 	movx	@dptr,a
                           000A25  2812 	C$main.c$463$5_1$134 ==.
                                   2813 ;	main.c:463: break;
      000A92 02 08 CF         [24] 2814 	ljmp	00147$
                           000A28  2815 	C$main.c$466$4_1$130 ==.
                                   2816 ;	main.c:466: case '5':
      000A95                       2817 00110$:
                           000A28  2818 	C$main.c$468$5_1$135 ==.
                                   2819 ;	main.c:468: printf("Stop................\r\n");
      000A95 74 2A            [12] 2820 	mov	a,#___str_23
      000A97 C0 E0            [24] 2821 	push	acc
      000A99 74 1D            [12] 2822 	mov	a,#(___str_23 >> 8)
      000A9B C0 E0            [24] 2823 	push	acc
      000A9D 74 80            [12] 2824 	mov	a,#0x80
      000A9F C0 E0            [24] 2825 	push	acc
      000AA1 12 10 42         [24] 2826 	lcall	_printf
      000AA4 15 81            [12] 2827 	dec	sp
      000AA6 15 81            [12] 2828 	dec	sp
      000AA8 15 81            [12] 2829 	dec	sp
                           000A3D  2830 	C$main.c$469$5_1$135 ==.
                                   2831 ;	main.c:469: clock_running = 0;
      000AAA 90 00 95         [24] 2832 	mov	dptr,#_clock_running
      000AAD E4               [12] 2833 	clr	a
      000AAE F0               [24] 2834 	movx	@dptr,a
      000AAF A3               [24] 2835 	inc	dptr
      000AB0 F0               [24] 2836 	movx	@dptr,a
                           000A44  2837 	C$main.c$470$5_1$135 ==.
                                   2838 ;	main.c:470: break;
      000AB1 02 08 CF         [24] 2839 	ljmp	00147$
                           000A47  2840 	C$main.c$472$4_1$130 ==.
                                   2841 ;	main.c:472: case '6':
      000AB4                       2842 00111$:
                           000A47  2843 	C$main.c$474$5_1$136 ==.
                                   2844 ;	main.c:474: printf("Restart................\r\n");
      000AB4 74 41            [12] 2845 	mov	a,#___str_24
      000AB6 C0 E0            [24] 2846 	push	acc
      000AB8 74 1D            [12] 2847 	mov	a,#(___str_24 >> 8)
      000ABA C0 E0            [24] 2848 	push	acc
      000ABC 74 80            [12] 2849 	mov	a,#0x80
      000ABE C0 E0            [24] 2850 	push	acc
      000AC0 12 10 42         [24] 2851 	lcall	_printf
      000AC3 15 81            [12] 2852 	dec	sp
      000AC5 15 81            [12] 2853 	dec	sp
      000AC7 15 81            [12] 2854 	dec	sp
                           000A5C  2855 	C$main.c$475$5_1$136 ==.
                                   2856 ;	main.c:475: clock_running = 1;
      000AC9 90 00 95         [24] 2857 	mov	dptr,#_clock_running
      000ACC 74 01            [12] 2858 	mov	a,#0x01
      000ACE F0               [24] 2859 	movx	@dptr,a
      000ACF E4               [12] 2860 	clr	a
      000AD0 A3               [24] 2861 	inc	dptr
      000AD1 F0               [24] 2862 	movx	@dptr,a
                           000A65  2863 	C$main.c$476$5_1$136 ==.
                                   2864 ;	main.c:476: break;
      000AD2 02 08 CF         [24] 2865 	ljmp	00147$
                           000A68  2866 	C$main.c$478$4_1$130 ==.
                                   2867 ;	main.c:478: case '7':
      000AD5                       2868 00112$:
                           000A68  2869 	C$main.c$481$5_1$137 ==.
                                   2870 ;	main.c:481: printf("Reset................\r\n");
      000AD5 74 5B            [12] 2871 	mov	a,#___str_25
      000AD7 C0 E0            [24] 2872 	push	acc
      000AD9 74 1D            [12] 2873 	mov	a,#(___str_25 >> 8)
      000ADB C0 E0            [24] 2874 	push	acc
      000ADD 74 80            [12] 2875 	mov	a,#0x80
      000ADF C0 E0            [24] 2876 	push	acc
      000AE1 12 10 42         [24] 2877 	lcall	_printf
      000AE4 15 81            [12] 2878 	dec	sp
      000AE6 15 81            [12] 2879 	dec	sp
      000AE8 15 81            [12] 2880 	dec	sp
                           000A7D  2881 	C$main.c$482$5_1$137 ==.
                                   2882 ;	main.c:482: HUN_msec = 0;
      000AEA 90 00 8D         [24] 2883 	mov	dptr,#_HUN_msec
      000AED E4               [12] 2884 	clr	a
      000AEE F0               [24] 2885 	movx	@dptr,a
      000AEF A3               [24] 2886 	inc	dptr
      000AF0 F0               [24] 2887 	movx	@dptr,a
                           000A84  2888 	C$main.c$483$5_1$137 ==.
                                   2889 ;	main.c:483: one_tenth_sec = 0;
      000AF1 90 00 8F         [24] 2890 	mov	dptr,#_one_tenth_sec
      000AF4 F0               [24] 2891 	movx	@dptr,a
      000AF5 A3               [24] 2892 	inc	dptr
      000AF6 F0               [24] 2893 	movx	@dptr,a
                           000A8A  2894 	C$main.c$484$5_1$137 ==.
                                   2895 ;	main.c:484: sec = 0;
      000AF7 90 00 91         [24] 2896 	mov	dptr,#_sec
      000AFA F0               [24] 2897 	movx	@dptr,a
      000AFB A3               [24] 2898 	inc	dptr
      000AFC F0               [24] 2899 	movx	@dptr,a
                           000A90  2900 	C$main.c$485$5_1$137 ==.
                                   2901 ;	main.c:485: min = 0;
      000AFD 90 00 93         [24] 2902 	mov	dptr,#_min
      000B00 F0               [24] 2903 	movx	@dptr,a
      000B01 A3               [24] 2904 	inc	dptr
      000B02 F0               [24] 2905 	movx	@dptr,a
                           000A96  2906 	C$main.c$486$5_1$137 ==.
                                   2907 ;	main.c:486: break;
      000B03 02 08 CF         [24] 2908 	ljmp	00147$
                           000A99  2909 	C$main.c$488$4_1$130 ==.
                                   2910 ;	main.c:488: case '8':
      000B06                       2911 00113$:
                           000A99  2912 	C$main.c$491$5_1$138 ==.
                                   2913 ;	main.c:491: printf("Exiting................\r\n");
      000B06 74 73            [12] 2914 	mov	a,#___str_26
      000B08 C0 E0            [24] 2915 	push	acc
      000B0A 74 1D            [12] 2916 	mov	a,#(___str_26 >> 8)
      000B0C C0 E0            [24] 2917 	push	acc
      000B0E 74 80            [12] 2918 	mov	a,#0x80
      000B10 C0 E0            [24] 2919 	push	acc
      000B12 12 10 42         [24] 2920 	lcall	_printf
      000B15 15 81            [12] 2921 	dec	sp
      000B17 15 81            [12] 2922 	dec	sp
      000B19 15 81            [12] 2923 	dec	sp
                           000AAE  2924 	C$main.c$492$5_1$138 ==.
                                   2925 ;	main.c:492: return;
      000B1B 02 0D 7B         [24] 2926 	ljmp	00149$
                           000AB1  2927 	C$main.c$494$4_1$130 ==.
                                   2928 ;	main.c:494: default:
      000B1E                       2929 00114$:
                           000AB1  2930 	C$main.c$495$4_1$130 ==.
                                   2931 ;	main.c:495: printf("Invalid option, Retry \r\n");
      000B1E 74 8D            [12] 2932 	mov	a,#___str_27
      000B20 C0 E0            [24] 2933 	push	acc
      000B22 74 1D            [12] 2934 	mov	a,#(___str_27 >> 8)
      000B24 C0 E0            [24] 2935 	push	acc
      000B26 74 80            [12] 2936 	mov	a,#0x80
      000B28 C0 E0            [24] 2937 	push	acc
      000B2A 12 10 42         [24] 2938 	lcall	_printf
      000B2D 15 81            [12] 2939 	dec	sp
      000B2F 15 81            [12] 2940 	dec	sp
      000B31 15 81            [12] 2941 	dec	sp
                           000AC6  2942 	C$main.c$498$3_1$129 ==.
                                   2943 ;	main.c:498: break;
      000B33 02 08 CF         [24] 2944 	ljmp	00147$
                           000AC9  2945 	C$main.c$500$3_1$129 ==.
                                   2946 ;	main.c:500: case STATE_WAIT_CHAR:
      000B36                       2947 00116$:
                           000AC9  2948 	C$main.c$501$3_1$129 ==.
                                   2949 ;	main.c:501: lcdgotooxy(current_row, current_column);
      000B36 90 00 89         [24] 2950 	mov	dptr,#_current_row
      000B39 E0               [24] 2951 	movx	a,@dptr
      000B3A FC               [12] 2952 	mov	r4,a
      000B3B A3               [24] 2953 	inc	dptr
      000B3C E0               [24] 2954 	movx	a,@dptr
      000B3D 90 00 8B         [24] 2955 	mov	dptr,#_current_column
      000B40 E0               [24] 2956 	movx	a,@dptr
      000B41 FB               [12] 2957 	mov	r3,a
      000B42 A3               [24] 2958 	inc	dptr
      000B43 E0               [24] 2959 	movx	a,@dptr
      000B44 90 00 39         [24] 2960 	mov	dptr,#_lcdgotooxy_PARM_2
      000B47 EB               [12] 2961 	mov	a,r3
      000B48 F0               [24] 2962 	movx	@dptr,a
      000B49 8C 82            [24] 2963 	mov	dpl, r4
      000B4B C0 07            [24] 2964 	push	ar7
      000B4D C0 06            [24] 2965 	push	ar6
      000B4F 12 05 5A         [24] 2966 	lcall	_lcdgotooxy
      000B52 D0 06            [24] 2967 	pop	ar6
                           000AE7  2968 	C$main.c$502$3_1$129 ==.
                                   2969 ;	main.c:502: lcdputch(choice);
      000B54 8E 05            [24] 2970 	mov	ar5,r6
      000B56 8D 82            [24] 2971 	mov	dpl, r5
      000B58 C0 06            [24] 2972 	push	ar6
      000B5A 12 05 48         [24] 2973 	lcall	_lcdputch
      000B5D D0 06            [24] 2974 	pop	ar6
      000B5F D0 07            [24] 2975 	pop	ar7
                           000AF4  2976 	C$main.c$503$3_1$129 ==.
                                   2977 ;	main.c:503: current_column++;
      000B61 90 00 8B         [24] 2978 	mov	dptr,#_current_column
      000B64 E0               [24] 2979 	movx	a,@dptr
      000B65 FC               [12] 2980 	mov	r4,a
      000B66 A3               [24] 2981 	inc	dptr
      000B67 E0               [24] 2982 	movx	a,@dptr
      000B68 FD               [12] 2983 	mov	r5,a
      000B69 90 00 8B         [24] 2984 	mov	dptr,#_current_column
      000B6C 74 01            [12] 2985 	mov	a,#0x01
      000B6E 2C               [12] 2986 	add	a, r4
      000B6F F0               [24] 2987 	movx	@dptr,a
      000B70 E4               [12] 2988 	clr	a
      000B71 3D               [12] 2989 	addc	a, r5
      000B72 A3               [24] 2990 	inc	dptr
      000B73 F0               [24] 2991 	movx	@dptr,a
                           000B07  2992 	C$main.c$504$3_1$129 ==.
                                   2993 ;	main.c:504: printf("Character %c printed \r\n", choice);
      000B74 C0 06            [24] 2994 	push	ar6
      000B76 C0 07            [24] 2995 	push	ar7
      000B78 74 A6            [12] 2996 	mov	a,#___str_28
      000B7A C0 E0            [24] 2997 	push	acc
      000B7C 74 1D            [12] 2998 	mov	a,#(___str_28 >> 8)
      000B7E C0 E0            [24] 2999 	push	acc
      000B80 74 80            [12] 3000 	mov	a,#0x80
      000B82 C0 E0            [24] 3001 	push	acc
      000B84 12 10 42         [24] 3002 	lcall	_printf
      000B87 E5 81            [12] 3003 	mov	a,sp
      000B89 24 FB            [12] 3004 	add	a,#0xfb
      000B8B F5 81            [12] 3005 	mov	sp,a
                           000B20  3006 	C$main.c$505$3_1$129 ==.
                                   3007 ;	main.c:505: sys_state = STATE_MENU;
      000B8D 90 00 99         [24] 3008 	mov	dptr,#_sys_state
      000B90 E4               [12] 3009 	clr	a
      000B91 F0               [24] 3010 	movx	@dptr,a
                           000B25  3011 	C$main.c$506$3_1$129 ==.
                                   3012 ;	main.c:506: lcd_user_interface();
      000B92 12 07 7F         [24] 3013 	lcall	_lcd_user_interface
                           000B28  3014 	C$main.c$507$3_1$129 ==.
                                   3015 ;	main.c:507: break;
      000B95 02 08 CF         [24] 3016 	ljmp	00147$
                           000B2B  3017 	C$main.c$509$3_1$129 ==.
                                   3018 ;	main.c:509: case STATE_WAIT_STRING:
      000B98                       3019 00117$:
                           000B2B  3020 	C$main.c$510$3_1$129 ==.
                                   3021 ;	main.c:510: if(choice == '\r' || choice =='\n'){
      000B98 BE 0D 05         [24] 3022 	cjne	r6,#0x0d,00261$
      000B9B BF 00 02         [24] 3023 	cjne	r7,#0x00,00261$
      000B9E 80 06            [24] 3024 	sjmp	00120$
      000BA0                       3025 00261$:
      000BA0 BE 0A 25         [24] 3026 	cjne	r6,#0x0a,00121$
      000BA3 BF 00 22         [24] 3027 	cjne	r7,#0x00,00121$
      000BA6                       3028 00120$:
                           000B39  3029 	C$main.c$511$4_1$139 ==.
                                   3030 ;	main.c:511: input_buffer[input_index] = '\0';
      000BA6 90 00 9A         [24] 3031 	mov	dptr,#_input_index
      000BA9 E0               [24] 3032 	movx	a,@dptr
      000BAA 24 01            [12] 3033 	add	a, #_input_buffer
      000BAC F5 82            [12] 3034 	mov	dpl,a
      000BAE E4               [12] 3035 	clr	a
      000BAF 34 00            [12] 3036 	addc	a, #(_input_buffer >> 8)
      000BB1 F5 83            [12] 3037 	mov	dph,a
      000BB3 E4               [12] 3038 	clr	a
      000BB4 F0               [24] 3039 	movx	@dptr,a
                           000B48  3040 	C$main.c$512$4_1$139 ==.
                                   3041 ;	main.c:512: lcdputstr(input_buffer);
      000BB5 90 00 01         [24] 3042 	mov	dptr,#_input_buffer
      000BB8 F5 F0            [12] 3043 	mov	b,a
      000BBA 12 05 E6         [24] 3044 	lcall	_lcdputstr
                           000B50  3045 	C$main.c$513$4_1$139 ==.
                                   3046 ;	main.c:513: sys_state =STATE_MENU;
      000BBD 90 00 99         [24] 3047 	mov	dptr,#_sys_state
      000BC0 E4               [12] 3048 	clr	a
      000BC1 F0               [24] 3049 	movx	@dptr,a
                           000B55  3050 	C$main.c$514$4_1$139 ==.
                                   3051 ;	main.c:514: lcd_user_interface();
      000BC2 12 07 7F         [24] 3052 	lcall	_lcd_user_interface
      000BC5 02 08 CF         [24] 3053 	ljmp	00147$
      000BC8                       3054 00121$:
                           000B5B  3055 	C$main.c$516$4_1$140 ==.
                                   3056 ;	main.c:516: if(input_index < sizeof(input_buffer) - 1)
      000BC8 90 00 9A         [24] 3057 	mov	dptr,#_input_index
      000BCB E0               [24] 3058 	movx	a,@dptr
      000BCC FD               [12] 3059 	mov	r5,a
      000BCD BD 1F 00         [24] 3060 	cjne	r5,#0x1f,00264$
      000BD0                       3061 00264$:
      000BD0 40 03            [24] 3062 	jc	00265$
      000BD2 02 08 CF         [24] 3063 	ljmp	00147$
      000BD5                       3064 00265$:
                           000B68  3065 	C$main.c$518$5_1$141 ==.
                                   3066 ;	main.c:518: input_buffer[input_index++] =choice;
      000BD5 90 00 9A         [24] 3067 	mov	dptr,#_input_index
      000BD8 ED               [12] 3068 	mov	a,r5
      000BD9 04               [12] 3069 	inc	a
      000BDA F0               [24] 3070 	movx	@dptr,a
      000BDB ED               [12] 3071 	mov	a,r5
      000BDC 24 01            [12] 3072 	add	a, #_input_buffer
      000BDE F5 82            [12] 3073 	mov	dpl,a
      000BE0 E4               [12] 3074 	clr	a
      000BE1 34 00            [12] 3075 	addc	a, #(_input_buffer >> 8)
      000BE3 F5 83            [12] 3076 	mov	dph,a
      000BE5 8E 05            [24] 3077 	mov	ar5,r6
      000BE7 ED               [12] 3078 	mov	a,r5
      000BE8 F0               [24] 3079 	movx	@dptr,a
                           000B7C  3080 	C$main.c$519$5_1$141 ==.
                                   3081 ;	main.c:519: putchar(choice);
      000BE9 8E 82            [24] 3082 	mov	dpl, r6
      000BEB 8F 83            [24] 3083 	mov	dph, r7
      000BED 12 01 AF         [24] 3084 	lcall	_putchar
                           000B83  3085 	C$main.c$522$3_1$129 ==.
                                   3086 ;	main.c:522: break;
      000BF0 02 08 CF         [24] 3087 	ljmp	00147$
                           000B86  3088 	C$main.c$524$3_1$129 ==.
                                   3089 ;	main.c:524: case STATE_WAIT_ROW:
      000BF3                       3090 00124$:
                           000B86  3091 	C$main.c$525$3_1$129 ==.
                                   3092 ;	main.c:525: if(choice == '\r' || choice =='\n')
      000BF3 BE 0D 05         [24] 3093 	cjne	r6,#0x0d,00266$
      000BF6 BF 00 02         [24] 3094 	cjne	r7,#0x00,00266$
      000BF9 80 06            [24] 3095 	sjmp	00131$
      000BFB                       3096 00266$:
      000BFB BE 0A 78         [24] 3097 	cjne	r6,#0x0a,00132$
      000BFE BF 00 75         [24] 3098 	cjne	r7,#0x00,00132$
      000C01                       3099 00131$:
                           000B94  3100 	C$main.c$527$4_1$142 ==.
                                   3101 ;	main.c:527: input_buffer[input_index] = '\0';
      000C01 90 00 9A         [24] 3102 	mov	dptr,#_input_index
      000C04 E0               [24] 3103 	movx	a,@dptr
      000C05 24 01            [12] 3104 	add	a, #_input_buffer
      000C07 F5 82            [12] 3105 	mov	dpl,a
      000C09 E4               [12] 3106 	clr	a
      000C0A 34 00            [12] 3107 	addc	a, #(_input_buffer >> 8)
      000C0C F5 83            [12] 3108 	mov	dph,a
      000C0E E4               [12] 3109 	clr	a
      000C0F F0               [24] 3110 	movx	@dptr,a
                           000BA3  3111 	C$main.c$528$4_1$142 ==.
                                   3112 ;	main.c:528: user_row = atoi(input_buffer);
      000C10 90 00 01         [24] 3113 	mov	dptr,#_input_buffer
      000C13 F5 F0            [12] 3114 	mov	b,a
      000C15 12 0E 09         [24] 3115 	lcall	_atoi
      000C18 AC 82            [24] 3116 	mov	r4, dpl
      000C1A AD 83            [24] 3117 	mov	r5, dph
      000C1C 90 00 9B         [24] 3118 	mov	dptr,#_user_row
      000C1F EC               [12] 3119 	mov	a,r4
      000C20 F0               [24] 3120 	movx	@dptr,a
      000C21 ED               [12] 3121 	mov	a,r5
      000C22 A3               [24] 3122 	inc	dptr
      000C23 F0               [24] 3123 	movx	@dptr,a
                           000BB7  3124 	C$main.c$529$4_1$142 ==.
                                   3125 ;	main.c:529: if(user_row>2){
      000C24 C3               [12] 3126 	clr	c
      000C25 74 02            [12] 3127 	mov	a,#0x02
      000C27 9C               [12] 3128 	subb	a,r4
      000C28 74 80            [12] 3129 	mov	a,#(0x00 ^ 0x80)
      000C2A 8D F0            [24] 3130 	mov	b,r5
      000C2C 63 F0 80         [24] 3131 	xrl	b,#0x80
      000C2F 95 F0            [12] 3132 	subb	a,b
      000C31 50 20            [24] 3133 	jnc	00126$
                           000BC6  3134 	C$main.c$530$5_1$143 ==.
                                   3135 ;	main.c:530: printf("Row 3 Reserved for clock\r\n");
      000C33 74 BE            [12] 3136 	mov	a,#___str_29
      000C35 C0 E0            [24] 3137 	push	acc
      000C37 74 1D            [12] 3138 	mov	a,#(___str_29 >> 8)
      000C39 C0 E0            [24] 3139 	push	acc
      000C3B 74 80            [12] 3140 	mov	a,#0x80
      000C3D C0 E0            [24] 3141 	push	acc
      000C3F 12 10 42         [24] 3142 	lcall	_printf
      000C42 15 81            [12] 3143 	dec	sp
      000C44 15 81            [12] 3144 	dec	sp
      000C46 15 81            [12] 3145 	dec	sp
                           000BDB  3146 	C$main.c$531$5_1$143 ==.
                                   3147 ;	main.c:531: sys_state = STATE_MENU;
      000C48 90 00 99         [24] 3148 	mov	dptr,#_sys_state
      000C4B E4               [12] 3149 	clr	a
      000C4C F0               [24] 3150 	movx	@dptr,a
                           000BE0  3151 	C$main.c$532$5_1$143 ==.
                                   3152 ;	main.c:532: lcd_user_interface();
      000C4D 12 07 7F         [24] 3153 	lcall	_lcd_user_interface
                           000BE3  3154 	C$main.c$533$5_1$143 ==.
                                   3155 ;	main.c:533: break;
      000C50 02 08 CF         [24] 3156 	ljmp	00147$
      000C53                       3157 00126$:
                           000BE6  3158 	C$main.c$535$4_1$142 ==.
                                   3159 ;	main.c:535: printf("\r\nEnter Column (0-15)");
      000C53 74 D9            [12] 3160 	mov	a,#___str_30
      000C55 C0 E0            [24] 3161 	push	acc
      000C57 74 1D            [12] 3162 	mov	a,#(___str_30 >> 8)
      000C59 C0 E0            [24] 3163 	push	acc
      000C5B 74 80            [12] 3164 	mov	a,#0x80
      000C5D C0 E0            [24] 3165 	push	acc
      000C5F 12 10 42         [24] 3166 	lcall	_printf
      000C62 15 81            [12] 3167 	dec	sp
      000C64 15 81            [12] 3168 	dec	sp
      000C66 15 81            [12] 3169 	dec	sp
                           000BFB  3170 	C$main.c$536$4_1$142 ==.
                                   3171 ;	main.c:536: input_index = 0;
      000C68 90 00 9A         [24] 3172 	mov	dptr,#_input_index
      000C6B E4               [12] 3173 	clr	a
      000C6C F0               [24] 3174 	movx	@dptr,a
                           000C00  3175 	C$main.c$537$4_1$142 ==.
                                   3176 ;	main.c:537: sys_state =STATE_WAIT_COL;
      000C6D 90 00 99         [24] 3177 	mov	dptr,#_sys_state
      000C70 74 04            [12] 3178 	mov	a,#0x04
      000C72 F0               [24] 3179 	movx	@dptr,a
      000C73 02 08 CF         [24] 3180 	ljmp	00147$
      000C76                       3181 00132$:
                           000C09  3182 	C$main.c$539$3_1$129 ==.
                                   3183 ;	main.c:539: }else if(choice >= '0' && choice <='9' && input_index<sizeof(input_buffer)-1)
      000C76 C3               [12] 3184 	clr	c
      000C77 EE               [12] 3185 	mov	a,r6
      000C78 94 30            [12] 3186 	subb	a,#0x30
      000C7A EF               [12] 3187 	mov	a,r7
      000C7B 64 80            [12] 3188 	xrl	a,#0x80
      000C7D 94 80            [12] 3189 	subb	a,#0x80
      000C7F 50 03            [24] 3190 	jnc	00270$
      000C81 02 08 CF         [24] 3191 	ljmp	00147$
      000C84                       3192 00270$:
      000C84 C3               [12] 3193 	clr	c
      000C85 74 39            [12] 3194 	mov	a,#0x39
      000C87 9E               [12] 3195 	subb	a,r6
      000C88 74 80            [12] 3196 	mov	a,#(0x00 ^ 0x80)
      000C8A 8F F0            [24] 3197 	mov	b,r7
      000C8C 63 F0 80         [24] 3198 	xrl	b,#0x80
      000C8F 95 F0            [12] 3199 	subb	a,b
      000C91 50 03            [24] 3200 	jnc	00271$
      000C93 02 08 CF         [24] 3201 	ljmp	00147$
      000C96                       3202 00271$:
      000C96 90 00 9A         [24] 3203 	mov	dptr,#_input_index
      000C99 E0               [24] 3204 	movx	a,@dptr
      000C9A FD               [12] 3205 	mov	r5,a
      000C9B BD 1F 00         [24] 3206 	cjne	r5,#0x1f,00272$
      000C9E                       3207 00272$:
      000C9E 40 03            [24] 3208 	jc	00273$
      000CA0 02 08 CF         [24] 3209 	ljmp	00147$
      000CA3                       3210 00273$:
                           000C36  3211 	C$main.c$541$4_1$144 ==.
                                   3212 ;	main.c:541: input_buffer[input_index++] = choice;
      000CA3 90 00 9A         [24] 3213 	mov	dptr,#_input_index
      000CA6 ED               [12] 3214 	mov	a,r5
      000CA7 04               [12] 3215 	inc	a
      000CA8 F0               [24] 3216 	movx	@dptr,a
      000CA9 ED               [12] 3217 	mov	a,r5
      000CAA 24 01            [12] 3218 	add	a, #_input_buffer
      000CAC F5 82            [12] 3219 	mov	dpl,a
      000CAE E4               [12] 3220 	clr	a
      000CAF 34 00            [12] 3221 	addc	a, #(_input_buffer >> 8)
      000CB1 F5 83            [12] 3222 	mov	dph,a
      000CB3 8E 05            [24] 3223 	mov	ar5,r6
      000CB5 ED               [12] 3224 	mov	a,r5
      000CB6 F0               [24] 3225 	movx	@dptr,a
                           000C4A  3226 	C$main.c$542$4_1$144 ==.
                                   3227 ;	main.c:542: putchar(choice);
      000CB7 8E 82            [24] 3228 	mov	dpl, r6
      000CB9 8F 83            [24] 3229 	mov	dph, r7
      000CBB 12 01 AF         [24] 3230 	lcall	_putchar
                           000C51  3231 	C$main.c$544$3_1$129 ==.
                                   3232 ;	main.c:544: break;
      000CBE 02 08 CF         [24] 3233 	ljmp	00147$
                           000C54  3234 	C$main.c$546$3_1$129 ==.
                                   3235 ;	main.c:546: case STATE_WAIT_COL:
      000CC1                       3236 00135$:
                           000C54  3237 	C$main.c$547$3_1$129 ==.
                                   3238 ;	main.c:547: if(choice == '\r' || choice =='\n')
      000CC1 BE 0D 05         [24] 3239 	cjne	r6,#0x0d,00274$
      000CC4 BF 00 02         [24] 3240 	cjne	r7,#0x00,00274$
      000CC7 80 06            [24] 3241 	sjmp	00140$
      000CC9                       3242 00274$:
      000CC9 BE 0A 5C         [24] 3243 	cjne	r6,#0x0a,00141$
      000CCC BF 00 59         [24] 3244 	cjne	r7,#0x00,00141$
      000CCF                       3245 00140$:
                           000C62  3246 	C$main.c$549$4_1$145 ==.
                                   3247 ;	main.c:549: input_buffer[input_index] = '\0';
      000CCF 90 00 9A         [24] 3248 	mov	dptr,#_input_index
      000CD2 E0               [24] 3249 	movx	a,@dptr
      000CD3 24 01            [12] 3250 	add	a, #_input_buffer
      000CD5 F5 82            [12] 3251 	mov	dpl,a
      000CD7 E4               [12] 3252 	clr	a
      000CD8 34 00            [12] 3253 	addc	a, #(_input_buffer >> 8)
      000CDA F5 83            [12] 3254 	mov	dph,a
      000CDC E4               [12] 3255 	clr	a
      000CDD F0               [24] 3256 	movx	@dptr,a
                           000C71  3257 	C$main.c$550$4_1$145 ==.
                                   3258 ;	main.c:550: user_col = atoi(input_buffer);
      000CDE 90 00 01         [24] 3259 	mov	dptr,#_input_buffer
      000CE1 F5 F0            [12] 3260 	mov	b,a
      000CE3 12 0E 09         [24] 3261 	lcall	_atoi
      000CE6 AC 82            [24] 3262 	mov	r4, dpl
      000CE8 AD 83            [24] 3263 	mov	r5, dph
      000CEA 90 00 9D         [24] 3264 	mov	dptr,#_user_col
      000CED EC               [12] 3265 	mov	a,r4
      000CEE F0               [24] 3266 	movx	@dptr,a
      000CEF ED               [12] 3267 	mov	a,r5
      000CF0 A3               [24] 3268 	inc	dptr
      000CF1 F0               [24] 3269 	movx	@dptr,a
                           000C85  3270 	C$main.c$551$4_1$145 ==.
                                   3271 ;	main.c:551: lcdgotooxy(user_row, user_col);
      000CF2 90 00 9B         [24] 3272 	mov	dptr,#_user_row
      000CF5 E0               [24] 3273 	movx	a,@dptr
      000CF6 FA               [12] 3274 	mov	r2,a
      000CF7 A3               [24] 3275 	inc	dptr
      000CF8 E0               [24] 3276 	movx	a,@dptr
      000CF9 90 00 39         [24] 3277 	mov	dptr,#_lcdgotooxy_PARM_2
      000CFC EC               [12] 3278 	mov	a,r4
      000CFD F0               [24] 3279 	movx	@dptr,a
      000CFE 8A 82            [24] 3280 	mov	dpl, r2
      000D00 12 05 5A         [24] 3281 	lcall	_lcdgotooxy
                           000C96  3282 	C$main.c$552$4_1$145 ==.
                                   3283 ;	main.c:552: printf("\r\ncursor moved\r\n)");
      000D03 74 EF            [12] 3284 	mov	a,#___str_31
      000D05 C0 E0            [24] 3285 	push	acc
      000D07 74 1D            [12] 3286 	mov	a,#(___str_31 >> 8)
      000D09 C0 E0            [24] 3287 	push	acc
      000D0B 74 80            [12] 3288 	mov	a,#0x80
      000D0D C0 E0            [24] 3289 	push	acc
      000D0F 12 10 42         [24] 3290 	lcall	_printf
      000D12 15 81            [12] 3291 	dec	sp
      000D14 15 81            [12] 3292 	dec	sp
      000D16 15 81            [12] 3293 	dec	sp
                           000CAB  3294 	C$main.c$553$4_1$145 ==.
                                   3295 ;	main.c:553: sys_state = STATE_MENU;
      000D18 90 00 99         [24] 3296 	mov	dptr,#_sys_state
      000D1B E4               [12] 3297 	clr	a
      000D1C F0               [24] 3298 	movx	@dptr,a
                           000CB0  3299 	C$main.c$554$4_1$145 ==.
                                   3300 ;	main.c:554: lcd_user_interface();
      000D1D 12 07 7F         [24] 3301 	lcall	_lcd_user_interface
                           000CB3  3302 	C$main.c$555$4_1$145 ==.
                                   3303 ;	main.c:555: input_index = 0;
      000D20 90 00 9A         [24] 3304 	mov	dptr,#_input_index
      000D23 E4               [12] 3305 	clr	a
      000D24 F0               [24] 3306 	movx	@dptr,a
      000D25 02 08 CF         [24] 3307 	ljmp	00147$
      000D28                       3308 00141$:
                           000CBB  3309 	C$main.c$556$3_1$129 ==.
                                   3310 ;	main.c:556: }else if(choice >= '0' && choice <='9' && input_index<sizeof(input_buffer)-1)
      000D28 C3               [12] 3311 	clr	c
      000D29 EE               [12] 3312 	mov	a,r6
      000D2A 94 30            [12] 3313 	subb	a,#0x30
      000D2C EF               [12] 3314 	mov	a,r7
      000D2D 64 80            [12] 3315 	xrl	a,#0x80
      000D2F 94 80            [12] 3316 	subb	a,#0x80
      000D31 50 03            [24] 3317 	jnc	00277$
      000D33 02 08 CF         [24] 3318 	ljmp	00147$
      000D36                       3319 00277$:
      000D36 C3               [12] 3320 	clr	c
      000D37 74 39            [12] 3321 	mov	a,#0x39
      000D39 9E               [12] 3322 	subb	a,r6
      000D3A 74 80            [12] 3323 	mov	a,#(0x00 ^ 0x80)
      000D3C 8F F0            [24] 3324 	mov	b,r7
      000D3E 63 F0 80         [24] 3325 	xrl	b,#0x80
      000D41 95 F0            [12] 3326 	subb	a,b
      000D43 50 03            [24] 3327 	jnc	00278$
      000D45 02 08 CF         [24] 3328 	ljmp	00147$
      000D48                       3329 00278$:
      000D48 90 00 9A         [24] 3330 	mov	dptr,#_input_index
      000D4B E0               [24] 3331 	movx	a,@dptr
      000D4C FD               [12] 3332 	mov	r5,a
      000D4D BD 1F 00         [24] 3333 	cjne	r5,#0x1f,00279$
      000D50                       3334 00279$:
      000D50 40 03            [24] 3335 	jc	00280$
      000D52 02 08 CF         [24] 3336 	ljmp	00147$
      000D55                       3337 00280$:
                           000CE8  3338 	C$main.c$558$4_1$146 ==.
                                   3339 ;	main.c:558: input_buffer[input_index++] = choice;
      000D55 90 00 9A         [24] 3340 	mov	dptr,#_input_index
      000D58 ED               [12] 3341 	mov	a,r5
      000D59 04               [12] 3342 	inc	a
      000D5A F0               [24] 3343 	movx	@dptr,a
      000D5B ED               [12] 3344 	mov	a,r5
      000D5C 24 01            [12] 3345 	add	a, #_input_buffer
      000D5E F5 82            [12] 3346 	mov	dpl,a
      000D60 E4               [12] 3347 	clr	a
      000D61 34 00            [12] 3348 	addc	a, #(_input_buffer >> 8)
      000D63 F5 83            [12] 3349 	mov	dph,a
      000D65 8E 05            [24] 3350 	mov	ar5,r6
      000D67 ED               [12] 3351 	mov	a,r5
      000D68 F0               [24] 3352 	movx	@dptr,a
                           000CFC  3353 	C$main.c$559$4_1$146 ==.
                                   3354 ;	main.c:559: putchar(choice);
      000D69 8E 82            [24] 3355 	mov	dpl, r6
      000D6B 8F 83            [24] 3356 	mov	dph, r7
      000D6D 12 01 AF         [24] 3357 	lcall	_putchar
                           000D03  3358 	C$main.c$561$3_1$129 ==.
                                   3359 ;	main.c:561: break;
      000D70 02 08 CF         [24] 3360 	ljmp	00147$
                           000D06  3361 	C$main.c$562$3_1$129 ==.
                                   3362 ;	main.c:562: default:
      000D73                       3363 00144$:
                           000D06  3364 	C$main.c$563$3_1$129 ==.
                                   3365 ;	main.c:563: sys_state =STATE_MENU;
      000D73 90 00 99         [24] 3366 	mov	dptr,#_sys_state
      000D76 E4               [12] 3367 	clr	a
      000D77 F0               [24] 3368 	movx	@dptr,a
                           000D0B  3369 	C$main.c$565$1_0$125 ==.
                                   3370 ;	main.c:565: }
      000D78 02 08 CF         [24] 3371 	ljmp	00147$
      000D7B                       3372 00149$:
                           000D0E  3373 	C$main.c$569$1_0$125 ==.
                                   3374 ;	main.c:569: }
                           000D0E  3375 	C$main.c$569$1_0$125 ==.
                           000D0E  3376 	XG$main$0$0 ==.
      000D7B 22               [24] 3377 	ret
                                   3378 	.area CSEG    (CODE)
                                   3379 	.area CONST   (CODE)
                           000000  3380 Fmain$__str_0$0_0$0 == .
                                   3381 	.area CONST   (CODE)
      001A84                       3382 ___str_0:
      001A84 49                    3383 	.ascii "I"
      001A85 00                    3384 	.db 0x00
                                   3385 	.area CSEG    (CODE)
                           000D0F  3386 Fmain$__str_1$0_0$0 == .
                                   3387 	.area CONST   (CODE)
      001A86                       3388 ___str_1:
      001A86 50 6C 65 61 73 65 20  3389 	.ascii "Please enter a digit "
             65 6E 74 65 72 20 61
             20 64 69 67 69 74 20
      001A9B 0D                    3390 	.db 0x0d
      001A9C 20                    3391 	.ascii " "
      001A9D 0A                    3392 	.db 0x0a
      001A9E 00                    3393 	.db 0x00
                                   3394 	.area CSEG    (CODE)
                           000D0F  3395 Fmain$__str_2$0_0$0 == .
                                   3396 	.area CONST   (CODE)
      001A9F                       3397 ___str_2:
      001A9F 0D                    3398 	.db 0x0d
      001AA0 0A                    3399 	.db 0x0a
      001AA1 50 6C 65 61 73 65 20  3400 	.ascii "Please enter a valid Hex value"
             65 6E 74 65 72 20 61
             20 76 61 6C 69 64 20
             48 65 78 20 76 61 6C
             75 65
      001ABF 0D                    3401 	.db 0x0d
      001AC0 0A                    3402 	.db 0x0a
      001AC1 00                    3403 	.db 0x00
                                   3404 	.area CSEG    (CODE)
                           000D0F  3405 Fmain$__str_3$0_0$0 == .
                                   3406 	.area CONST   (CODE)
      001AC2                       3407 ___str_3:
      001AC2 49 6E 76 61 6C 69 64  3408 	.ascii "Invalid hexadecimal input."
             20 68 65 78 61 64 65
             63 69 6D 61 6C 20 69
             6E 70 75 74 2E
      001ADC 0D                    3409 	.db 0x0d
      001ADD 0A                    3410 	.db 0x0a
      001ADE 00                    3411 	.db 0x00
                                   3412 	.area CSEG    (CODE)
                           000D0F  3413 Fmain$__str_4$0_0$0 == .
                                   3414 	.area CONST   (CODE)
      001ADF                       3415 ___str_4:
      001ADF 45 6E 74 65 72 20 61  3416 	.ascii "Enter a reasonable coordinate by retrying only 0-2 allowed"
             20 72 65 61 73 6F 6E
             61 62 6C 65 20 63 6F
             6F 72 64 69 6E 61 74
             65 20 62 79 20 72 65
             74 72 79 69 6E 67 20
             6F 6E 6C 79 20 30 2D
             32 20 61 6C 6C 6F 77
             65 64
      001B19 0D                    3417 	.db 0x0d
      001B1A 0A                    3418 	.db 0x0a
      001B1B 00                    3419 	.db 0x00
                                   3420 	.area CSEG    (CODE)
                           000D0F  3421 Fmain$__str_5$0_0$0 == .
                                   3422 	.area CONST   (CODE)
      001B1C                       3423 ___str_5:
      001B1C 4C 43 44 20 49 6E 69  3424 	.ascii "LCD Initialization Completed"
             74 69 61 6C 69 7A 61
             74 69 6F 6E 20 43 6F
             6D 70 6C 65 74 65 64
      001B38 00                    3425 	.db 0x00
                                   3426 	.area CSEG    (CODE)
                           000D0F  3427 Fmain$__str_6$0_0$0 == .
                                   3428 	.area CONST   (CODE)
      001B39                       3429 ___str_6:
      001B39 0D                    3430 	.db 0x0d
      001B3A 0A                    3431 	.db 0x0a
      001B3B 20 4C 43 44 20 55 73  3432 	.ascii " LCD User Interface "
             65 72 20 49 6E 74 65
             72 66 61 63 65 20
      001B4F 0D                    3433 	.db 0x0d
      001B50 0A                    3434 	.db 0x0a
      001B51 00                    3435 	.db 0x00
                                   3436 	.area CSEG    (CODE)
                           000D0F  3437 Fmain$__str_7$0_0$0 == .
                                   3438 	.area CONST   (CODE)
      001B52                       3439 ___str_7:
      001B52 45 6E 74 65 72 20 31  3440 	.ascii "Enter 1 to print a character "
             20 74 6F 20 70 72 69
             6E 74 20 61 20 63 68
             61 72 61 63 74 65 72
             20
      001B6F 0D                    3441 	.db 0x0d
      001B70 0A                    3442 	.db 0x0a
      001B71 00                    3443 	.db 0x00
                                   3444 	.area CSEG    (CODE)
                           000D0F  3445 Fmain$__str_8$0_0$0 == .
                                   3446 	.area CONST   (CODE)
      001B72                       3447 ___str_8:
      001B72 45 6E 74 65 72 20 32  3448 	.ascii "Enter 2 to input a string to print "
             20 74 6F 20 69 6E 70
             75 74 20 61 20 73 74
             72 69 6E 67 20 74 6F
             20 70 72 69 6E 74 20
      001B95 0D                    3449 	.db 0x0d
      001B96 0A                    3450 	.db 0x0a
      001B97 00                    3451 	.db 0x00
                                   3452 	.area CSEG    (CODE)
                           000D0F  3453 Fmain$__str_9$0_0$0 == .
                                   3454 	.area CONST   (CODE)
      001B98                       3455 ___str_9:
      001B98 45 6E 74 65 72 20 33  3456 	.ascii "Enter 3 to Clear the LCD screen "
             20 74 6F 20 43 6C 65
             61 72 20 74 68 65 20
             4C 43 44 20 73 63 72
             65 65 6E 20
      001BB8 0D                    3457 	.db 0x0d
      001BB9 0A                    3458 	.db 0x0a
      001BBA 00                    3459 	.db 0x00
                                   3460 	.area CSEG    (CODE)
                           000D0F  3461 Fmain$__str_10$0_0$0 == .
                                   3462 	.area CONST   (CODE)
      001BBB                       3463 ___str_10:
      001BBB 45 6E 74 65 72 20 34  3464 	.ascii "Enter 4 to Move cursor to a specific row and column "
             20 74 6F 20 4D 6F 76
             65 20 63 75 72 73 6F
             72 20 74 6F 20 61 20
             73 70 65 63 69 66 69
             63 20 72 6F 77 20 61
             6E 64 20 63 6F 6C 75
             6D 6E 20
      001BEF 0D                    3465 	.db 0x0d
      001BF0 0A                    3466 	.db 0x0a
      001BF1 00                    3467 	.db 0x00
                                   3468 	.area CSEG    (CODE)
                           000D0F  3469 Fmain$__str_11$0_0$0 == .
                                   3470 	.area CONST   (CODE)
      001BF2                       3471 ___str_11:
      001BF2 45 6E 74 65 72 20 35  3472 	.ascii "Enter 5 Stop the Clock...... "
             20 53 74 6F 70 20 74
             68 65 20 43 6C 6F 63
             6B 2E 2E 2E 2E 2E 2E
             20
      001C0F 0D                    3473 	.db 0x0d
      001C10 0A                    3474 	.db 0x0a
      001C11 00                    3475 	.db 0x00
                                   3476 	.area CSEG    (CODE)
                           000D0F  3477 Fmain$__str_12$0_0$0 == .
                                   3478 	.area CONST   (CODE)
      001C12                       3479 ___str_12:
      001C12 45 6E 74 65 72 20 36  3480 	.ascii "Enter 6 Restart the clock from its current time...... "
             20 52 65 73 74 61 72
             74 20 74 68 65 20 63
             6C 6F 63 6B 20 66 72
             6F 6D 20 69 74 73 20
             63 75 72 72 65 6E 74
             20 74 69 6D 65 2E 2E
             2E 2E 2E 2E 20
      001C48 0D                    3481 	.db 0x0d
      001C49 0A                    3482 	.db 0x0a
      001C4A 00                    3483 	.db 0x00
                                   3484 	.area CSEG    (CODE)
                           000D0F  3485 Fmain$__str_13$0_0$0 == .
                                   3486 	.area CONST   (CODE)
      001C4B                       3487 ___str_13:
      001C4B 45 6E 74 65 72 20 37  3488 	.ascii "Enter 7 Reset the clock to 00.00.0...... "
             20 52 65 73 65 74 20
             74 68 65 20 63 6C 6F
             63 6B 20 74 6F 20 30
             30 2E 30 30 2E 30 2E
             2E 2E 2E 2E 2E 20
      001C74 0D                    3489 	.db 0x0d
      001C75 0A                    3490 	.db 0x0a
      001C76 00                    3491 	.db 0x00
                                   3492 	.area CSEG    (CODE)
                           000D0F  3493 Fmain$__str_14$0_0$0 == .
                                   3494 	.area CONST   (CODE)
      001C77                       3495 ___str_14:
      001C77 45 6E 74 65 72 20 38  3496 	.ascii "Enter 8 Exit...... "
             20 45 78 69 74 2E 2E
             2E 2E 2E 2E 20
      001C8A 0D                    3497 	.db 0x0d
      001C8B 0A                    3498 	.db 0x0a
      001C8C 00                    3499 	.db 0x00
                                   3500 	.area CSEG    (CODE)
                           000D0F  3501 Fmain$__str_15$0_0$0 == .
                                   3502 	.area CONST   (CODE)
      001C8D                       3503 ___str_15:
      001C8D 53 74 75 63 6B 20 38  3504 	.ascii "Stuck 8"
      001C94 00                    3505 	.db 0x00
                                   3506 	.area CSEG    (CODE)
                           000D0F  3507 Fmain$__str_16$0_0$0 == .
                                   3508 	.area CONST   (CODE)
      001C95                       3509 ___str_16:
      001C95 53 74 75 63 6B 20 39  3510 	.ascii "Stuck 9"
      001C9C 00                    3511 	.db 0x00
                                   3512 	.area CSEG    (CODE)
                           000D0F  3513 Fmain$__str_17$0_0$0 == .
                                   3514 	.area CONST   (CODE)
      001C9D                       3515 ___str_17:
      001C9D 4C 43 44 20 43 6C 6F  3516 	.ascii "LCD Clock"
             63 6B
      001CA6 00                    3517 	.db 0x00
                                   3518 	.area CSEG    (CODE)
                           000D0F  3519 Fmain$__str_18$0_0$0 == .
                                   3520 	.area CONST   (CODE)
      001CA7                       3521 ___str_18:
      001CA7 53 74 75 63 6B 20 31  3522 	.ascii "Stuck 10"
             30
      001CAF 00                    3523 	.db 0x00
                                   3524 	.area CSEG    (CODE)
                           000D0F  3525 Fmain$__str_19$0_0$0 == .
                                   3526 	.area CONST   (CODE)
      001CB0                       3527 ___str_19:
      001CB0 53 74 75 63 6B 20 31  3528 	.ascii "Stuck 11"
             31
      001CB8 00                    3529 	.db 0x00
                                   3530 	.area CSEG    (CODE)
                           000D0F  3531 Fmain$__str_20$0_0$0 == .
                                   3532 	.area CONST   (CODE)
      001CB9                       3533 ___str_20:
      001CB9 45 6E 74 65 72 20 61  3534 	.ascii "Enter a character to print:"
             20 63 68 61 72 61 63
             74 65 72 20 74 6F 20
             70 72 69 6E 74 3A
      001CD4 00                    3535 	.db 0x00
                                   3536 	.area CSEG    (CODE)
                           000D0F  3537 Fmain$__str_21$0_0$0 == .
                                   3538 	.area CONST   (CODE)
      001CD5                       3539 ___str_21:
      001CD5 45 6E 74 65 72 20 61  3540 	.ascii "Enter a string to print:"
             20 73 74 72 69 6E 67
             20 74 6F 20 70 72 69
             6E 74 3A
      001CED 00                    3541 	.db 0x00
                                   3542 	.area CSEG    (CODE)
                           000D0F  3543 Fmain$__str_22$0_0$0 == .
                                   3544 	.area CONST   (CODE)
      001CEE                       3545 ___str_22:
      001CEE 45 6E 74 65 72 20 61  3546 	.ascii "Enter a row (0-3) at which the cursor needs to be present"
             20 72 6F 77 20 28 30
             2D 33 29 20 61 74 20
             77 68 69 63 68 20 74
             68 65 20 63 75 72 73
             6F 72 20 6E 65 65 64
             73 20 74 6F 20 62 65
             20 70 72 65 73 65 6E
             74
      001D27 0D                    3547 	.db 0x0d
      001D28 0A                    3548 	.db 0x0a
      001D29 00                    3549 	.db 0x00
                                   3550 	.area CSEG    (CODE)
                           000D0F  3551 Fmain$__str_23$0_0$0 == .
                                   3552 	.area CONST   (CODE)
      001D2A                       3553 ___str_23:
      001D2A 53 74 6F 70 2E 2E 2E  3554 	.ascii "Stop................"
             2E 2E 2E 2E 2E 2E 2E
             2E 2E 2E 2E 2E 2E
      001D3E 0D                    3555 	.db 0x0d
      001D3F 0A                    3556 	.db 0x0a
      001D40 00                    3557 	.db 0x00
                                   3558 	.area CSEG    (CODE)
                           000D0F  3559 Fmain$__str_24$0_0$0 == .
                                   3560 	.area CONST   (CODE)
      001D41                       3561 ___str_24:
      001D41 52 65 73 74 61 72 74  3562 	.ascii "Restart................"
             2E 2E 2E 2E 2E 2E 2E
             2E 2E 2E 2E 2E 2E 2E
             2E 2E
      001D58 0D                    3563 	.db 0x0d
      001D59 0A                    3564 	.db 0x0a
      001D5A 00                    3565 	.db 0x00
                                   3566 	.area CSEG    (CODE)
                           000D0F  3567 Fmain$__str_25$0_0$0 == .
                                   3568 	.area CONST   (CODE)
      001D5B                       3569 ___str_25:
      001D5B 52 65 73 65 74 2E 2E  3570 	.ascii "Reset................"
             2E 2E 2E 2E 2E 2E 2E
             2E 2E 2E 2E 2E 2E 2E
      001D70 0D                    3571 	.db 0x0d
      001D71 0A                    3572 	.db 0x0a
      001D72 00                    3573 	.db 0x00
                                   3574 	.area CSEG    (CODE)
                           000D0F  3575 Fmain$__str_26$0_0$0 == .
                                   3576 	.area CONST   (CODE)
      001D73                       3577 ___str_26:
      001D73 45 78 69 74 69 6E 67  3578 	.ascii "Exiting................"
             2E 2E 2E 2E 2E 2E 2E
             2E 2E 2E 2E 2E 2E 2E
             2E 2E
      001D8A 0D                    3579 	.db 0x0d
      001D8B 0A                    3580 	.db 0x0a
      001D8C 00                    3581 	.db 0x00
                                   3582 	.area CSEG    (CODE)
                           000D0F  3583 Fmain$__str_27$0_0$0 == .
                                   3584 	.area CONST   (CODE)
      001D8D                       3585 ___str_27:
      001D8D 49 6E 76 61 6C 69 64  3586 	.ascii "Invalid option, Retry "
             20 6F 70 74 69 6F 6E
             2C 20 52 65 74 72 79
             20
      001DA3 0D                    3587 	.db 0x0d
      001DA4 0A                    3588 	.db 0x0a
      001DA5 00                    3589 	.db 0x00
                                   3590 	.area CSEG    (CODE)
                           000D0F  3591 Fmain$__str_28$0_0$0 == .
                                   3592 	.area CONST   (CODE)
      001DA6                       3593 ___str_28:
      001DA6 43 68 61 72 61 63 74  3594 	.ascii "Character %c printed "
             65 72 20 25 63 20 70
             72 69 6E 74 65 64 20
      001DBB 0D                    3595 	.db 0x0d
      001DBC 0A                    3596 	.db 0x0a
      001DBD 00                    3597 	.db 0x00
                                   3598 	.area CSEG    (CODE)
                           000D0F  3599 Fmain$__str_29$0_0$0 == .
                                   3600 	.area CONST   (CODE)
      001DBE                       3601 ___str_29:
      001DBE 52 6F 77 20 33 20 52  3602 	.ascii "Row 3 Reserved for clock"
             65 73 65 72 76 65 64
             20 66 6F 72 20 63 6C
             6F 63 6B
      001DD6 0D                    3603 	.db 0x0d
      001DD7 0A                    3604 	.db 0x0a
      001DD8 00                    3605 	.db 0x00
                                   3606 	.area CSEG    (CODE)
                           000D0F  3607 Fmain$__str_30$0_0$0 == .
                                   3608 	.area CONST   (CODE)
      001DD9                       3609 ___str_30:
      001DD9 0D                    3610 	.db 0x0d
      001DDA 0A                    3611 	.db 0x0a
      001DDB 45 6E 74 65 72 20 43  3612 	.ascii "Enter Column (0-15)"
             6F 6C 75 6D 6E 20 28
             30 2D 31 35 29
      001DEE 00                    3613 	.db 0x00
                                   3614 	.area CSEG    (CODE)
                           000D0F  3615 Fmain$__str_31$0_0$0 == .
                                   3616 	.area CONST   (CODE)
      001DEF                       3617 ___str_31:
      001DEF 0D                    3618 	.db 0x0d
      001DF0 0A                    3619 	.db 0x0a
      001DF1 63 75 72 73 6F 72 20  3620 	.ascii "cursor moved"
             6D 6F 76 65 64
      001DFD 0D                    3621 	.db 0x0d
      001DFE 0A                    3622 	.db 0x0a
      001DFF 29                    3623 	.ascii ")"
      001E00 00                    3624 	.db 0x00
                                   3625 	.area CSEG    (CODE)
                                   3626 	.area XINIT   (CODE)
                           000000  3627 Fmain$__xinit_current_row$0_0$0 == .
      001E0C                       3628 __xinit__current_row:
      001E0C 00 00                 3629 	.byte #0x00, #0x00	; 0
                           000002  3630 Fmain$__xinit_current_column$0_0$0 == .
      001E0E                       3631 __xinit__current_column:
      001E0E 00 00                 3632 	.byte #0x00, #0x00	; 0
                           000004  3633 Fmain$__xinit_HUN_msec$0_0$0 == .
      001E10                       3634 __xinit__HUN_msec:
      001E10 00 00                 3635 	.byte #0x00, #0x00	; 0
                           000006  3636 Fmain$__xinit_one_tenth_sec$0_0$0 == .
      001E12                       3637 __xinit__one_tenth_sec:
      001E12 00 00                 3638 	.byte #0x00, #0x00	; 0
                           000008  3639 Fmain$__xinit_sec$0_0$0 == .
      001E14                       3640 __xinit__sec:
      001E14 00 00                 3641 	.byte #0x00, #0x00	; 0
                           00000A  3642 Fmain$__xinit_min$0_0$0 == .
      001E16                       3643 __xinit__min:
      001E16 00 00                 3644 	.byte #0x00, #0x00	; 0
                           00000C  3645 Fmain$__xinit_clock_running$0_0$0 == .
      001E18                       3646 __xinit__clock_running:
      001E18 01 00                 3647 	.byte #0x01, #0x00	;  1
                           00000E  3648 Fmain$__xinit_lcd_update_flag$0_0$0 == .
      001E1A                       3649 __xinit__lcd_update_flag:
      001E1A 01 00                 3650 	.byte #0x01, #0x00	;  1
                           000010  3651 Fmain$__xinit_sys_state$0_0$0 == .
      001E1C                       3652 __xinit__sys_state:
      001E1C 00                    3653 	.db #0x00	; 0
                           000011  3654 Fmain$__xinit_input_index$0_0$0 == .
      001E1D                       3655 __xinit__input_index:
      001E1D 00                    3656 	.db #0x00	; 0
                           000012  3657 Fmain$__xinit_user_row$0_0$0 == .
      001E1E                       3658 __xinit__user_row:
      001E1E 00 00                 3659 	.byte #0x00, #0x00	;  0
                           000014  3660 Fmain$__xinit_user_col$0_0$0 == .
      001E20                       3661 __xinit__user_col:
      001E20 00 00                 3662 	.byte #0x00, #0x00	;  0
                                   3663 	.area CABS    (ABS,CODE)
