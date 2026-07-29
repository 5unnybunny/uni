#ifndef HARDDEF_H_INCLUDED
#define HARDDEF_H_INCLUDED

	//------------------------------------------------------------------------------------------------------------------------------------------
	//definicje dla obs³ugi portów
		// *** Port
		#define PORT(x) XPORT(x)
		#define XPORT(x) (PORT##x)
		// *** Pin
		#define PIN(x) XPIN(x)
		#define XPIN(x) (PIN##x)
		// *** DDR
		#define DDR(x) XDDR(x)
		#define XDDR(x) (DDR##x)

	//--------------------------------------------------------------------------------------------------------------------------------------
	//definicje dla klawiatury
		#define KeysPort	B
		#define Key_1		0
		#define Key_2		1
		#define Key_3		2
		#define Key_4		3
		#define Key_5		4

	//--------------------------------------------------------------------------------------------------------------------------------------
	//definicje dla joysticka
		#define JoyPort		B
		#define Joy_A		0
		#define Joy_CENTER	1
		#define Joy_C		2
		#define Joy_D		3
		#define Joy_B		4

	//------------------------------------------------------------------------------------------------------------------------------------------
	//definicje dla uk³adu ULN i linijki LED
		#define ULN_PORT	D
		
	//------------------------------------------------------------------------------------------------------------------------------------------
	//definicje dla Buzzera
		#define BUZ_PORT	A
		#define BUZ_PIN		3
	
	//------------------------------------------------------------------------------------------------------------------------------------------
	//definicje dla diody RGB
		#define RGB_PORT		D
		#define RGB_BLUE_PIN	7
		#define RGB_RED_PIN		4
		#define RGB_GREEN_PIN	5	

	//------------------------------------------------------------------------------------------------------------------------------------------
	//definicje dla wyœwietlacza LCD
		#define LCD_RS 		4
		#define LCD_RSPORT 	C
		#define LCD_E 		6
		#define LCD_EPORT 	C
		#define LCD_RW 		5
		#define LCD_RWPORT 	C
		#define LCD_BL		7
		#define LCD_BLPORT	C

		#define LCD_DPORT 	A
		#define LCD_D4 		4 
		#define LCD_D5 		5
		#define LCD_D6		6 
		#define LCD_D7 		7 

	//------------------------------------------------------------------------------------------------------------------------------------------
	//definicje dla wyœwietlacza 7segmentowego
		#define SEG_DIG1_PORT	C
		#define SEG_DIG1_PIN	3

		#define SEG_DIG2_PORT	C
		#define SEG_DIG2_PIN	2

		#define SEG_A_PORT		A
		#define SEG_B_PORT		A
		#define SEG_C_PORT		A
		#define SEG_D_PORT		A
		#define SEG_G_PORT		C
		#define SEG_DP_PORT		C
		#define SEG_E_PORT		C
		#define SEG_F_PORT		C

		#define SEG_A_PIN		7
		#define SEG_B_PIN		6
		#define SEG_C_PIN		5
		#define SEG_D_PIN		7
		#define SEG_G_PIN		6
		#define SEG_DP_PIN		4
		#define SEG_E_PIN		4
		#define SEG_F_PIN		5
				
		#define SEG_LITERA_0	{uint8_t TempPort = (0<<SEG_A_PIN) | (0<<SEG_B_PIN) | (1<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_1	{uint8_t TempPort = (1<<SEG_A_PIN) | (1<<SEG_B_PIN) | (1<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (1<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (1<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_2	{uint8_t TempPort = (0<<SEG_A_PIN) | (1<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (1<<SEG_F_PIN) | (0<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_3	{uint8_t TempPort = (1<<SEG_A_PIN) | (1<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_4	{uint8_t TempPort = (1<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (1<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (1<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_5	{uint8_t TempPort = (1<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (0<<SEG_F_PIN) | (1<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_6	{uint8_t TempPort = (0<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (0<<SEG_F_PIN) | (1<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_7	{uint8_t TempPort = (1<<SEG_A_PIN) | (1<<SEG_B_PIN) | (1<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (1<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_8	{uint8_t TempPort = (0<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_9	{uint8_t TempPort = (1<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_A	{uint8_t TempPort = (0<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (1<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_b	{uint8_t TempPort = (0<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (0<<SEG_F_PIN) | (1<<SEG_G_PIN) | (1<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_C	{uint8_t TempPort = (0<<SEG_A_PIN) | (0<<SEG_B_PIN) | (1<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (1<<SEG_F_PIN) | (1<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_d	{uint8_t TempPort = (0<<SEG_A_PIN) | (1<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (0<<SEG_F_PIN) | (0<<SEG_G_PIN) | (1<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_E	{uint8_t TempPort = (0<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (0<<SEG_E_PIN) | (1<<SEG_F_PIN) | (1<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}

		#define SEG_LITERA_F	{uint8_t TempPort = (0<<SEG_A_PIN) | (0<<SEG_B_PIN) | (0<<SEG_C_PIN) | (1<<SEG_DP_PIN);\
								 PORT(C) = (PORT(C)|0xf0) & (TempPort|0x0f); \
								 TempPort = (1<<SEG_E_PIN) | (1<<SEG_F_PIN) | (1<<SEG_G_PIN) | (0<<SEG_D_PIN);\
								 PORT(A) = (PORT(A)|0xf0) & (TempPort|0x0f);}


#endif	//HARDDEF_H_INCLUDED






















