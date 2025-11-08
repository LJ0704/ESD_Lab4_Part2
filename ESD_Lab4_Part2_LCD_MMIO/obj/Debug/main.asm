;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler 
; Version 4.4.0 #14620 (MINGW64)
;--------------------------------------------------------
	.module main
	.optsdcc -mmcs51 --model-large
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _main
	.globl _lcd_user_interface
	.globl _lcdinit
	.globl _lcdclear
	.globl _lcdputstr
	.globl _lcdgotoaddr
	.globl _lcdcmd
	.globl _lcdbusywait
	.globl _delay_ms
	.globl _get_hex_int_value
	.globl _hex_to_int
	.globl _get_int
	.globl _uart_init
	.globl _timer0_initialization
	.globl _Timer0_ISR
	.globl _custom_getchar
	.globl _atoi
	.globl _printf
	.globl _CY
	.globl _AC
	.globl _F0
	.globl _RS1
	.globl _RS0
	.globl _OV
	.globl _F1
	.globl _P
	.globl _PS
	.globl _PT1
	.globl _PX1
	.globl _PT0
	.globl _PX0
	.globl _RD
	.globl _WR
	.globl _T1
	.globl _T0
	.globl _INT1
	.globl _INT0
	.globl _TXD
	.globl _RXD
	.globl _P3_7
	.globl _P3_6
	.globl _P3_5
	.globl _P3_4
	.globl _P3_3
	.globl _P3_2
	.globl _P3_1
	.globl _P3_0
	.globl _EA
	.globl _ES
	.globl _ET1
	.globl _EX1
	.globl _ET0
	.globl _EX0
	.globl _P2_7
	.globl _P2_6
	.globl _P2_5
	.globl _P2_4
	.globl _P2_3
	.globl _P2_2
	.globl _P2_1
	.globl _P2_0
	.globl _SM0
	.globl _SM1
	.globl _SM2
	.globl _REN
	.globl _TB8
	.globl _RB8
	.globl _TI
	.globl _RI
	.globl _P1_7
	.globl _P1_6
	.globl _P1_5
	.globl _P1_4
	.globl _P1_3
	.globl _P1_2
	.globl _P1_1
	.globl _P1_0
	.globl _TF1
	.globl _TR1
	.globl _TF0
	.globl _TR0
	.globl _IE1
	.globl _IT1
	.globl _IE0
	.globl _IT0
	.globl _P0_7
	.globl _P0_6
	.globl _P0_5
	.globl _P0_4
	.globl _P0_3
	.globl _P0_2
	.globl _P0_1
	.globl _P0_0
	.globl _B
	.globl _ACC
	.globl _PSW
	.globl _IP
	.globl _P3
	.globl _IE
	.globl _P2
	.globl _SBUF
	.globl _SCON
	.globl _P1
	.globl _TH1
	.globl _TH0
	.globl _TL1
	.globl _TL0
	.globl _TMOD
	.globl _TCON
	.globl _PCON
	.globl _DPH
	.globl _DPL
	.globl _SP
	.globl _P0
	.globl _user_col
	.globl _user_row
	.globl _input_index
	.globl _sys_state
	.globl _lcd_update_flag
	.globl _clock_running
	.globl _min
	.globl _sec
	.globl _one_tenth_sec
	.globl _HUN_msec
	.globl _current_column
	.globl _current_row
	.globl _lcdgotooxy_PARM_2
	.globl _input_buffer
	.globl _putchar
	.globl _getchar
	.globl _lcdputch
	.globl _lcdgotooxy
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
G$P0$0_0$0 == 0x0080
_P0	=	0x0080
G$SP$0_0$0 == 0x0081
_SP	=	0x0081
G$DPL$0_0$0 == 0x0082
_DPL	=	0x0082
G$DPH$0_0$0 == 0x0083
_DPH	=	0x0083
G$PCON$0_0$0 == 0x0087
_PCON	=	0x0087
G$TCON$0_0$0 == 0x0088
_TCON	=	0x0088
G$TMOD$0_0$0 == 0x0089
_TMOD	=	0x0089
G$TL0$0_0$0 == 0x008a
_TL0	=	0x008a
G$TL1$0_0$0 == 0x008b
_TL1	=	0x008b
G$TH0$0_0$0 == 0x008c
_TH0	=	0x008c
G$TH1$0_0$0 == 0x008d
_TH1	=	0x008d
G$P1$0_0$0 == 0x0090
_P1	=	0x0090
G$SCON$0_0$0 == 0x0098
_SCON	=	0x0098
G$SBUF$0_0$0 == 0x0099
_SBUF	=	0x0099
G$P2$0_0$0 == 0x00a0
_P2	=	0x00a0
G$IE$0_0$0 == 0x00a8
_IE	=	0x00a8
G$P3$0_0$0 == 0x00b0
_P3	=	0x00b0
G$IP$0_0$0 == 0x00b8
_IP	=	0x00b8
G$PSW$0_0$0 == 0x00d0
_PSW	=	0x00d0
G$ACC$0_0$0 == 0x00e0
_ACC	=	0x00e0
G$B$0_0$0 == 0x00f0
_B	=	0x00f0
;--------------------------------------------------------
; special function bits
;--------------------------------------------------------
	.area RSEG    (ABS,DATA)
	.org 0x0000
G$P0_0$0_0$0 == 0x0080
_P0_0	=	0x0080
G$P0_1$0_0$0 == 0x0081
_P0_1	=	0x0081
G$P0_2$0_0$0 == 0x0082
_P0_2	=	0x0082
G$P0_3$0_0$0 == 0x0083
_P0_3	=	0x0083
G$P0_4$0_0$0 == 0x0084
_P0_4	=	0x0084
G$P0_5$0_0$0 == 0x0085
_P0_5	=	0x0085
G$P0_6$0_0$0 == 0x0086
_P0_6	=	0x0086
G$P0_7$0_0$0 == 0x0087
_P0_7	=	0x0087
G$IT0$0_0$0 == 0x0088
_IT0	=	0x0088
G$IE0$0_0$0 == 0x0089
_IE0	=	0x0089
G$IT1$0_0$0 == 0x008a
_IT1	=	0x008a
G$IE1$0_0$0 == 0x008b
_IE1	=	0x008b
G$TR0$0_0$0 == 0x008c
_TR0	=	0x008c
G$TF0$0_0$0 == 0x008d
_TF0	=	0x008d
G$TR1$0_0$0 == 0x008e
_TR1	=	0x008e
G$TF1$0_0$0 == 0x008f
_TF1	=	0x008f
G$P1_0$0_0$0 == 0x0090
_P1_0	=	0x0090
G$P1_1$0_0$0 == 0x0091
_P1_1	=	0x0091
G$P1_2$0_0$0 == 0x0092
_P1_2	=	0x0092
G$P1_3$0_0$0 == 0x0093
_P1_3	=	0x0093
G$P1_4$0_0$0 == 0x0094
_P1_4	=	0x0094
G$P1_5$0_0$0 == 0x0095
_P1_5	=	0x0095
G$P1_6$0_0$0 == 0x0096
_P1_6	=	0x0096
G$P1_7$0_0$0 == 0x0097
_P1_7	=	0x0097
G$RI$0_0$0 == 0x0098
_RI	=	0x0098
G$TI$0_0$0 == 0x0099
_TI	=	0x0099
G$RB8$0_0$0 == 0x009a
_RB8	=	0x009a
G$TB8$0_0$0 == 0x009b
_TB8	=	0x009b
G$REN$0_0$0 == 0x009c
_REN	=	0x009c
G$SM2$0_0$0 == 0x009d
_SM2	=	0x009d
G$SM1$0_0$0 == 0x009e
_SM1	=	0x009e
G$SM0$0_0$0 == 0x009f
_SM0	=	0x009f
G$P2_0$0_0$0 == 0x00a0
_P2_0	=	0x00a0
G$P2_1$0_0$0 == 0x00a1
_P2_1	=	0x00a1
G$P2_2$0_0$0 == 0x00a2
_P2_2	=	0x00a2
G$P2_3$0_0$0 == 0x00a3
_P2_3	=	0x00a3
G$P2_4$0_0$0 == 0x00a4
_P2_4	=	0x00a4
G$P2_5$0_0$0 == 0x00a5
_P2_5	=	0x00a5
G$P2_6$0_0$0 == 0x00a6
_P2_6	=	0x00a6
G$P2_7$0_0$0 == 0x00a7
_P2_7	=	0x00a7
G$EX0$0_0$0 == 0x00a8
_EX0	=	0x00a8
G$ET0$0_0$0 == 0x00a9
_ET0	=	0x00a9
G$EX1$0_0$0 == 0x00aa
_EX1	=	0x00aa
G$ET1$0_0$0 == 0x00ab
_ET1	=	0x00ab
G$ES$0_0$0 == 0x00ac
_ES	=	0x00ac
G$EA$0_0$0 == 0x00af
_EA	=	0x00af
G$P3_0$0_0$0 == 0x00b0
_P3_0	=	0x00b0
G$P3_1$0_0$0 == 0x00b1
_P3_1	=	0x00b1
G$P3_2$0_0$0 == 0x00b2
_P3_2	=	0x00b2
G$P3_3$0_0$0 == 0x00b3
_P3_3	=	0x00b3
G$P3_4$0_0$0 == 0x00b4
_P3_4	=	0x00b4
G$P3_5$0_0$0 == 0x00b5
_P3_5	=	0x00b5
G$P3_6$0_0$0 == 0x00b6
_P3_6	=	0x00b6
G$P3_7$0_0$0 == 0x00b7
_P3_7	=	0x00b7
G$RXD$0_0$0 == 0x00b0
_RXD	=	0x00b0
G$TXD$0_0$0 == 0x00b1
_TXD	=	0x00b1
G$INT0$0_0$0 == 0x00b2
_INT0	=	0x00b2
G$INT1$0_0$0 == 0x00b3
_INT1	=	0x00b3
G$T0$0_0$0 == 0x00b4
_T0	=	0x00b4
G$T1$0_0$0 == 0x00b5
_T1	=	0x00b5
G$WR$0_0$0 == 0x00b6
_WR	=	0x00b6
G$RD$0_0$0 == 0x00b7
_RD	=	0x00b7
G$PX0$0_0$0 == 0x00b8
_PX0	=	0x00b8
G$PT0$0_0$0 == 0x00b9
_PT0	=	0x00b9
G$PX1$0_0$0 == 0x00ba
_PX1	=	0x00ba
G$PT1$0_0$0 == 0x00bb
_PT1	=	0x00bb
G$PS$0_0$0 == 0x00bc
_PS	=	0x00bc
G$P$0_0$0 == 0x00d0
_P	=	0x00d0
G$F1$0_0$0 == 0x00d1
_F1	=	0x00d1
G$OV$0_0$0 == 0x00d2
_OV	=	0x00d2
G$RS0$0_0$0 == 0x00d3
_RS0	=	0x00d3
G$RS1$0_0$0 == 0x00d4
_RS1	=	0x00d4
G$F0$0_0$0 == 0x00d5
_F0	=	0x00d5
G$AC$0_0$0 == 0x00d6
_AC	=	0x00d6
G$CY$0_0$0 == 0x00d7
_CY	=	0x00d7
;--------------------------------------------------------
; overlayable register banks
;--------------------------------------------------------
	.area REG_BANK_0	(REL,OVR,DATA)
	.ds 8
;--------------------------------------------------------
; overlayable bit register bank
;--------------------------------------------------------
	.area BIT_BANK	(REL,OVR,DATA)
bits:
	.ds 1
	b0 = bits[0]
	b1 = bits[1]
	b2 = bits[2]
	b3 = bits[3]
	b4 = bits[4]
	b5 = bits[5]
	b6 = bits[6]
	b7 = bits[7]
;--------------------------------------------------------
; internal ram data
;--------------------------------------------------------
	.area DSEG    (DATA)
;--------------------------------------------------------
; overlayable items in internal ram
;--------------------------------------------------------
	.area	OSEG    (OVR,DATA)
Lmain.hex_to_int$sloc0$0_1$0==.
_hex_to_int_sloc0_1_0:
	.ds 3
Lmain.hex_to_int$sloc1$0_1$0==.
_hex_to_int_sloc1_1_0:
	.ds 1
Lmain.hex_to_int$sloc2$0_1$0==.
_hex_to_int_sloc2_1_0:
	.ds 2
;--------------------------------------------------------
; Stack segment in internal ram
;--------------------------------------------------------
	.area SSEG
__start__stack:
	.ds	1

;--------------------------------------------------------
; indirectly addressable internal ram data
;--------------------------------------------------------
	.area ISEG    (DATA)
;--------------------------------------------------------
; absolute internal ram data
;--------------------------------------------------------
	.area IABS    (ABS,DATA)
	.area IABS    (ABS,DATA)
;--------------------------------------------------------
; bit data
;--------------------------------------------------------
	.area BSEG    (BIT)
;--------------------------------------------------------
; paged external ram data
;--------------------------------------------------------
	.area PSEG    (PAG,XDATA)
;--------------------------------------------------------
; uninitialized external ram data
;--------------------------------------------------------
	.area XSEG    (XDATA)
G$input_buffer$0_0$0==.
_input_buffer::
	.ds 32
Lmain.putchar$c$1_0$63==.
_putchar_c_10000_63:
	.ds 2
Lmain.get_int$input$1_0$70==.
_get_int_input_10000_70:
	.ds 6
Lmain.hex_to_int$hex_str$1_0$75==.
_hex_to_int_hex_str_10000_75:
	.ds 3
Lmain.hex_to_int$result$1_0$76==.
_hex_to_int_result_10000_76:
	.ds 2
Lmain.get_hex_int_value$input$1_0$83==.
_get_hex_int_value_input_10000_83:
	.ds 6
Lmain.delay_ms$ms$1_0$89==.
_delay_ms_ms_10000_89:
	.ds 2
Lmain.lcdcmd$cmd$1_0$96==.
_lcdcmd_cmd_10000_96:
	.ds 1
Lmain.lcdgotoaddr$addr$1_0$98==.
_lcdgotoaddr_addr_10000_98:
	.ds 1
Lmain.lcdputch$cc$1_0$100==.
_lcdputch_cc_10000_100:
	.ds 1
Lmain.lcdgotooxy$col$1_0$102==.
_lcdgotooxy_PARM_2:
	.ds 1
Lmain.lcdgotooxy$row$1_0$102==.
_lcdgotooxy_row_10000_102:
	.ds 1
Lmain.lcdgotooxy$address$1_0$103==.
_lcdgotooxy_address_10000_103:
	.ds 1
Lmain.lcdputstr$ss$1_0$110==.
_lcdputstr_ss_10000_110:
	.ds 3
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area XABS    (ABS,XDATA)
;--------------------------------------------------------
; initialized external ram data
;--------------------------------------------------------
	.area XISEG   (XDATA)
G$current_row$0_0$0==.
_current_row::
	.ds 2
G$current_column$0_0$0==.
_current_column::
	.ds 2
G$HUN_msec$0_0$0==.
_HUN_msec::
	.ds 2
G$one_tenth_sec$0_0$0==.
_one_tenth_sec::
	.ds 2
G$sec$0_0$0==.
_sec::
	.ds 2
G$min$0_0$0==.
_min::
	.ds 2
G$clock_running$0_0$0==.
_clock_running::
	.ds 2
G$lcd_update_flag$0_0$0==.
_lcd_update_flag::
	.ds 2
G$sys_state$0_0$0==.
_sys_state::
	.ds 1
G$input_index$0_0$0==.
_input_index::
	.ds 1
G$user_row$0_0$0==.
_user_row::
	.ds 2
G$user_col$0_0$0==.
_user_col::
	.ds 2
	.area HOME    (CODE)
	.area GSINIT0 (CODE)
	.area GSINIT1 (CODE)
	.area GSINIT2 (CODE)
	.area GSINIT3 (CODE)
	.area GSINIT4 (CODE)
	.area GSINIT5 (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area CSEG    (CODE)
;--------------------------------------------------------
; interrupt vector
;--------------------------------------------------------
	.area HOME    (CODE)
__interrupt_vect:
	ljmp	__sdcc_gsinit_startup
	reti
	.ds	7
	ljmp	_Timer0_ISR
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area HOME    (CODE)
	.area GSINIT  (CODE)
	.area GSFINAL (CODE)
	.area GSINIT  (CODE)
	.globl __sdcc_gsinit_startup
	.globl __sdcc_program_startup
	.globl __start__stack
	.globl __mcs51_genXINIT
	.globl __mcs51_genXRAMCLEAR
	.globl __mcs51_genRAMCLEAR
	.area GSFINAL (CODE)
	ljmp	__sdcc_program_startup
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area HOME    (CODE)
	.area HOME    (CODE)
__sdcc_program_startup:
	ljmp	_main
;	return from main will return to caller
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area CSEG    (CODE)
;------------------------------------------------------------
;Allocation info for local variables in function 'custom_getchar'
;------------------------------------------------------------
	G$custom_getchar$0$0 ==.
	C$main.c$42$0_0$52 ==.
;	main.c:42: int custom_getchar(void) {
;	-----------------------------------------
;	 function custom_getchar
;	-----------------------------------------
_custom_getchar:
	ar7 = 0x07
	ar6 = 0x06
	ar5 = 0x05
	ar4 = 0x04
	ar3 = 0x03
	ar2 = 0x02
	ar1 = 0x01
	ar0 = 0x00
	C$main.c$43$1_0$52 ==.
;	main.c:43: if(RI == 1){
	C$main.c$44$2_0$53 ==.
;	main.c:44: RI = 0;
;	assignBit
	jbc	_RI,00112$
	sjmp	00102$
00112$:
	C$main.c$45$2_0$53 ==.
;	main.c:45: return SBUF;
	mov	r6,_SBUF
	mov	r7,#0x00
	mov	dpl, r6
	mov	dph, r7
	sjmp	00104$
00102$:
	C$main.c$47$2_0$54 ==.
;	main.c:47: return -1;
	mov	dptr,#0xffff
00104$:
	C$main.c$49$1_0$52 ==.
;	main.c:49: }
	C$main.c$49$1_0$52 ==.
	XG$custom_getchar$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'Timer0_ISR'
;------------------------------------------------------------
	G$Timer0_ISR$0$0 ==.
	C$main.c$52$1_0$56 ==.
;	main.c:52: void Timer0_ISR(void) __interrupt(1)
;	-----------------------------------------
;	 function Timer0_ISR
;	-----------------------------------------
_Timer0_ISR:
	push	bits
	push	acc
	push	b
	push	dpl
	push	dph
	push	(0+7)
	push	(0+6)
	push	(0+5)
	push	(0+4)
	push	(0+3)
	push	(0+2)
	push	(0+1)
	push	(0+0)
	push	psw
	mov	psw,#0x00
	C$main.c$96$1_0$56 ==.
;	main.c:96: TH0 = 0x4C;
	mov	_TH0,#0x4c
	C$main.c$97$1_0$56 ==.
;	main.c:97: TL0 = 0x00;
	mov	_TL0,#0x00
	C$main.c$98$1_0$56 ==.
;	main.c:98: printf("I");
	mov	a,#___str_0
	push	acc
	mov	a,#(___str_0 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$99$1_0$56 ==.
;	main.c:99: if(clock_running) {
	mov	dptr,#_clock_running
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	orl	a,r6
	jnz	00143$
	ljmp	00110$
00143$:
	C$main.c$100$2_0$57 ==.
;	main.c:100: HUN_msec++;
	mov	dptr,#_HUN_msec
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#_HUN_msec
	mov	a,#0x01
	add	a, r6
	movx	@dptr,a
	clr	a
	addc	a, r7
	inc	dptr
	movx	@dptr,a
	C$main.c$101$2_0$57 ==.
;	main.c:101: if(HUN_msec == 2) {
	mov	dptr,#_HUN_msec
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	cjne	r6,#0x02,00144$
	cjne	r7,#0x00,00144$
	sjmp	00145$
00144$:
	ljmp	00110$
00145$:
	C$main.c$102$3_0$58 ==.
;	main.c:102: HUN_msec = 0;
	mov	dptr,#_HUN_msec
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$103$3_0$58 ==.
;	main.c:103: P1_3 = !P1_3;
	cpl	_P1_3
	C$main.c$104$3_0$58 ==.
;	main.c:104: one_tenth_sec++;
	mov	dptr,#_one_tenth_sec
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#_one_tenth_sec
	mov	a,#0x01
	add	a, r6
	movx	@dptr,a
	clr	a
	addc	a, r7
	inc	dptr
	movx	@dptr,a
	C$main.c$105$3_0$58 ==.
;	main.c:105: if(one_tenth_sec == 10) {
	mov	dptr,#_one_tenth_sec
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	cjne	r6,#0x0a,00110$
	cjne	r7,#0x00,00110$
	C$main.c$106$4_0$59 ==.
;	main.c:106: one_tenth_sec = 0;
	mov	dptr,#_one_tenth_sec
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$107$4_0$59 ==.
;	main.c:107: P1_6 = !P1_6;
	cpl	_P1_6
	C$main.c$108$4_0$59 ==.
;	main.c:108: sec++;
	mov	dptr,#_sec
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#_sec
	mov	a,#0x01
	add	a, r6
	movx	@dptr,a
	clr	a
	addc	a, r7
	inc	dptr
	movx	@dptr,a
	C$main.c$109$4_0$59 ==.
;	main.c:109: if(sec == 60) {
	mov	dptr,#_sec
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	cjne	r6,#0x3c,00110$
	cjne	r7,#0x00,00110$
	C$main.c$110$5_0$60 ==.
;	main.c:110: sec = 0;
	mov	dptr,#_sec
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$111$5_0$60 ==.
;	main.c:111: P1_7 = !P1_7;
	cpl	_P1_7
	C$main.c$112$5_0$60 ==.
;	main.c:112: min++;
	mov	dptr,#_min
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#_min
	mov	a,#0x01
	add	a, r6
	movx	@dptr,a
	clr	a
	addc	a, r7
	inc	dptr
	movx	@dptr,a
	C$main.c$113$5_0$60 ==.
;	main.c:113: if(min == 100) min = 0;
	mov	dptr,#_min
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	cjne	r6,#0x64,00110$
	cjne	r7,#0x00,00110$
	mov	dptr,#_min
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
00110$:
	C$main.c$120$1_0$56 ==.
;	main.c:120: lcd_update_flag = 1;
	mov	dptr,#_lcd_update_flag
	mov	a,#0x01
	movx	@dptr,a
	clr	a
	inc	dptr
	movx	@dptr,a
	C$main.c$122$1_0$56 ==.
;	main.c:122: TF0 = 0;
;	assignBit
	clr	_TF0
	C$main.c$124$1_0$56 ==.
;	main.c:124: }
	pop	psw
	pop	(0+0)
	pop	(0+1)
	pop	(0+2)
	pop	(0+3)
	pop	(0+4)
	pop	(0+5)
	pop	(0+6)
	pop	(0+7)
	pop	dph
	pop	dpl
	pop	b
	pop	acc
	pop	bits
	C$main.c$124$1_0$56 ==.
	XG$Timer0_ISR$0$0 ==.
	reti
;------------------------------------------------------------
;Allocation info for local variables in function 'timer0_initialization'
;------------------------------------------------------------
	G$timer0_initialization$0$0 ==.
	C$main.c$128$1_0$62 ==.
;	main.c:128: void timer0_initialization(void) {
;	-----------------------------------------
;	 function timer0_initialization
;	-----------------------------------------
_timer0_initialization:
	C$main.c$129$1_0$62 ==.
;	main.c:129: TMOD &= 0xF0;
	anl	_TMOD,#0xf0
	C$main.c$130$1_0$62 ==.
;	main.c:130: TMOD |= 0x01;   // Timer0 mode 1
	orl	_TMOD,#0x01
	C$main.c$132$1_0$62 ==.
;	main.c:132: TH0 = 0x4C;
	mov	_TH0,#0x4c
	C$main.c$133$1_0$62 ==.
;	main.c:133: TL0 = 0x00;
	mov	_TL0,#0x00
	C$main.c$134$1_0$62 ==.
;	main.c:134: TF0 = 0;
;	assignBit
	clr	_TF0
	C$main.c$135$1_0$62 ==.
;	main.c:135: ET0 = 1;        // Enable Timer0 interrupt
;	assignBit
	setb	_ET0
	C$main.c$136$1_0$62 ==.
;	main.c:136: TR0 = 1;        // Start Timer0
;	assignBit
	setb	_TR0
	C$main.c$137$1_0$62 ==.
;	main.c:137: EA = 1;         // Enable global interrupts
;	assignBit
	setb	_EA
	C$main.c$138$1_0$62 ==.
;	main.c:138: }
	C$main.c$138$1_0$62 ==.
	XG$timer0_initialization$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'putchar'
;------------------------------------------------------------
;c                         Allocated with name '_putchar_c_10000_63'
;------------------------------------------------------------
	G$putchar$0$0 ==.
	C$main.c$142$1_0$64 ==.
;	main.c:142: int putchar(int c) {
;	-----------------------------------------
;	 function putchar
;	-----------------------------------------
_putchar:
	mov	r7,dph
	mov	a,dpl
	mov	dptr,#_putchar_c_10000_63
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
	C$main.c$143$1_0$64 ==.
;	main.c:143: while (!TI);
00101$:
	C$main.c$144$1_0$64 ==.
;	main.c:144: TI = 0;
;	assignBit
	jbc	_TI,00118$
	sjmp	00101$
00118$:
	C$main.c$145$1_0$64 ==.
;	main.c:145: SBUF = c;
	mov	dptr,#_putchar_c_10000_63
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	_SBUF,r6
	C$main.c$146$1_0$64 ==.
;	main.c:146: return c;
	mov	dpl, r6
	mov	dph, r7
	C$main.c$147$1_0$64 ==.
;	main.c:147: }
	C$main.c$147$1_0$64 ==.
	XG$putchar$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'getchar'
;------------------------------------------------------------
	G$getchar$0$0 ==.
	C$main.c$151$1_0$66 ==.
;	main.c:151: int getchar(void) {
;	-----------------------------------------
;	 function getchar
;	-----------------------------------------
_getchar:
	C$main.c$152$1_0$66 ==.
;	main.c:152: while (!RI);
00101$:
	C$main.c$153$1_0$66 ==.
;	main.c:153: RI = 0;
;	assignBit
	jbc	_RI,00118$
	sjmp	00101$
00118$:
	C$main.c$154$1_0$66 ==.
;	main.c:154: return SBUF;
	mov	r6,_SBUF
	mov	r7,#0x00
	mov	dpl, r6
	mov	dph, r7
	C$main.c$155$1_0$66 ==.
;	main.c:155: }
	C$main.c$155$1_0$66 ==.
	XG$getchar$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'uart_init'
;------------------------------------------------------------
	G$uart_init$0$0 ==.
	C$main.c$157$1_0$68 ==.
;	main.c:157: void uart_init(void)
;	-----------------------------------------
;	 function uart_init
;	-----------------------------------------
_uart_init:
	C$main.c$159$1_0$68 ==.
;	main.c:159: TR1 = 0;          // Stop Timer 1
;	assignBit
	clr	_TR1
	C$main.c$160$1_0$68 ==.
;	main.c:160: SCON = 0x50;      // UART mode 1 (8-bit), enable reception
	mov	_SCON,#0x50
	C$main.c$161$1_0$68 ==.
;	main.c:161: TMOD &= 0x0F;     // Clear Timer1 control bits
	anl	_TMOD,#0x0f
	C$main.c$162$1_0$68 ==.
;	main.c:162: TMOD |= 0x20;     // Timer1 in mode 2 (8-bit auto-reload)
	orl	_TMOD,#0x20
	C$main.c$163$1_0$68 ==.
;	main.c:163: TH1 = 0xFD;
	mov	_TH1,#0xfd
	C$main.c$164$1_0$68 ==.
;	main.c:164: TL1 = 0xFD;
	mov	_TL1,#0xfd
	C$main.c$166$1_0$68 ==.
;	main.c:166: TR1 = 1;          // Start Timer 1
;	assignBit
	setb	_TR1
	C$main.c$167$1_0$68 ==.
;	main.c:167: TI = 1;           // Set transmit flag (ready to send)
;	assignBit
	setb	_TI
	C$main.c$168$1_0$68 ==.
;	main.c:168: }
	C$main.c$168$1_0$68 ==.
	XG$uart_init$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'get_int'
;------------------------------------------------------------
;input                     Allocated with name '_get_int_input_10000_70'
;i                         Allocated with name '_get_int_i_10000_70'
;ch                        Allocated with name '_get_int_ch_10000_70'
;------------------------------------------------------------
	G$get_int$0$0 ==.
	C$main.c$171$1_0$70 ==.
;	main.c:171: int get_int(void) {
;	-----------------------------------------
;	 function get_int
;	-----------------------------------------
_get_int:
	C$main.c$176$3_0$73 ==.
;	main.c:176: while (1) {
	mov	r6,#0x00
	mov	r7,#0x00
00111$:
	C$main.c$177$2_0$71 ==.
;	main.c:177: ch = getchar();
	push	ar7
	push	ar6
	lcall	_getchar
	mov	r4, dpl
	pop	ar6
	pop	ar7
	C$main.c$178$2_0$71 ==.
;	main.c:178: if (ch == '\r' || ch == '\n') { //if newline or carriage return received then break
	cjne	r4,#0x0d,00146$
	sjmp	00106$
00146$:
	cjne	r4,#0x0a,00107$
00106$:
	C$main.c$179$3_0$72 ==.
;	main.c:179: putchar('\n');
	mov	dptr,#0x000a
	push	ar7
	push	ar6
	lcall	_putchar
	pop	ar6
	pop	ar7
	C$main.c$180$3_0$72 ==.
;	main.c:180: input[i] = '\0';
	mov	a,r6
	add	a, #_get_int_input_10000_70
	mov	dpl,a
	mov	a,r7
	addc	a, #(_get_int_input_10000_70 >> 8)
	mov	dph,a
	clr	a
	movx	@dptr,a
	C$main.c$181$3_0$72 ==.
;	main.c:181: break;
	sjmp	00112$
00107$:
	C$main.c$182$2_0$71 ==.
;	main.c:182: } else if (ch >= '0' && ch <= '9' && i < 5) {
	cjne	r4,#0x30,00149$
00149$:
	jc	00102$
	mov	a,r4
	add	a,#0xff - 0x39
	jc	00102$
	mov	a,r6
	subb	a,#0x05
	mov	a,r7
	xrl	a,#0x80
	subb	a,#0x80
	jnc	00102$
	C$main.c$183$3_0$73 ==.
;	main.c:183: input[i++] = ch;
	mov	a,r6
	add	a, #_get_int_input_10000_70
	mov	dpl,a
	mov	a,r7
	addc	a, #(_get_int_input_10000_70 >> 8)
	mov	dph,a
	inc	r6
	cjne	r6,#0x00,00153$
	inc	r7
00153$:
	mov	a,r4
	movx	@dptr,a
	C$main.c$184$3_0$73 ==.
;	main.c:184: putchar(ch);
	mov	r5,#0x00
	mov	dpl, r4
	mov	dph, r5
	push	ar7
	push	ar6
	lcall	_putchar
	pop	ar6
	pop	ar7
	sjmp	00111$
00102$:
	C$main.c$186$3_0$74 ==.
;	main.c:186: printf("Please enter a digit \r \n");
	push	ar7
	push	ar6
	mov	a,#___str_1
	push	acc
	mov	a,#(___str_1 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	pop	ar6
	pop	ar7
	ljmp	00111$
00112$:
	C$main.c$189$1_0$70 ==.
;	main.c:189: return atoi(input); //converts string to integer
	mov	dptr,#_get_int_input_10000_70
	mov	b, #0x00
	lcall	_atoi
	C$main.c$190$1_0$70 ==.
;	main.c:190: }
	C$main.c$190$1_0$70 ==.
	XG$get_int$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'hex_to_int'
;------------------------------------------------------------
;hex_str                   Allocated with name '_hex_to_int_hex_str_10000_75'
;result                    Allocated with name '_hex_to_int_result_10000_76'
;i                         Allocated with name '_hex_to_int_i_10000_76'
;sloc0                     Allocated with name '_hex_to_int_sloc0_1_0'
;sloc1                     Allocated with name '_hex_to_int_sloc1_1_0'
;sloc2                     Allocated with name '_hex_to_int_sloc2_1_0'
;------------------------------------------------------------
	G$hex_to_int$0$0 ==.
	C$main.c$191$1_0$76 ==.
;	main.c:191: int hex_to_int(char *hex_str) {
;	-----------------------------------------
;	 function hex_to_int
;	-----------------------------------------
_hex_to_int:
	mov	r7,b
	mov	r6,dph
	mov	a,dpl
	mov	dptr,#_hex_to_int_hex_str_10000_75
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
	C$main.c$192$2_0$76 ==.
;	main.c:192: int result = 0;
	mov	dptr,#_hex_to_int_result_10000_76
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$196$2_0$77 ==.
;	main.c:196: while (hex_str[i] != '\0') {
	mov	dptr,#_hex_to_int_hex_str_10000_75
	movx	a,@dptr
	mov	r5,a
	inc	dptr
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	ar2,r5
	mov	ar3,r6
	mov	ar4,r7
	mov	_hex_to_int_sloc0_1_0,r5
	mov	(_hex_to_int_sloc0_1_0 + 1),r6
	mov	(_hex_to_int_sloc0_1_0 + 2),r7
	mov	r0,#0x00
	mov	r1,#0x00
00113$:
	push	ar2
	push	ar3
	push	ar4
	mov	a,r0
	add	a, _hex_to_int_sloc0_1_0
	mov	r2,a
	mov	a,r1
	addc	a, (_hex_to_int_sloc0_1_0 + 1)
	mov	r3,a
	mov	r4,(_hex_to_int_sloc0_1_0 + 2)
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	lcall	__gptrget
	mov	_hex_to_int_sloc1_1_0,a
	pop	ar4
	pop	ar3
	pop	ar2
	mov	a,_hex_to_int_sloc1_1_0
	jnz	00166$
	ljmp	00115$
00166$:
	C$main.c$197$1_0$76 ==.
;	main.c:197: result = result << 4;  // Shift left by 4 bits
	push	ar2
	push	ar3
	push	ar4
	mov	dptr,#_hex_to_int_result_10000_76
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	swap	a
	anl	a,#0xf0
	xch	a,r3
	swap	a
	xch	a,r3
	xrl	a,r3
	xch	a,r3
	anl	a,#0xf0
	xch	a,r3
	xrl	a,r3
	mov	r4,a
	mov	dptr,#_hex_to_int_result_10000_76
	mov	a,r3
	movx	@dptr,a
	mov	a,r4
	inc	dptr
	movx	@dptr,a
	C$main.c$200$2_0$77 ==.
;	main.c:200: if (hex_str[i] >= '0' && hex_str[i] <= '9') {
	clr	c
	mov	a,_hex_to_int_sloc1_1_0
	subb	a,#0x30
	pop	ar4
	pop	ar3
	pop	ar2
	jc	00110$
	mov	a,_hex_to_int_sloc1_1_0
	add	a,#0xff - 0x39
	jc	00110$
	C$main.c$201$1_0$76 ==.
;	main.c:201: result = result + hex_str[i] - '0';
	push	ar2
	push	ar3
	push	ar4
	mov	_hex_to_int_sloc2_1_0,_hex_to_int_sloc1_1_0
	mov	(_hex_to_int_sloc2_1_0 + 1),#0x00
	mov	dptr,#_hex_to_int_result_10000_76
	movx	a,@dptr
	mov	r2,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	mov	a,_hex_to_int_sloc2_1_0
	add	a, r2
	mov	r2,a
	mov	a,(_hex_to_int_sloc2_1_0 + 1)
	addc	a, r4
	mov	r4,a
	mov	a,r2
	add	a,#0xd0
	mov	r2,a
	mov	a,r4
	addc	a,#0xff
	mov	r4,a
	mov	dptr,#_hex_to_int_result_10000_76
	mov	a,r2
	movx	@dptr,a
	mov	a,r4
	inc	dptr
	movx	@dptr,a
	pop	ar4
	pop	ar3
	pop	ar2
	ljmp	00111$
00110$:
	C$main.c$202$1_0$76 ==.
;	main.c:202: } else if (hex_str[i] >= 'A' && hex_str[i] <= 'F') {
	push	ar2
	push	ar3
	push	ar4
	mov	a,r0
	add	a, r5
	mov	r2,a
	mov	a,r1
	addc	a, r6
	mov	r3,a
	mov	ar4,r7
	mov	dpl,r2
	mov	dph,r3
	mov	b,r4
	lcall	__gptrget
	mov	_hex_to_int_sloc2_1_0,a
	clr	c
	subb	a,#0x41
	pop	ar4
	pop	ar3
	pop	ar2
	jc	00106$
	mov	a,_hex_to_int_sloc2_1_0
	add	a,#0xff - 0x46
	jc	00106$
	C$main.c$203$1_0$76 ==.
;	main.c:203: result = result + hex_str[i] - 'A' + 10;
	push	ar2
	push	ar3
	push	ar4
	mov	(_hex_to_int_sloc2_1_0 + 1),#0x00
	mov	dptr,#_hex_to_int_result_10000_76
	movx	a,@dptr
	mov	r2,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	mov	a,_hex_to_int_sloc2_1_0
	add	a, r2
	mov	r2,a
	mov	a,(_hex_to_int_sloc2_1_0 + 1)
	addc	a, r4
	mov	r4,a
	mov	dptr,#_hex_to_int_result_10000_76
	mov	a,#0xc9
	add	a, r2
	movx	@dptr,a
	mov	a,#0xff
	addc	a, r4
	inc	dptr
	movx	@dptr,a
	pop	ar4
	pop	ar3
	pop	ar2
	sjmp	00111$
00106$:
	C$main.c$204$1_0$76 ==.
;	main.c:204: } else if (hex_str[i] >= 'a' && hex_str[i] <= 'f') {
	push	ar5
	push	ar6
	push	ar7
	mov	a,r0
	add	a, r2
	mov	r5,a
	mov	a,r1
	addc	a, r3
	mov	r6,a
	mov	ar7,r4
	mov	dpl,r5
	mov	dph,r6
	mov	b,r7
	lcall	__gptrget
	mov	_hex_to_int_sloc2_1_0,a
	clr	c
	subb	a,#0x61
	pop	ar7
	pop	ar6
	pop	ar5
	jc	00102$
	mov	a,_hex_to_int_sloc2_1_0
	add	a,#0xff - 0x66
	jc	00102$
	C$main.c$205$1_0$76 ==.
;	main.c:205: result = result + hex_str[i] - 'a' + 10;
	push	ar2
	push	ar3
	push	ar4
	mov	(_hex_to_int_sloc2_1_0 + 1),#0x00
	mov	dptr,#_hex_to_int_result_10000_76
	movx	a,@dptr
	mov	r2,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	mov	a,_hex_to_int_sloc2_1_0
	add	a, r2
	mov	r2,a
	mov	a,(_hex_to_int_sloc2_1_0 + 1)
	addc	a, r4
	mov	r4,a
	mov	dptr,#_hex_to_int_result_10000_76
	mov	a,#0xa9
	add	a, r2
	movx	@dptr,a
	mov	a,#0xff
	addc	a, r4
	inc	dptr
	movx	@dptr,a
	pop	ar4
	pop	ar3
	pop	ar2
	sjmp	00111$
00102$:
	C$main.c$207$3_0$81 ==.
;	main.c:207: return -1;
	mov	dptr,#0xffff
	sjmp	00116$
00111$:
	C$main.c$209$2_0$77 ==.
;	main.c:209: i++;
	inc	r0
	cjne	r0,#0x00,00173$
	inc	r1
00173$:
	ljmp	00113$
00115$:
	C$main.c$211$1_0$76 ==.
;	main.c:211: return result;
	mov	dptr,#_hex_to_int_result_10000_76
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	C$main.c$212$1_0$76 ==.
;	main.c:212: }
	C$main.c$212$1_0$76 ==.
	XG$hex_to_int$0$0 ==.
	mov	dpl,r6
	mov	dph,a
00116$:
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'get_hex_int_value'
;------------------------------------------------------------
;input                     Allocated with name '_get_hex_int_value_input_10000_83'
;i                         Allocated with name '_get_hex_int_value_i_10000_83'
;ch                        Allocated with name '_get_hex_int_value_ch_10000_83'
;result                    Allocated with name '_get_hex_int_value_result_10001_88'
;------------------------------------------------------------
	G$get_hex_int_value$0$0 ==.
	C$main.c$214$1_0$83 ==.
;	main.c:214: int get_hex_int_value(void) {
;	-----------------------------------------
;	 function get_hex_int_value
;	-----------------------------------------
_get_hex_int_value:
	C$main.c$219$3_0$86 ==.
;	main.c:219: while (1) {
	mov	r6,#0x00
	mov	r7,#0x00
00115$:
	C$main.c$220$2_0$84 ==.
;	main.c:220: ch = getchar();   // waits for char
	push	ar7
	push	ar6
	lcall	_getchar
	mov	r4, dpl
	C$main.c$221$2_0$84 ==.
;	main.c:221: putchar(ch);      // echo back
	mov	ar3,r4
	mov	r5,#0x00
	mov	dpl, r3
	mov	dph, r5
	push	ar4
	lcall	_putchar
	pop	ar4
	pop	ar6
	pop	ar7
	C$main.c$223$2_0$84 ==.
;	main.c:223: if (ch == '\r' || ch == '\n') {   // Enter pressed
	cjne	r4,#0x0d,00164$
	sjmp	00110$
00164$:
	cjne	r4,#0x0a,00111$
00110$:
	C$main.c$224$3_0$85 ==.
;	main.c:224: input[i] = '\0';
	mov	a,r6
	add	a, #_get_hex_int_value_input_10000_83
	mov	dpl,a
	mov	a,r7
	addc	a, #(_get_hex_int_value_input_10000_83 >> 8)
	mov	dph,a
	clr	a
	movx	@dptr,a
	C$main.c$225$3_0$85 ==.
;	main.c:225: break;
	sjmp	00116$
00111$:
	C$main.c$227$2_0$84 ==.
;	main.c:227: else if (((ch >= '0' && ch <= '9') ||
	cjne	r4,#0x30,00167$
00167$:
	jc	00106$
	mov	a,r4
	add	a,#0xff - 0x39
	jnc	00109$
00106$:
	C$main.c$228$2_0$84 ==.
;	main.c:228: (ch >= 'A' && ch <= 'F') ||
	cjne	r4,#0x41,00170$
00170$:
	jc	00108$
	mov	a,r4
	add	a,#0xff - 0x46
	jnc	00109$
00108$:
	C$main.c$229$2_0$84 ==.
;	main.c:229: (ch >= 'a' && ch <= 'f')) && i < 5) {
	cjne	r4,#0x61,00173$
00173$:
	jc	00102$
	mov	a,r4
	add	a,#0xff - 0x66
	jc	00102$
00109$:
	clr	c
	mov	a,r6
	subb	a,#0x05
	mov	a,r7
	xrl	a,#0x80
	subb	a,#0x80
	jnc	00102$
	C$main.c$230$3_0$86 ==.
;	main.c:230: input[i++] = ch;
	mov	a,r6
	add	a, #_get_hex_int_value_input_10000_83
	mov	dpl,a
	mov	a,r7
	addc	a, #(_get_hex_int_value_input_10000_83 >> 8)
	mov	dph,a
	inc	r6
	cjne	r6,#0x00,00177$
	inc	r7
00177$:
	mov	a,r4
	movx	@dptr,a
	sjmp	00115$
00102$:
	C$main.c$233$3_0$87 ==.
;	main.c:233: printf("\r\nPlease enter a valid Hex value\r\n");
	push	ar7
	push	ar6
	mov	a,#___str_2
	push	acc
	mov	a,#(___str_2 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	pop	ar6
	pop	ar7
	ljmp	00115$
00116$:
	C$main.c$237$1_1$88 ==.
;	main.c:237: int result = hex_to_int(input);
	mov	dptr,#_get_hex_int_value_input_10000_83
	mov	b, #0x00
	lcall	_hex_to_int
	mov	r6, dpl
	mov	r7, dph
	C$main.c$238$1_1$88 ==.
;	main.c:238: if (result == -1)
	cjne	r6,#0xff,00118$
	cjne	r7,#0xff,00118$
	C$main.c$239$1_1$88 ==.
;	main.c:239: printf("Invalid hexadecimal input.\r\n");
	push	ar7
	push	ar6
	mov	a,#___str_3
	push	acc
	mov	a,#(___str_3 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	pop	ar6
	pop	ar7
00118$:
	C$main.c$241$1_1$88 ==.
;	main.c:241: return result;
	mov	dpl, r6
	mov	dph, r7
	C$main.c$242$1_1$83 ==.
;	main.c:242: }
	C$main.c$242$1_1$83 ==.
	XG$get_hex_int_value$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'delay_ms'
;------------------------------------------------------------
;ms                        Allocated with name '_delay_ms_ms_10000_89'
;i                         Allocated with name '_delay_ms_i_20000_91'
;------------------------------------------------------------
	G$delay_ms$0$0 ==.
	C$main.c$244$1_1$90 ==.
;	main.c:244: void delay_ms(unsigned int ms)
;	-----------------------------------------
;	 function delay_ms
;	-----------------------------------------
_delay_ms:
	mov	r7,dph
	mov	a,dpl
	mov	dptr,#_delay_ms_ms_10000_89
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
	C$main.c$246$1_0$90 ==.
;	main.c:246: P1_1 = !P1_1;
	cpl	_P1_1
	C$main.c$247$2_0$91 ==.
;	main.c:247: for(unsigned int i = 0; i< ms; i++)
	mov	dptr,#_delay_ms_ms_10000_89
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	r4,#0x00
	mov	r5,#0x00
00106$:
	clr	c
	mov	a,r4
	subb	a,r6
	mov	a,r5
	subb	a,r7
	jnc	00104$
	C$main.c$251$3_0$92 ==.
;	main.c:251: TMOD = TMOD & 0xF0;
	anl	_TMOD,#0xf0
	C$main.c$252$3_0$92 ==.
;	main.c:252: TMOD = TMOD | 0x01; //Timer 0 mode 1
	orl	_TMOD,#0x01
	C$main.c$254$3_0$92 ==.
;	main.c:254: TH0 = 0xFC;
	mov	_TH0,#0xfc
	C$main.c$255$3_0$92 ==.
;	main.c:255: TL0 = 0x77;
	mov	_TL0,#0x77
	C$main.c$256$3_0$92 ==.
;	main.c:256: TR0 = 1; //Start Timer 0
;	assignBit
	setb	_TR0
	C$main.c$257$3_0$92 ==.
;	main.c:257: while(TF0 == 0);
00101$:
	jnb	_TF0,00101$
	C$main.c$258$3_0$92 ==.
;	main.c:258: TR0 = 0;
;	assignBit
	clr	_TR0
	C$main.c$259$3_0$92 ==.
;	main.c:259: TF0 = 0;
;	assignBit
	clr	_TF0
	C$main.c$247$2_0$91 ==.
;	main.c:247: for(unsigned int i = 0; i< ms; i++)
	inc	r4
	cjne	r4,#0x00,00106$
	inc	r5
	sjmp	00106$
00104$:
	C$main.c$262$1_0$90 ==.
;	main.c:262: P1_1 = !P1_1;
	cpl	_P1_1
	C$main.c$263$1_0$90 ==.
;	main.c:263: }
	C$main.c$263$1_0$90 ==.
	XG$delay_ms$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcdbusywait'
;------------------------------------------------------------
;status                    Allocated with name '_lcdbusywait_status_10000_94'
;------------------------------------------------------------
	G$lcdbusywait$0$0 ==.
	C$main.c$265$1_0$94 ==.
;	main.c:265: void lcdbusywait(void) {
;	-----------------------------------------
;	 function lcdbusywait
;	-----------------------------------------
_lcdbusywait:
	C$main.c$267$1_0$94 ==.
;	main.c:267: do {
00101$:
	C$main.c$268$2_0$95 ==.
;	main.c:268: status = LCD_CMD_BF;         // Read busy flag MOVX A,@DPTR
	mov	dptr,#0x8002
	movx	a,@dptr
	C$main.c$269$1_0$94 ==.
;	main.c:269: } while (status & 0x80);      // Wait until not busy
	jb	acc.7,00101$
	C$main.c$270$1_0$94 ==.
;	main.c:270: }
	C$main.c$270$1_0$94 ==.
	XG$lcdbusywait$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcdcmd'
;------------------------------------------------------------
;cmd                       Allocated with name '_lcdcmd_cmd_10000_96'
;------------------------------------------------------------
	G$lcdcmd$0$0 ==.
	C$main.c$272$1_0$97 ==.
;	main.c:272: void lcdcmd(unsigned char cmd) {
;	-----------------------------------------
;	 function lcdcmd
;	-----------------------------------------
_lcdcmd:
	mov	a,dpl
	mov	dptr,#_lcdcmd_cmd_10000_96
	movx	@dptr,a
	C$main.c$273$1_0$97 ==.
;	main.c:273: lcdbusywait();
	lcall	_lcdbusywait
	C$main.c$274$1_0$97 ==.
;	main.c:274: LCD_CMD_INT = cmd;  // Write MOVX @DPTR,A
	mov	dptr,#_lcdcmd_cmd_10000_96
	movx	a,@dptr
	mov	dptr,#0x8000
	movx	@dptr,a
	C$main.c$275$1_0$97 ==.
;	main.c:275: }
	C$main.c$275$1_0$97 ==.
	XG$lcdcmd$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcdgotoaddr'
;------------------------------------------------------------
;addr                      Allocated with name '_lcdgotoaddr_addr_10000_98'
;------------------------------------------------------------
	G$lcdgotoaddr$0$0 ==.
	C$main.c$280$1_0$99 ==.
;	main.c:280: void lcdgotoaddr(unsigned char addr)
;	-----------------------------------------
;	 function lcdgotoaddr
;	-----------------------------------------
_lcdgotoaddr:
	mov	a,dpl
	mov	dptr,#_lcdgotoaddr_addr_10000_98
	movx	@dptr,a
	C$main.c$283$1_0$99 ==.
;	main.c:283: lcdbusywait();
	lcall	_lcdbusywait
	C$main.c$284$1_0$99 ==.
;	main.c:284: LCD_CMD_INT = (0x80 | addr);
	mov	dptr,#_lcdgotoaddr_addr_10000_98
	movx	a,@dptr
	orl	a,#0x80
	mov	dptr,#0x8000
	movx	@dptr,a
	C$main.c$285$1_0$99 ==.
;	main.c:285: }
	C$main.c$285$1_0$99 ==.
	XG$lcdgotoaddr$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcdputch'
;------------------------------------------------------------
;cc                        Allocated with name '_lcdputch_cc_10000_100'
;------------------------------------------------------------
	G$lcdputch$0$0 ==.
	C$main.c$286$1_0$101 ==.
;	main.c:286: void lcdputch(char cc) {
;	-----------------------------------------
;	 function lcdputch
;	-----------------------------------------
_lcdputch:
	mov	a,dpl
	mov	dptr,#_lcdputch_cc_10000_100
	movx	@dptr,a
	C$main.c$287$1_0$101 ==.
;	main.c:287: lcdbusywait();
	lcall	_lcdbusywait
	C$main.c$288$1_0$101 ==.
;	main.c:288: LCD_DATA_WR = cc;
	mov	dptr,#_lcdputch_cc_10000_100
	movx	a,@dptr
	mov	dptr,#0x8001
	movx	@dptr,a
	C$main.c$289$1_0$101 ==.
;	main.c:289: }
	C$main.c$289$1_0$101 ==.
	XG$lcdputch$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcdgotooxy'
;------------------------------------------------------------
;col                       Allocated with name '_lcdgotooxy_PARM_2'
;row                       Allocated with name '_lcdgotooxy_row_10000_102'
;address                   Allocated with name '_lcdgotooxy_address_10000_103'
;------------------------------------------------------------
	G$lcdgotooxy$0$0 ==.
	C$main.c$290$1_0$103 ==.
;	main.c:290: void lcdgotooxy(unsigned char row, unsigned char col)
;	-----------------------------------------
;	 function lcdgotooxy
;	-----------------------------------------
_lcdgotooxy:
	mov	a,dpl
	mov	dptr,#_lcdgotooxy_row_10000_102
	movx	@dptr,a
	C$main.c$295$1_0$103 ==.
;	main.c:295: if(lcd_update_flag == 1)
	mov	dptr,#_lcd_update_flag
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	cjne	r6,#0x01,00111$
	cjne	r7,#0x00,00111$
	C$main.c$297$2_0$104 ==.
;	main.c:297: address = 0x50 +col;
	mov	dptr,#_lcdgotooxy_PARM_2
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#_lcdgotooxy_address_10000_103
	mov	a,#0x50
	add	a, r7
	movx	@dptr,a
	sjmp	00112$
00111$:
	C$main.c$299$2_0$105 ==.
;	main.c:299: if(row == 0)
	mov	dptr,#_lcdgotooxy_row_10000_102
	movx	a,@dptr
	mov	r7,a
	jnz	00108$
	C$main.c$301$3_0$106 ==.
;	main.c:301: address = 0x00 + col;
	mov	dptr,#_lcdgotooxy_PARM_2
	movx	a,@dptr
	mov	dptr,#_lcdgotooxy_address_10000_103
	movx	@dptr,a
	sjmp	00112$
00108$:
	C$main.c$302$2_0$105 ==.
;	main.c:302: }else if(row == 1)
	cjne	r7,#0x01,00105$
	C$main.c$304$3_0$107 ==.
;	main.c:304: address = 0x040 + col;
	mov	dptr,#_lcdgotooxy_PARM_2
	movx	a,@dptr
	mov	r6,a
	mov	dptr,#_lcdgotooxy_address_10000_103
	mov	a,#0x40
	add	a, r6
	movx	@dptr,a
	sjmp	00112$
00105$:
	C$main.c$305$2_0$105 ==.
;	main.c:305: }else if(row == 2)
	cjne	r7,#0x02,00102$
	C$main.c$307$3_0$108 ==.
;	main.c:307: address = 0x10 + col;
	mov	dptr,#_lcdgotooxy_PARM_2
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#_lcdgotooxy_address_10000_103
	mov	a,#0x10
	add	a, r7
	movx	@dptr,a
	sjmp	00112$
00102$:
	C$main.c$310$3_0$109 ==.
;	main.c:310: printf("Enter a reasonable coordinate by retrying only 0-2 allowed\r\n");
	mov	a,#___str_4
	push	acc
	mov	a,#(___str_4 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$311$3_0$109 ==.
;	main.c:311: return;
	sjmp	00113$
00112$:
	C$main.c$314$1_0$103 ==.
;	main.c:314: lcdgotoaddr(address);
	mov	dptr,#_lcdgotooxy_address_10000_103
	movx	a,@dptr
	mov	dpl,a
	lcall	_lcdgotoaddr
	C$main.c$315$1_0$103 ==.
;	main.c:315: current_row = row;
	mov	dptr,#_lcdgotooxy_row_10000_102
	movx	a,@dptr
	mov	dptr,#_current_row
	movx	@dptr,a
	clr	a
	inc	dptr
	movx	@dptr,a
	C$main.c$316$1_0$103 ==.
;	main.c:316: current_column = col;
	mov	dptr,#_lcdgotooxy_PARM_2
	movx	a,@dptr
	mov	dptr,#_current_column
	movx	@dptr,a
	clr	a
	inc	dptr
	movx	@dptr,a
00113$:
	C$main.c$317$1_0$103 ==.
;	main.c:317: }
	C$main.c$317$1_0$103 ==.
	XG$lcdgotooxy$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcdputstr'
;------------------------------------------------------------
;ss                        Allocated with name '_lcdputstr_ss_10000_110'
;------------------------------------------------------------
	G$lcdputstr$0$0 ==.
	C$main.c$319$1_0$111 ==.
;	main.c:319: void lcdputstr(char *ss)
;	-----------------------------------------
;	 function lcdputstr
;	-----------------------------------------
_lcdputstr:
	mov	r7,b
	mov	r6,dph
	mov	a,dpl
	mov	dptr,#_lcdputstr_ss_10000_110
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
	C$main.c$321$1_0$111 ==.
;	main.c:321: while(*ss != '\0')
	mov	dptr,#_lcdputstr_ss_10000_110
	movx	a,@dptr
	mov	r5,a
	inc	dptr
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
00110$:
	mov	dpl,r5
	mov	dph,r6
	mov	b,r7
	lcall	__gptrget
	mov	r4,a
	jnz	00152$
	ljmp	00121$
00152$:
	C$main.c$323$2_0$112 ==.
;	main.c:323: if(*ss == '\n')
	cjne	r4,#0x0a,00108$
	C$main.c$325$3_0$113 ==.
;	main.c:325: current_row++;
	mov	dptr,#_current_row
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	mov	dptr,#_current_row
	mov	a,#0x01
	add	a, r3
	movx	@dptr,a
	clr	a
	addc	a, r4
	inc	dptr
	movx	@dptr,a
	C$main.c$326$3_0$113 ==.
;	main.c:326: current_column =0;
	mov	dptr,#_current_column
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$327$3_0$113 ==.
;	main.c:327: if(current_row > 2)
	mov	dptr,#_current_row
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	clr	c
	mov	a,#0x02
	subb	a,r3
	clr	a
	subb	a,r4
	jc	00155$
	ljmp	00109$
00155$:
	C$main.c$329$4_0$114 ==.
;	main.c:329: current_row = 0;
	mov	dptr,#_current_row
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	ljmp	00109$
00108$:
	C$main.c$333$3_0$115 ==.
;	main.c:333: lcdgotooxy(current_row, current_column);
	mov	dptr,#_current_row
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	dptr,#_current_column
	movx	a,@dptr
	mov	r2,a
	inc	dptr
	movx	a,@dptr
	mov	dptr,#_lcdgotooxy_PARM_2
	mov	a,r2
	movx	@dptr,a
	mov	dpl, r3
	push	ar7
	push	ar6
	push	ar5
	lcall	_lcdgotooxy
	pop	ar5
	pop	ar6
	pop	ar7
	C$main.c$334$3_0$115 ==.
;	main.c:334: lcdputch(*ss);
	mov	dpl,r5
	mov	dph,r6
	mov	b,r7
	lcall	__gptrget
	mov	dpl,a
	push	ar7
	push	ar6
	push	ar5
	lcall	_lcdputch
	pop	ar5
	pop	ar6
	pop	ar7
	C$main.c$335$3_0$115 ==.
;	main.c:335: current_column++;
	mov	dptr,#_current_column
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	mov	dptr,#_current_column
	mov	a,#0x01
	add	a, r3
	movx	@dptr,a
	clr	a
	addc	a, r4
	inc	dptr
	movx	@dptr,a
	C$main.c$337$3_0$115 ==.
;	main.c:337: if((current_column > 15))
	mov	dptr,#_current_column
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	clr	c
	mov	a,#0x0f
	subb	a,r3
	clr	a
	subb	a,r4
	jnc	00109$
	C$main.c$339$4_0$116 ==.
;	main.c:339: current_column =0;
	mov	dptr,#_current_column
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$340$4_0$116 ==.
;	main.c:340: current_row++;
	mov	dptr,#_current_row
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	mov	dptr,#_current_row
	mov	a,#0x01
	add	a, r3
	movx	@dptr,a
	clr	a
	addc	a, r4
	inc	dptr
	movx	@dptr,a
	C$main.c$341$4_0$116 ==.
;	main.c:341: if(current_row >2)
	mov	dptr,#_current_row
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	r4,a
	clr	c
	mov	a,#0x02
	subb	a,r3
	clr	a
	subb	a,r4
	jnc	00109$
	C$main.c$343$5_0$117 ==.
;	main.c:343: current_row = 0;
	mov	dptr,#_current_row
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
00109$:
	C$main.c$347$2_0$112 ==.
;	main.c:347: ss++;
	inc	r5
	cjne	r5,#0x00,00158$
	inc	r6
00158$:
	mov	dptr,#_lcdputstr_ss_10000_110
	mov	a,r5
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
	ljmp	00110$
00121$:
	mov	dptr,#_lcdputstr_ss_10000_110
	mov	a,r5
	movx	@dptr,a
	mov	a,r6
	inc	dptr
	movx	@dptr,a
	mov	a,r7
	inc	dptr
	movx	@dptr,a
	C$main.c$349$1_0$111 ==.
;	main.c:349: }
	C$main.c$349$1_0$111 ==.
	XG$lcdputstr$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcdclear'
;------------------------------------------------------------
	G$lcdclear$0$0 ==.
	C$main.c$351$1_0$119 ==.
;	main.c:351: void lcdclear(void)__critical
;	-----------------------------------------
;	 function lcdclear
;	-----------------------------------------
_lcdclear:
	setb	c
	jbc	ea,00103$
	clr	c
00103$:
	push	psw
	C$main.c$354$1_0$119 ==.
;	main.c:354: lcdcmd(0x01);
	mov	dpl, #0x01
	lcall	_lcdcmd
	C$main.c$355$1_0$119 ==.
;	main.c:355: delay_ms(2);
	mov	dptr,#0x0002
	lcall	_delay_ms
	C$main.c$356$1_0$119 ==.
;	main.c:356: lcdgotooxy(0,0); //Move to Left Edge of LCD
	mov	dptr,#_lcdgotooxy_PARM_2
	clr	a
	movx	@dptr,a
	mov	dpl, #0x00
	lcall	_lcdgotooxy
	C$main.c$358$1_0$119 ==.
;	main.c:358: }
	pop	psw
	mov	ea,c
	C$main.c$358$1_0$119 ==.
	XG$lcdclear$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcdinit'
;------------------------------------------------------------
	G$lcdinit$0$0 ==.
	C$main.c$360$1_0$121 ==.
;	main.c:360: void lcdinit(void) {
;	-----------------------------------------
;	 function lcdinit
;	-----------------------------------------
_lcdinit:
	C$main.c$362$1_0$121 ==.
;	main.c:362: delay_ms(30);
	mov	dptr,#0x001e
	lcall	_delay_ms
	C$main.c$363$1_0$121 ==.
;	main.c:363: LCD_CMD_INT = 0x30;
	mov	dptr,#0x8000
	mov	a,#0x30
	movx	@dptr,a
	C$main.c$365$1_0$121 ==.
;	main.c:365: delay_ms(70);
	mov	dptr,#0x0046
	lcall	_delay_ms
	C$main.c$366$1_0$121 ==.
;	main.c:366: LCD_CMD_INT = 0x30;
	mov	dptr,#0x8000
	mov	a,#0x30
	movx	@dptr,a
	C$main.c$368$1_0$121 ==.
;	main.c:368: delay_ms(30);
	mov	dptr,#0x001e
	lcall	_delay_ms
	C$main.c$370$1_0$121 ==.
;	main.c:370: LCD_CMD_INT = 0x30;
	mov	dptr,#0x8000
	mov	a,#0x30
	movx	@dptr,a
	C$main.c$371$1_0$121 ==.
;	main.c:371: lcdbusywait();
	lcall	_lcdbusywait
	C$main.c$372$1_0$121 ==.
;	main.c:372: lcdcmd(0x38);   // Function set: 8-bit, 2 lines, 5x7 dots
	mov	dpl, #0x38
	lcall	_lcdcmd
	C$main.c$373$1_0$121 ==.
;	main.c:373: lcdcmd(0x08);
	mov	dpl, #0x08
	lcall	_lcdcmd
	C$main.c$374$1_0$121 ==.
;	main.c:374: lcdcmd(0x0c);   // Display ON, cursor OFF
	mov	dpl, #0x0c
	lcall	_lcdcmd
	C$main.c$375$1_0$121 ==.
;	main.c:375: lcdcmd(0x0F);   // Function Cursor ON
	mov	dpl, #0x0f
	lcall	_lcdcmd
	C$main.c$376$1_0$121 ==.
;	main.c:376: lcdcmd(0x06);   // Entry mode set (auto-increment)
	mov	dpl, #0x06
	lcall	_lcdcmd
	C$main.c$377$1_0$121 ==.
;	main.c:377: lcdcmd(0x01); //Clear screen
	mov	dpl, #0x01
	lcall	_lcdcmd
	C$main.c$378$1_0$121 ==.
;	main.c:378: printf("LCD Initialization Completed");
	mov	a,#___str_5
	push	acc
	mov	a,#(___str_5 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$379$1_0$121 ==.
;	main.c:379: }
	C$main.c$379$1_0$121 ==.
	XG$lcdinit$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'lcd_user_interface'
;------------------------------------------------------------
	G$lcd_user_interface$0$0 ==.
	C$main.c$381$1_0$123 ==.
;	main.c:381: void lcd_user_interface(void)
;	-----------------------------------------
;	 function lcd_user_interface
;	-----------------------------------------
_lcd_user_interface:
	C$main.c$384$1_0$123 ==.
;	main.c:384: printf("\r\n LCD User Interface \r\n");
	mov	a,#___str_6
	push	acc
	mov	a,#(___str_6 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$385$1_0$123 ==.
;	main.c:385: printf("Enter 1 to print a character \r\n");
	mov	a,#___str_7
	push	acc
	mov	a,#(___str_7 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$386$1_0$123 ==.
;	main.c:386: printf("Enter 2 to input a string to print \r\n");
	mov	a,#___str_8
	push	acc
	mov	a,#(___str_8 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$387$1_0$123 ==.
;	main.c:387: printf("Enter 3 to Clear the LCD screen \r\n");
	mov	a,#___str_9
	push	acc
	mov	a,#(___str_9 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$388$1_0$123 ==.
;	main.c:388: printf("Enter 4 to Move cursor to a specific row and column \r\n");
	mov	a,#___str_10
	push	acc
	mov	a,#(___str_10 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$389$1_0$123 ==.
;	main.c:389: printf("Enter 5 Stop the Clock...... \r\n");
	mov	a,#___str_11
	push	acc
	mov	a,#(___str_11 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$390$1_0$123 ==.
;	main.c:390: printf("Enter 6 Restart the clock from its current time...... \r\n");
	mov	a,#___str_12
	push	acc
	mov	a,#(___str_12 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$391$1_0$123 ==.
;	main.c:391: printf("Enter 7 Reset the clock to 00.00.0...... \r\n");
	mov	a,#___str_13
	push	acc
	mov	a,#(___str_13 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$392$1_0$123 ==.
;	main.c:392: printf("Enter 8 Exit...... \r\n");
	mov	a,#___str_14
	push	acc
	mov	a,#(___str_14 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$393$1_0$123 ==.
;	main.c:393: }
	C$main.c$393$1_0$123 ==.
	XG$lcd_user_interface$0$0 ==.
	ret
;------------------------------------------------------------
;Allocation info for local variables in function 'main'
;------------------------------------------------------------
;saved_row                 Allocated with name '_main_saved_row_30000_127'
;saved_col                 Allocated with name '_main_saved_col_30000_127'
;choice                    Allocated with name '_main_choice_20001_128'
;------------------------------------------------------------
	G$main$0$0 ==.
	C$main.c$394$1_0$125 ==.
;	main.c:394: void main(void) {
;	-----------------------------------------
;	 function main
;	-----------------------------------------
_main:
	C$main.c$395$1_0$125 ==.
;	main.c:395: uart_init();
	lcall	_uart_init
	C$main.c$396$1_0$125 ==.
;	main.c:396: delay_ms(40);
	mov	dptr,#0x0028
	lcall	_delay_ms
	C$main.c$397$1_0$125 ==.
;	main.c:397: lcdinit();
	lcall	_lcdinit
	C$main.c$398$1_0$125 ==.
;	main.c:398: lcdcmd(0x0C);
	mov	dpl, #0x0c
	lcall	_lcdcmd
	C$main.c$399$1_0$125 ==.
;	main.c:399: lcdclear();
	lcall	_lcdclear
	C$main.c$400$1_0$125 ==.
;	main.c:400: printf("Stuck 8");
	mov	a,#___str_15
	push	acc
	mov	a,#(___str_15 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$401$1_0$125 ==.
;	main.c:401: lcdgotooxy(0,0);
	mov	dptr,#_lcdgotooxy_PARM_2
	clr	a
	movx	@dptr,a
	mov	dpl, #0x00
	lcall	_lcdgotooxy
	C$main.c$402$1_0$125 ==.
;	main.c:402: printf("Stuck 9");
	mov	a,#___str_16
	push	acc
	mov	a,#(___str_16 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$403$1_0$125 ==.
;	main.c:403: lcdputstr("LCD Clock");
	mov	dptr,#___str_17
	mov	b, #0x80
	lcall	_lcdputstr
	C$main.c$404$1_0$125 ==.
;	main.c:404: printf("Stuck 10");
	mov	a,#___str_18
	push	acc
	mov	a,#(___str_18 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$405$1_0$125 ==.
;	main.c:405: timer0_initialization();
	lcall	_timer0_initialization
	C$main.c$406$1_0$125 ==.
;	main.c:406: EA = 0;
;	assignBit
	clr	_EA
	C$main.c$407$1_0$125 ==.
;	main.c:407: printf("Stuck 11");
	mov	a,#___str_19
	push	acc
	mov	a,#(___str_19 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$408$1_0$125 ==.
;	main.c:408: EA =1;
;	assignBit
	setb	_EA
	C$main.c$409$1_0$125 ==.
;	main.c:409: lcd_user_interface();
	lcall	_lcd_user_interface
	C$main.c$410$1_0$125 ==.
;	main.c:410: lcdgotooxy(0,0);
	mov	dptr,#_lcdgotooxy_PARM_2
	clr	a
	movx	@dptr,a
	mov	dpl, #0x00
	lcall	_lcdgotooxy
	C$main.c$411$5_1$131 ==.
;	main.c:411: while(1){
00147$:
	C$main.c$412$2_0$126 ==.
;	main.c:412: if(lcd_update_flag) {
	mov	dptr,#_lcd_update_flag
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	orl	a,r6
	jnz	00253$
	ljmp	00102$
00253$:
	C$main.c$413$4_0$127 ==.
;	main.c:413: unsigned char saved_row = current_row;
	mov	dptr,#_current_row
	movx	a,@dptr
	mov	r6,a
	inc	dptr
	movx	a,@dptr
	C$main.c$414$4_0$127 ==.
;	main.c:414: unsigned char saved_col = current_column;
	mov	dptr,#_current_column
	movx	a,@dptr
	mov	r5,a
	inc	dptr
	movx	a,@dptr
	C$main.c$415$3_0$127 ==.
;	main.c:415: lcdgotooxy(3,9);
	mov	dptr,#_lcdgotooxy_PARM_2
	mov	a,#0x09
	movx	@dptr,a
	mov	dpl, #0x03
	push	ar6
	push	ar5
	lcall	_lcdgotooxy
	C$main.c$416$3_0$127 ==.
;	main.c:416: lcdputch((min/10) + '0');
	mov	dptr,#_min
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#__divuint_PARM_2
	mov	a,#0x0a
	movx	@dptr,a
	clr	a
	inc	dptr
	movx	@dptr,a
	mov	dpl, r4
	mov	dph, r7
	lcall	__divuint
	mov	r4, dpl
	mov	a,#0x30
	add	a, r4
	mov	dpl,a
	lcall	_lcdputch
	C$main.c$417$3_0$127 ==.
;	main.c:417: lcdputch((min%10) + '0');
	mov	dptr,#_min
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#__moduint_PARM_2
	mov	a,#0x0a
	movx	@dptr,a
	clr	a
	inc	dptr
	movx	@dptr,a
	mov	dpl, r4
	mov	dph, r7
	lcall	__moduint
	mov	r4, dpl
	mov	a,#0x30
	add	a, r4
	mov	dpl,a
	lcall	_lcdputch
	C$main.c$418$3_0$127 ==.
;	main.c:418: lcdputch(':');
	mov	dpl, #0x3a
	lcall	_lcdputch
	C$main.c$419$3_0$127 ==.
;	main.c:419: lcdputch((sec/10) + '0');
	mov	dptr,#_sec
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#__divuint_PARM_2
	mov	a,#0x0a
	movx	@dptr,a
	clr	a
	inc	dptr
	movx	@dptr,a
	mov	dpl, r4
	mov	dph, r7
	lcall	__divuint
	mov	r4, dpl
	mov	a,#0x30
	add	a, r4
	mov	dpl,a
	lcall	_lcdputch
	C$main.c$420$3_0$127 ==.
;	main.c:420: lcdputch((sec%10) + '0');
	mov	dptr,#_sec
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	r7,a
	mov	dptr,#__moduint_PARM_2
	mov	a,#0x0a
	movx	@dptr,a
	clr	a
	inc	dptr
	movx	@dptr,a
	mov	dpl, r4
	mov	dph, r7
	lcall	__moduint
	mov	r4, dpl
	mov	a,#0x30
	add	a, r4
	mov	dpl,a
	lcall	_lcdputch
	C$main.c$421$3_0$127 ==.
;	main.c:421: lcdputch('.');
	mov	dpl, #0x2e
	lcall	_lcdputch
	C$main.c$422$3_0$127 ==.
;	main.c:422: lcdputch(one_tenth_sec + '0');
	mov	dptr,#_one_tenth_sec
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	a,#0x30
	add	a, r4
	mov	dpl,a
	lcall	_lcdputch
	pop	ar5
	pop	ar6
	C$main.c$423$3_0$127 ==.
;	main.c:423: lcdgotooxy(saved_row, saved_col);//Restore older cursor values
	mov	dptr,#_lcdgotooxy_PARM_2
	mov	a,r5
	movx	@dptr,a
	mov	dpl, r6
	lcall	_lcdgotooxy
	C$main.c$424$3_0$127 ==.
;	main.c:424: lcd_update_flag = 0;
	mov	dptr,#_lcd_update_flag
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
00102$:
	C$main.c$430$2_1$128 ==.
;	main.c:430: int choice = custom_getchar();
	lcall	_custom_getchar
	mov	r6, dpl
	mov	r7, dph
	C$main.c$431$2_1$128 ==.
;	main.c:431: if(choice == -1)continue;
	cjne	r6,#0xff,00254$
	cjne	r7,#0xff,00254$
	ljmp	00147$
00254$:
	C$main.c$433$2_1$128 ==.
;	main.c:433: switch(sys_state)
	mov	dptr,#_sys_state
	movx	a,@dptr
	mov  r5,a
	add	a,#0xff - 0x04
	jnc	00255$
	ljmp	00144$
00255$:
	mov	a,r5
	add	a,r5
	add	a,r5
	mov	dptr,#00256$
	jmp	@a+dptr
00256$:
	ljmp	00105$
	ljmp	00116$
	ljmp	00117$
	ljmp	00124$
	ljmp	00135$
	C$main.c$435$3_1$129 ==.
;	main.c:435: case STATE_MENU:
00105$:
	C$main.c$436$3_1$129 ==.
;	main.c:436: switch(choice){
	clr	c
	mov	a,r6
	subb	a,#0x31
	mov	a,r7
	xrl	a,#0x80
	subb	a,#0x80
	jnc	00257$
	ljmp	00114$
00257$:
	clr	c
	mov	a,#0x38
	subb	a,r6
	mov	a,#(0x00 ^ 0x80)
	mov	b,r7
	xrl	b,#0x80
	subb	a,b
	jnc	00258$
	ljmp	00114$
00258$:
	mov	a,r6
	add	a,#0xcf
	mov	r5,a
	add	a,#(00259$-3-.)
	movc	a,@a+pc
	mov	dpl,a
	mov	a,r5
	add	a,#(00260$-3-.)
	movc	a,@a+pc
	mov	dph,a
	clr	a
	jmp	@a+dptr
00259$:
	.db	00106$
	.db	00107$
	.db	00108$
	.db	00109$
	.db	00110$
	.db	00111$
	.db	00112$
	.db	00113$
00260$:
	.db	00106$>>8
	.db	00107$>>8
	.db	00108$>>8
	.db	00109$>>8
	.db	00110$>>8
	.db	00111$>>8
	.db	00112$>>8
	.db	00113$>>8
	C$main.c$437$4_1$130 ==.
;	main.c:437: case '1':
00106$:
	C$main.c$439$5_1$131 ==.
;	main.c:439: printf("Enter a character to print:");
	mov	a,#___str_20
	push	acc
	mov	a,#(___str_20 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$440$5_1$131 ==.
;	main.c:440: sys_state = STATE_WAIT_CHAR;
	mov	dptr,#_sys_state
	mov	a,#0x01
	movx	@dptr,a
	C$main.c$441$5_1$131 ==.
;	main.c:441: break;
	ljmp	00147$
	C$main.c$443$4_1$130 ==.
;	main.c:443: case '2':
00107$:
	C$main.c$445$5_1$132 ==.
;	main.c:445: printf("Enter a string to print:");
	mov	a,#___str_21
	push	acc
	mov	a,#(___str_21 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$446$5_1$132 ==.
;	main.c:446: input_index = 0;
	mov	dptr,#_input_index
	clr	a
	movx	@dptr,a
	C$main.c$447$5_1$132 ==.
;	main.c:447: sys_state = STATE_WAIT_STRING;
	mov	dptr,#_sys_state
	mov	a,#0x02
	movx	@dptr,a
	C$main.c$448$5_1$132 ==.
;	main.c:448: break;
	ljmp	00147$
	C$main.c$450$4_1$130 ==.
;	main.c:450: case '3':
00108$:
	C$main.c$452$5_1$133 ==.
;	main.c:452: lcdclear();
	lcall	_lcdclear
	C$main.c$453$5_1$133 ==.
;	main.c:453: ET0 = 1;        // Enable Timer0 interrupt
;	assignBit
	setb	_ET0
	C$main.c$454$5_1$133 ==.
;	main.c:454: TR0 = 1;        // Start Timer0
;	assignBit
	setb	_TR0
	C$main.c$455$5_1$133 ==.
;	main.c:455: EA = 1;
;	assignBit
	setb	_EA
	C$main.c$456$5_1$133 ==.
;	main.c:456: break;
	ljmp	00147$
	C$main.c$458$4_1$130 ==.
;	main.c:458: case '4':
00109$:
	C$main.c$460$5_1$134 ==.
;	main.c:460: printf("Enter a row (0-3) at which the cursor needs to be present\r\n");
	mov	a,#___str_22
	push	acc
	mov	a,#(___str_22 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$461$5_1$134 ==.
;	main.c:461: input_index = 0;
	mov	dptr,#_input_index
	clr	a
	movx	@dptr,a
	C$main.c$462$5_1$134 ==.
;	main.c:462: sys_state = STATE_WAIT_ROW;
	mov	dptr,#_sys_state
	mov	a,#0x03
	movx	@dptr,a
	C$main.c$463$5_1$134 ==.
;	main.c:463: break;
	ljmp	00147$
	C$main.c$466$4_1$130 ==.
;	main.c:466: case '5':
00110$:
	C$main.c$468$5_1$135 ==.
;	main.c:468: printf("Stop................\r\n");
	mov	a,#___str_23
	push	acc
	mov	a,#(___str_23 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$469$5_1$135 ==.
;	main.c:469: clock_running = 0;
	mov	dptr,#_clock_running
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$470$5_1$135 ==.
;	main.c:470: break;
	ljmp	00147$
	C$main.c$472$4_1$130 ==.
;	main.c:472: case '6':
00111$:
	C$main.c$474$5_1$136 ==.
;	main.c:474: printf("Restart................\r\n");
	mov	a,#___str_24
	push	acc
	mov	a,#(___str_24 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$475$5_1$136 ==.
;	main.c:475: clock_running = 1;
	mov	dptr,#_clock_running
	mov	a,#0x01
	movx	@dptr,a
	clr	a
	inc	dptr
	movx	@dptr,a
	C$main.c$476$5_1$136 ==.
;	main.c:476: break;
	ljmp	00147$
	C$main.c$478$4_1$130 ==.
;	main.c:478: case '7':
00112$:
	C$main.c$481$5_1$137 ==.
;	main.c:481: printf("Reset................\r\n");
	mov	a,#___str_25
	push	acc
	mov	a,#(___str_25 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$482$5_1$137 ==.
;	main.c:482: HUN_msec = 0;
	mov	dptr,#_HUN_msec
	clr	a
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$483$5_1$137 ==.
;	main.c:483: one_tenth_sec = 0;
	mov	dptr,#_one_tenth_sec
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$484$5_1$137 ==.
;	main.c:484: sec = 0;
	mov	dptr,#_sec
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$485$5_1$137 ==.
;	main.c:485: min = 0;
	mov	dptr,#_min
	movx	@dptr,a
	inc	dptr
	movx	@dptr,a
	C$main.c$486$5_1$137 ==.
;	main.c:486: break;
	ljmp	00147$
	C$main.c$488$4_1$130 ==.
;	main.c:488: case '8':
00113$:
	C$main.c$491$5_1$138 ==.
;	main.c:491: printf("Exiting................\r\n");
	mov	a,#___str_26
	push	acc
	mov	a,#(___str_26 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$492$5_1$138 ==.
;	main.c:492: return;
	ljmp	00149$
	C$main.c$494$4_1$130 ==.
;	main.c:494: default:
00114$:
	C$main.c$495$4_1$130 ==.
;	main.c:495: printf("Invalid option, Retry \r\n");
	mov	a,#___str_27
	push	acc
	mov	a,#(___str_27 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$498$3_1$129 ==.
;	main.c:498: break;
	ljmp	00147$
	C$main.c$500$3_1$129 ==.
;	main.c:500: case STATE_WAIT_CHAR:
00116$:
	C$main.c$501$3_1$129 ==.
;	main.c:501: lcdgotooxy(current_row, current_column);
	mov	dptr,#_current_row
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	dptr,#_current_column
	movx	a,@dptr
	mov	r3,a
	inc	dptr
	movx	a,@dptr
	mov	dptr,#_lcdgotooxy_PARM_2
	mov	a,r3
	movx	@dptr,a
	mov	dpl, r4
	push	ar7
	push	ar6
	lcall	_lcdgotooxy
	pop	ar6
	C$main.c$502$3_1$129 ==.
;	main.c:502: lcdputch(choice);
	mov	ar5,r6
	mov	dpl, r5
	push	ar6
	lcall	_lcdputch
	pop	ar6
	pop	ar7
	C$main.c$503$3_1$129 ==.
;	main.c:503: current_column++;
	mov	dptr,#_current_column
	movx	a,@dptr
	mov	r4,a
	inc	dptr
	movx	a,@dptr
	mov	r5,a
	mov	dptr,#_current_column
	mov	a,#0x01
	add	a, r4
	movx	@dptr,a
	clr	a
	addc	a, r5
	inc	dptr
	movx	@dptr,a
	C$main.c$504$3_1$129 ==.
;	main.c:504: printf("Character %c printed \r\n", choice);
	push	ar6
	push	ar7
	mov	a,#___str_28
	push	acc
	mov	a,#(___str_28 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	mov	a,sp
	add	a,#0xfb
	mov	sp,a
	C$main.c$505$3_1$129 ==.
;	main.c:505: sys_state = STATE_MENU;
	mov	dptr,#_sys_state
	clr	a
	movx	@dptr,a
	C$main.c$506$3_1$129 ==.
;	main.c:506: lcd_user_interface();
	lcall	_lcd_user_interface
	C$main.c$507$3_1$129 ==.
;	main.c:507: break;
	ljmp	00147$
	C$main.c$509$3_1$129 ==.
;	main.c:509: case STATE_WAIT_STRING:
00117$:
	C$main.c$510$3_1$129 ==.
;	main.c:510: if(choice == '\r' || choice =='\n'){
	cjne	r6,#0x0d,00261$
	cjne	r7,#0x00,00261$
	sjmp	00120$
00261$:
	cjne	r6,#0x0a,00121$
	cjne	r7,#0x00,00121$
00120$:
	C$main.c$511$4_1$139 ==.
;	main.c:511: input_buffer[input_index] = '\0';
	mov	dptr,#_input_index
	movx	a,@dptr
	add	a, #_input_buffer
	mov	dpl,a
	clr	a
	addc	a, #(_input_buffer >> 8)
	mov	dph,a
	clr	a
	movx	@dptr,a
	C$main.c$512$4_1$139 ==.
;	main.c:512: lcdputstr(input_buffer);
	mov	dptr,#_input_buffer
	mov	b,a
	lcall	_lcdputstr
	C$main.c$513$4_1$139 ==.
;	main.c:513: sys_state =STATE_MENU;
	mov	dptr,#_sys_state
	clr	a
	movx	@dptr,a
	C$main.c$514$4_1$139 ==.
;	main.c:514: lcd_user_interface();
	lcall	_lcd_user_interface
	ljmp	00147$
00121$:
	C$main.c$516$4_1$140 ==.
;	main.c:516: if(input_index < sizeof(input_buffer) - 1)
	mov	dptr,#_input_index
	movx	a,@dptr
	mov	r5,a
	cjne	r5,#0x1f,00264$
00264$:
	jc	00265$
	ljmp	00147$
00265$:
	C$main.c$518$5_1$141 ==.
;	main.c:518: input_buffer[input_index++] =choice;
	mov	dptr,#_input_index
	mov	a,r5
	inc	a
	movx	@dptr,a
	mov	a,r5
	add	a, #_input_buffer
	mov	dpl,a
	clr	a
	addc	a, #(_input_buffer >> 8)
	mov	dph,a
	mov	ar5,r6
	mov	a,r5
	movx	@dptr,a
	C$main.c$519$5_1$141 ==.
;	main.c:519: putchar(choice);
	mov	dpl, r6
	mov	dph, r7
	lcall	_putchar
	C$main.c$522$3_1$129 ==.
;	main.c:522: break;
	ljmp	00147$
	C$main.c$524$3_1$129 ==.
;	main.c:524: case STATE_WAIT_ROW:
00124$:
	C$main.c$525$3_1$129 ==.
;	main.c:525: if(choice == '\r' || choice =='\n')
	cjne	r6,#0x0d,00266$
	cjne	r7,#0x00,00266$
	sjmp	00131$
00266$:
	cjne	r6,#0x0a,00132$
	cjne	r7,#0x00,00132$
00131$:
	C$main.c$527$4_1$142 ==.
;	main.c:527: input_buffer[input_index] = '\0';
	mov	dptr,#_input_index
	movx	a,@dptr
	add	a, #_input_buffer
	mov	dpl,a
	clr	a
	addc	a, #(_input_buffer >> 8)
	mov	dph,a
	clr	a
	movx	@dptr,a
	C$main.c$528$4_1$142 ==.
;	main.c:528: user_row = atoi(input_buffer);
	mov	dptr,#_input_buffer
	mov	b,a
	lcall	_atoi
	mov	r4, dpl
	mov	r5, dph
	mov	dptr,#_user_row
	mov	a,r4
	movx	@dptr,a
	mov	a,r5
	inc	dptr
	movx	@dptr,a
	C$main.c$529$4_1$142 ==.
;	main.c:529: if(user_row>2){
	clr	c
	mov	a,#0x02
	subb	a,r4
	mov	a,#(0x00 ^ 0x80)
	mov	b,r5
	xrl	b,#0x80
	subb	a,b
	jnc	00126$
	C$main.c$530$5_1$143 ==.
;	main.c:530: printf("Row 3 Reserved for clock\r\n");
	mov	a,#___str_29
	push	acc
	mov	a,#(___str_29 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$531$5_1$143 ==.
;	main.c:531: sys_state = STATE_MENU;
	mov	dptr,#_sys_state
	clr	a
	movx	@dptr,a
	C$main.c$532$5_1$143 ==.
;	main.c:532: lcd_user_interface();
	lcall	_lcd_user_interface
	C$main.c$533$5_1$143 ==.
;	main.c:533: break;
	ljmp	00147$
00126$:
	C$main.c$535$4_1$142 ==.
;	main.c:535: printf("\r\nEnter Column (0-15)");
	mov	a,#___str_30
	push	acc
	mov	a,#(___str_30 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$536$4_1$142 ==.
;	main.c:536: input_index = 0;
	mov	dptr,#_input_index
	clr	a
	movx	@dptr,a
	C$main.c$537$4_1$142 ==.
;	main.c:537: sys_state =STATE_WAIT_COL;
	mov	dptr,#_sys_state
	mov	a,#0x04
	movx	@dptr,a
	ljmp	00147$
00132$:
	C$main.c$539$3_1$129 ==.
;	main.c:539: }else if(choice >= '0' && choice <='9' && input_index<sizeof(input_buffer)-1)
	clr	c
	mov	a,r6
	subb	a,#0x30
	mov	a,r7
	xrl	a,#0x80
	subb	a,#0x80
	jnc	00270$
	ljmp	00147$
00270$:
	clr	c
	mov	a,#0x39
	subb	a,r6
	mov	a,#(0x00 ^ 0x80)
	mov	b,r7
	xrl	b,#0x80
	subb	a,b
	jnc	00271$
	ljmp	00147$
00271$:
	mov	dptr,#_input_index
	movx	a,@dptr
	mov	r5,a
	cjne	r5,#0x1f,00272$
00272$:
	jc	00273$
	ljmp	00147$
00273$:
	C$main.c$541$4_1$144 ==.
;	main.c:541: input_buffer[input_index++] = choice;
	mov	dptr,#_input_index
	mov	a,r5
	inc	a
	movx	@dptr,a
	mov	a,r5
	add	a, #_input_buffer
	mov	dpl,a
	clr	a
	addc	a, #(_input_buffer >> 8)
	mov	dph,a
	mov	ar5,r6
	mov	a,r5
	movx	@dptr,a
	C$main.c$542$4_1$144 ==.
;	main.c:542: putchar(choice);
	mov	dpl, r6
	mov	dph, r7
	lcall	_putchar
	C$main.c$544$3_1$129 ==.
;	main.c:544: break;
	ljmp	00147$
	C$main.c$546$3_1$129 ==.
;	main.c:546: case STATE_WAIT_COL:
00135$:
	C$main.c$547$3_1$129 ==.
;	main.c:547: if(choice == '\r' || choice =='\n')
	cjne	r6,#0x0d,00274$
	cjne	r7,#0x00,00274$
	sjmp	00140$
00274$:
	cjne	r6,#0x0a,00141$
	cjne	r7,#0x00,00141$
00140$:
	C$main.c$549$4_1$145 ==.
;	main.c:549: input_buffer[input_index] = '\0';
	mov	dptr,#_input_index
	movx	a,@dptr
	add	a, #_input_buffer
	mov	dpl,a
	clr	a
	addc	a, #(_input_buffer >> 8)
	mov	dph,a
	clr	a
	movx	@dptr,a
	C$main.c$550$4_1$145 ==.
;	main.c:550: user_col = atoi(input_buffer);
	mov	dptr,#_input_buffer
	mov	b,a
	lcall	_atoi
	mov	r4, dpl
	mov	r5, dph
	mov	dptr,#_user_col
	mov	a,r4
	movx	@dptr,a
	mov	a,r5
	inc	dptr
	movx	@dptr,a
	C$main.c$551$4_1$145 ==.
;	main.c:551: lcdgotooxy(user_row, user_col);
	mov	dptr,#_user_row
	movx	a,@dptr
	mov	r2,a
	inc	dptr
	movx	a,@dptr
	mov	dptr,#_lcdgotooxy_PARM_2
	mov	a,r4
	movx	@dptr,a
	mov	dpl, r2
	lcall	_lcdgotooxy
	C$main.c$552$4_1$145 ==.
;	main.c:552: printf("\r\ncursor moved\r\n)");
	mov	a,#___str_31
	push	acc
	mov	a,#(___str_31 >> 8)
	push	acc
	mov	a,#0x80
	push	acc
	lcall	_printf
	dec	sp
	dec	sp
	dec	sp
	C$main.c$553$4_1$145 ==.
;	main.c:553: sys_state = STATE_MENU;
	mov	dptr,#_sys_state
	clr	a
	movx	@dptr,a
	C$main.c$554$4_1$145 ==.
;	main.c:554: lcd_user_interface();
	lcall	_lcd_user_interface
	C$main.c$555$4_1$145 ==.
;	main.c:555: input_index = 0;
	mov	dptr,#_input_index
	clr	a
	movx	@dptr,a
	ljmp	00147$
00141$:
	C$main.c$556$3_1$129 ==.
;	main.c:556: }else if(choice >= '0' && choice <='9' && input_index<sizeof(input_buffer)-1)
	clr	c
	mov	a,r6
	subb	a,#0x30
	mov	a,r7
	xrl	a,#0x80
	subb	a,#0x80
	jnc	00277$
	ljmp	00147$
00277$:
	clr	c
	mov	a,#0x39
	subb	a,r6
	mov	a,#(0x00 ^ 0x80)
	mov	b,r7
	xrl	b,#0x80
	subb	a,b
	jnc	00278$
	ljmp	00147$
00278$:
	mov	dptr,#_input_index
	movx	a,@dptr
	mov	r5,a
	cjne	r5,#0x1f,00279$
00279$:
	jc	00280$
	ljmp	00147$
00280$:
	C$main.c$558$4_1$146 ==.
;	main.c:558: input_buffer[input_index++] = choice;
	mov	dptr,#_input_index
	mov	a,r5
	inc	a
	movx	@dptr,a
	mov	a,r5
	add	a, #_input_buffer
	mov	dpl,a
	clr	a
	addc	a, #(_input_buffer >> 8)
	mov	dph,a
	mov	ar5,r6
	mov	a,r5
	movx	@dptr,a
	C$main.c$559$4_1$146 ==.
;	main.c:559: putchar(choice);
	mov	dpl, r6
	mov	dph, r7
	lcall	_putchar
	C$main.c$561$3_1$129 ==.
;	main.c:561: break;
	ljmp	00147$
	C$main.c$562$3_1$129 ==.
;	main.c:562: default:
00144$:
	C$main.c$563$3_1$129 ==.
;	main.c:563: sys_state =STATE_MENU;
	mov	dptr,#_sys_state
	clr	a
	movx	@dptr,a
	C$main.c$565$1_0$125 ==.
;	main.c:565: }
	ljmp	00147$
00149$:
	C$main.c$569$1_0$125 ==.
;	main.c:569: }
	C$main.c$569$1_0$125 ==.
	XG$main$0$0 ==.
	ret
	.area CSEG    (CODE)
	.area CONST   (CODE)
Fmain$__str_0$0_0$0 == .
	.area CONST   (CODE)
___str_0:
	.ascii "I"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_1$0_0$0 == .
	.area CONST   (CODE)
___str_1:
	.ascii "Please enter a digit "
	.db 0x0d
	.ascii " "
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_2$0_0$0 == .
	.area CONST   (CODE)
___str_2:
	.db 0x0d
	.db 0x0a
	.ascii "Please enter a valid Hex value"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_3$0_0$0 == .
	.area CONST   (CODE)
___str_3:
	.ascii "Invalid hexadecimal input."
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_4$0_0$0 == .
	.area CONST   (CODE)
___str_4:
	.ascii "Enter a reasonable coordinate by retrying only 0-2 allowed"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_5$0_0$0 == .
	.area CONST   (CODE)
___str_5:
	.ascii "LCD Initialization Completed"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_6$0_0$0 == .
	.area CONST   (CODE)
___str_6:
	.db 0x0d
	.db 0x0a
	.ascii " LCD User Interface "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_7$0_0$0 == .
	.area CONST   (CODE)
___str_7:
	.ascii "Enter 1 to print a character "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_8$0_0$0 == .
	.area CONST   (CODE)
___str_8:
	.ascii "Enter 2 to input a string to print "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_9$0_0$0 == .
	.area CONST   (CODE)
___str_9:
	.ascii "Enter 3 to Clear the LCD screen "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_10$0_0$0 == .
	.area CONST   (CODE)
___str_10:
	.ascii "Enter 4 to Move cursor to a specific row and column "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_11$0_0$0 == .
	.area CONST   (CODE)
___str_11:
	.ascii "Enter 5 Stop the Clock...... "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_12$0_0$0 == .
	.area CONST   (CODE)
___str_12:
	.ascii "Enter 6 Restart the clock from its current time...... "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_13$0_0$0 == .
	.area CONST   (CODE)
___str_13:
	.ascii "Enter 7 Reset the clock to 00.00.0...... "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_14$0_0$0 == .
	.area CONST   (CODE)
___str_14:
	.ascii "Enter 8 Exit...... "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_15$0_0$0 == .
	.area CONST   (CODE)
___str_15:
	.ascii "Stuck 8"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_16$0_0$0 == .
	.area CONST   (CODE)
___str_16:
	.ascii "Stuck 9"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_17$0_0$0 == .
	.area CONST   (CODE)
___str_17:
	.ascii "LCD Clock"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_18$0_0$0 == .
	.area CONST   (CODE)
___str_18:
	.ascii "Stuck 10"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_19$0_0$0 == .
	.area CONST   (CODE)
___str_19:
	.ascii "Stuck 11"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_20$0_0$0 == .
	.area CONST   (CODE)
___str_20:
	.ascii "Enter a character to print:"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_21$0_0$0 == .
	.area CONST   (CODE)
___str_21:
	.ascii "Enter a string to print:"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_22$0_0$0 == .
	.area CONST   (CODE)
___str_22:
	.ascii "Enter a row (0-3) at which the cursor needs to be present"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_23$0_0$0 == .
	.area CONST   (CODE)
___str_23:
	.ascii "Stop................"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_24$0_0$0 == .
	.area CONST   (CODE)
___str_24:
	.ascii "Restart................"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_25$0_0$0 == .
	.area CONST   (CODE)
___str_25:
	.ascii "Reset................"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_26$0_0$0 == .
	.area CONST   (CODE)
___str_26:
	.ascii "Exiting................"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_27$0_0$0 == .
	.area CONST   (CODE)
___str_27:
	.ascii "Invalid option, Retry "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_28$0_0$0 == .
	.area CONST   (CODE)
___str_28:
	.ascii "Character %c printed "
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_29$0_0$0 == .
	.area CONST   (CODE)
___str_29:
	.ascii "Row 3 Reserved for clock"
	.db 0x0d
	.db 0x0a
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_30$0_0$0 == .
	.area CONST   (CODE)
___str_30:
	.db 0x0d
	.db 0x0a
	.ascii "Enter Column (0-15)"
	.db 0x00
	.area CSEG    (CODE)
Fmain$__str_31$0_0$0 == .
	.area CONST   (CODE)
___str_31:
	.db 0x0d
	.db 0x0a
	.ascii "cursor moved"
	.db 0x0d
	.db 0x0a
	.ascii ")"
	.db 0x00
	.area CSEG    (CODE)
	.area XINIT   (CODE)
Fmain$__xinit_current_row$0_0$0 == .
__xinit__current_row:
	.byte #0x00, #0x00	; 0
Fmain$__xinit_current_column$0_0$0 == .
__xinit__current_column:
	.byte #0x00, #0x00	; 0
Fmain$__xinit_HUN_msec$0_0$0 == .
__xinit__HUN_msec:
	.byte #0x00, #0x00	; 0
Fmain$__xinit_one_tenth_sec$0_0$0 == .
__xinit__one_tenth_sec:
	.byte #0x00, #0x00	; 0
Fmain$__xinit_sec$0_0$0 == .
__xinit__sec:
	.byte #0x00, #0x00	; 0
Fmain$__xinit_min$0_0$0 == .
__xinit__min:
	.byte #0x00, #0x00	; 0
Fmain$__xinit_clock_running$0_0$0 == .
__xinit__clock_running:
	.byte #0x01, #0x00	;  1
Fmain$__xinit_lcd_update_flag$0_0$0 == .
__xinit__lcd_update_flag:
	.byte #0x01, #0x00	;  1
Fmain$__xinit_sys_state$0_0$0 == .
__xinit__sys_state:
	.db #0x00	; 0
Fmain$__xinit_input_index$0_0$0 == .
__xinit__input_index:
	.db #0x00	; 0
Fmain$__xinit_user_row$0_0$0 == .
__xinit__user_row:
	.byte #0x00, #0x00	;  0
Fmain$__xinit_user_col$0_0$0 == .
__xinit__user_col:
	.byte #0x00, #0x00	;  0
	.area CABS    (ABS,CODE)
