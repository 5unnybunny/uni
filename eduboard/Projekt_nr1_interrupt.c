#include "Projekt_nr1.h"


volatile uint8_t COUNTER = 0;

int main (void)
{
	uint32_t i;

	DDRD = 0xFF;			//PORTD is output (PORTD ustawiony jako wyjściowy)
	
	TCNT1 = 0xC2F6 ; // Decimal 49910 for 1000ms			//Timer/Counter1 - look at the page 108 (patrz strona 108 dokumentacji)
	//TCCR1A = ;			//Timer/Counter1 Control Register A - page 104 (patrz strona 104 dokumentacji)
	//TCCR1B = ;			//Timer/Counter1 Control Register B - page 107 (patrz strona 107 dokumentacji, ustaw preskaler na clk/1024)
	//TIMSK |= ;			//imer/Counter Interrupt Mask Register - page 109 (patrz strona 109 dokumentacji, ustaw overflow interrupt enable)
	TIMSK = (1 << TOIE1);  // overflow counter interrupt enabled
        
	TCCR1B |= (1 << CS12) | (1 << CS10); // set timer to 1024 Hz [ 101 ]
	sei();			        //global interrupts are enabled (globalne odblokowanie przerwań (równoznaczne z ustawieniem bitu I w rejestrze SREG))
	
	PORTD = 0xFF;			//reset PORT D outputs  
	
	
	for(;;)
	{
							//turn on the LED (włącz diodę LED)
							//delay - use "for" or _delay_ms() (opóźnienie (np. pętla for lub funkcja biblioteczna _delay_ms (poszukaj w plikach xxxxxx.h))
							//turn off the LED (wyłącz diodę LED)
							//delay - use "for" or _delay_ms() (opóźnienie (np. pętla for lub funkcja biblioteczna _delay_ms (poszukaj w plikach xxxxxx.h))
				      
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
	if( COUNTER %3 == 0)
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
	}
	
	COUNTER++;
	TCNT1 = 0xC2F6 ;
	//TCNT1 = 0xE2F6;
	//PORTD ^= 0x10;
}	

