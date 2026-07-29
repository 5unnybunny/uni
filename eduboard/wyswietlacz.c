#include "Projekt_nr1.h"



uint8_t editHigherBits(uint8_t num, uint8_t newHigherBits)
{
    // Mask to clear the higher half (bits 5 to 8)
    uint8_t lowerBits = num & 0x0F; // 0x0F is 00001111 in binary, keeps bits 1-4
    uint8_t modifiedNumber = (newHigherBits << 4) | lowerBits; // Shift new bits to 5-8 and combine with lower bits
	return modifiedNumber;
}

uint8_t clearBit(uint8_t num, uint8_t bitPosition)
{
    // Create a mask that has 0 at the bitPosition, and 1 at all other positions
    uint8_t mask = ~(1 << bitPosition);  // Shift 1 to the bitPosition and negate it
    
    // Apply the mask with bitwise AND to clear the bit
    return num & mask;
}

uint8_t setBit(uint8_t num, uint8_t bitPosition) {
    // Create a mask with a 1 at the desired bit position
    uint8_t mask = 1 << bitPosition;
    
    // Use bitwise OR to set the bit to 1
    return num | mask;
}

volatile uint8_t COUNTER = 0;


int main (void)
{
	uint32_t i;
	uint32_t h; 

	//DDRD = 0xFF;			//PORTD is output (PORTD ustawiony jako wyjściowy)
	DDRA = 0xFF;
	DDRC = 0xFF;
	
	TCNT1 = 0xC2F6 ; // Decimal 49910 for 1000ms			//Timer/Counter1 - look at the page 108 (patrz strona 108 dokumentacji)
	//TCCR1A = ;			//Timer/Counter1 Control Register A - page 104 (patrz strona 104 dokumentacji)
	//TCCR1B = ;			//Timer/Counter1 Control Register B - page 107 (patrz strona 107 dokumentacji, ustaw preskaler na clk/1024)
	//TIMSK |= ;			//imer/Counter Interrupt Mask Register - page 109 (patrz strona 109 dokumentacji, ustaw overflow interrupt enable)
	TIMSK = (1 << TOIE1);  // overflow counter interrupt enabledP
        
	TCCR1B |= (1 << CS12) | (1 << CS10); // set timer to 1024 Hz [ 101 ]
	sei();			        //global interrupts are enabled (globalne odblokowanie przerwań (równoznaczne z ustawieniem bitu I w rejestrze SREG))
	
	
	uint8_t ssega[16];
	uint8_t ssegc[16];

	ssegc[0] =0x3;
	ssega[0] =0x0;
	
	ssegc[1] =0xF;
	ssega[1] =0x9;
	
	ssegc[2] =0x5;
	ssega[2] =0x2;
	
	ssegc[3] =0xD;
	ssega[3] =0x0;
	
	ssegc[4] =0x9;
	ssega[4] =0x9;
	
	ssegc[5] =0x9;
	ssega[5] =0x4;
	
	ssegc[6] =0x1;
	ssega[6] =0x4;
	
	ssegc[7] =0xF;
	ssega[7] =0x1;
	
	ssegc[8] =0x1;
	ssega[8] =0x0;
	
	ssegc[9] =0x9;
	ssega[9] =0x10;
	
	ssegc[10] =0x1;
	ssega[10] =0x1;
	
	ssegc[11] =0x1;
	ssega[11] =0x0;
	
	ssegc[12] =0x3;
	ssega[12] =0x6;
	
	ssegc[13] =0x3;
	ssega[13] =0x0;
	
	ssegc[14] =0x1;
	ssega[14] =0x6;
	
	ssegc[15] =0x1;
	ssega[15] =0x7;
	
	PORTC = 0xFF;
	PORTA = 0xFF;
	
	//PORTC ^= ( 1 << 2 ); // flip on/off right
	//PORTC ^= ( 1 << 3 ); // flip on/off left
	
	//PORTC CONTROLS LEFT AND MIDDLE + DOT ( SEG A, B, C  and DP)
	// PIN7 - A ( BOTTOM LEFT )
	// PIN6 - B ( TOP LEFT )
	// PIN5 - C ( MIDDLE )
	// PIN4 - DP ( DOT )
	
	//PORTA CONTROLS THE REST ( SEG D, E, F, G )
	// PIN7 - D ( TOP )
	// PIN6 - G ( TOP RIGHT )
	// PIN5 - F ( BOTTOM RIGHT )
	// PIN4 - E ( BOTTOM ) 
	
	//PORTA CONTROLS
	
	
	//Pre-prepare for first iteration 2 for right, 1 for left 7seg
	//PORTC = clearBit(PORTC, 2) ;
	//PORTC = clearBit(PORTC, 3) ;
	
	for(;;)
	{
	
		for(uint16_t j = 0; j<=15; j++)
		{
			//increment on interrupt
			for(uint16_t k = 0; k<400; k++)
			{
				//write to right here
				PORTC = setBit(PORTC, 2) ;	
				PORTC = setBit(PORTC, 3) ;
				PORTC = clearBit(PORTC, 2) ;
				PORTC = editHigherBits(PORTC, ssegc[15-j]);
				PORTA = editHigherBits(PORTA, ssega[15-j]);
				_delay_ms(10);
				PORTC = setBit(PORTC, 2) ;	
			
				
				//write to left here
				PORTC = clearBit(PORTC, 3) ;
				PORTC = editHigherBits(PORTC, ssegc[j]);
				PORTA = editHigherBits(PORTA, ssega[j]);
				_delay_ms(10);
			
			}
		}
	}
	
	return 0;

}

/*
Interrupt handler procedure.
Procedura obsługi przerwania.
*/
ISR (TIMER1_OVF_vect)
//ISR (SIG_OVERFLOW1)
{
	/*if( COUNTER %3 == 0)
	{
		PORTD = 0xEF; // red - pin 4 [ 1110 1111 ]
	}
	
	if( COUNTER %3 == 1)
	{
		PORTD = 0xDF; //green - pin 5 [ 1101 1111 ]
	}
	
	if ( COUNTER %3 == 2)
	{
		PORTD = 0x7F; //blue - pin 7 [ 0111 1111 ]
	}*/
	
	//COUNTER++;
	//TCNT1 = 0xC2F6 ;
	//TCNT1 = 0xE2F6;
	//PORTD ^= 0x10;
}	

