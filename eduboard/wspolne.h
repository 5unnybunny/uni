#ifndef ALIASY_H_INCLUDED
#define ALIASY_H_INCLUDED

	//------------------------------------------------------------------------------------------------------------------------------------------
	#define F_CPU 16000000UL
	
	//------------------------------------------------------------------------------------------------------------------------------------------
	//biblioteki standardowe
		#include <avr/io.h>
		#include <inttypes.h>
		#include <avr/interrupt.h>
		#include <avr/pgmspace.h>
		#include <stdlib.h>
		#include <avr/sfr_defs.h>
		#include <util/delay.h>
	    

	// nowy rodzaj zmiennej typu time
		typedef struct 
		{
		  uint8_t second;                		// sekunda
		  uint8_t minute;                		// minuta
		  uint8_t hour;                			// godzina
		  uint8_t date;                			// dzieñ
		  uint8_t month;                		// miesi¹c
		  uint16_t year;                		// rok
		} time ;   

	//zmienne globalne 
	volatile uint8_t gNextDemo;

	//------------------------------------------------------------------------------------------------------------------------------------------
	//biblioteki urz¹dzenia
		#include "HardDef.h"

	//------------------------------------------------------------------------------------------------------------------------------------------
	//MAKRA
		#define sbi(sfr, bit) (_SFR_BYTE(sfr) |= _BV(bit))
		#define cbi(sfr, bit) (_SFR_BYTE(sfr) &= ~(_BV(bit)))
	
	//------------------------------------------------------------------------------------------------------------------------------------------
	//lista rozkazów komunikacyjnych z p³yt¹
		#define PODAJ_STATUS	0
		#define USTAW_DEMO		1
		#define SYNCHRONIZACJA	2

	//------------------------------------------------------------------------------------------------------------------------------------------
	//definicje funkcji demonstracyjnych
		#define DEMO_LEDLINIJKA_1	1
		#define DEMO_LEDLINIJKA_2	2
		#define DEMO_LEDLINIJKA_3	3
		#define DEMO_BUZZER_1		4
		#define DEMO_RGB_1			5
		#define DEMO_POT			6


	//--------------------------------------------------------------------------------------------------------------------------------
	//SZYBKOŒCI SZYNY (WARTOŒCI REJESTRU TWBR OKREŒLAJACE SZYBKOŒÆ SZYNY I2C - obliczone dla osc=16MHz)
	//do "COM_I2C.C"
		#define I2C_888KHZ	1				//oscyloskop podaje ~892kHz
		#define I2C_400KHZ	12				//
		#define I2C_100KHZ 	72				//
		#define I2C_50KHZ	140
		#define I2C_xxKHZ	250

	//--------------------------------------------------------------------------------------------------------------------------------
	//ADRESY urz¹dzeñ na szynie I2C
		#define CZUJNIK_I2C_ADRES_WRITE	10
		#define CZUJNIK_I2C_ADRES_READ	11
		#define CLOCK_ADRES_WRITE		160
		#define CLOCK_ADRES_READ		161

	//--------------------------------------------------------------------------------------------------------------------------------
	//KOMUNIKATY TRANSMISJI I2C
	//do "COM_I2C.C"
		#define I2C_NORMAL_START		0
		#define I2C_REPEAT_START		1

		#define I2C_ERROR				0
		#define I2C_OK					1
		#define I2C_START_ERROR			2
		#define I2C_ADRESS_ERROR		3
		#define I2C_SLAVE_RETURN_ACK	4
		#define I2C_SLAVE_RETURN_NOTACK	5
		#define I2C_SEND_ACK			6
		#define I2C_SEND_NOTACK			7
		#define I2C_PORT_ISOPEN			8
		#define I2C_PORT_ISNOPEN		9

#endif	//ALIASY_H_INCLUDED
