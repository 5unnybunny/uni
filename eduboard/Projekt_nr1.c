#include "Projekt_nr1.h"

int main (void)
{
	uint32_t i;

	DDRD = 0xFF;			//PORTD is output (PORTD ustawiony jako wyjœciowy)
	
	//TCNT1 = ;			//Timer/Counter1 - look at the page 108 (patrz strona 108 dokumentacji)
	//TCCR1A = ;			//Timer/Counter1 Control Register A - page 104 (patrz strona 104 dokumentacji)
	//TCCR1B = ;			//Timer/Counter1 Control Register B - page 107 (patrz strona 107 dokumentacji, ustaw preskaler na clk/1024)
	//TIMSK |= ;			//imer/Counter Interrupt Mask Register - page 109 (patrz strona 109 dokumentacji, ustaw overflow interrupt enable)

	//sei();			//global interrupts are enabled (globalne odblokowanie przerwañ (równoznaczne z ustawieniem bitu I w rejestrze SREG))
	
	PORTD = 0xFF;			//reset PORT D outputs  
	
	for(;;)
	{
							//turn on the LED (w³¹cz diodê LED)
							//delay - use "for" or _delay_ms() (opóŸnienie (np. pêtla for lub funkcja biblioteczna _delay_ms (poszukaj w plikach xxxxxx.h))
							//turn off the LED (wy³¹cz diodê LED)
							//delay - use "for" or _delay_ms() (opóŸnienie (np. pêtla for lub funkcja biblioteczna _delay_ms (poszukaj w plikach xxxxxx.h))
	
	
	//_delay_ms(1000);
	PORTD = 0xEF; // red - pin 4 [ 1110 1111 ]
	_delay_ms(1000);

	
	
	PORTD = 0xDF; //green - pin 5 [ 1101 1111 ]
	_delay_ms(1000);
	
	PORTD = 0x7F; //blue - pin 7 [ 0111 1111 ]
	_delay_ms(1000);
	}
	
	return 0;

}

/*
Interrupt handler procedure.
Procedura obs³ugi przerwania.
*/
ISR (TIMER1_OVF_vect)
//ISR (SIG_OVERFLOW1)
{
//	TCNT1 = 0xE2F6;
//	PORTD ^= 0x10;
}	

