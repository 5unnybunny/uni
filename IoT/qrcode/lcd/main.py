from machine import Pin, SPI
import time
import ili9341


'''
BOARD: ESP32WROOM
LCD Pin   ESP32 Pin
VCC       3.3V
GND       GND
DIN       GPIO 23
CLK       GPIO 18
CS        GPIO 15
DC        GPIO 2
RST       GPIO 4
BL        3.3V or GPIO 5
'''

spi = SPI(2, baudrate=40000000, polarity=0, phase=0, sck=Pin(18), mosi=Pin(23))
cs = Pin(15, Pin.OUT)
dc = Pin(2, Pin.OUT)
rst = Pin(4, Pin.OUT)
bl = Pin(5, Pin.OUT)
bl.value(1)

display = ili9341.ILI9341(spi, cs, dc, rst)

# Clear screen
display.fill(ili9341.color565(255, 255, 255))

# Draw a QR code
display.draw_qr("https://example.com", x=40, y=60, scale=5,
                color=ili9341.color565(0, 0, 0),
                bgcolor=ili9341.color565(255, 255, 255))
