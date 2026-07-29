from machine import SPI, Pin
import uQR
import epd1in54_V2
import time

class QRDisplay:
    def __init__(self):
        # Initialize the e-paper display
        self.epd = epd1in54_V2.EPD()

    def generate_and_display_qr(self, data, error_correction=uQR.ERROR_CORRECT_M):
        """
        Generate and display a QR code on the e-paper display with minimal updates
        """
        try:
            # Clear the frame buffer without updating the display yet
            self.epd.frame_buffer.fill(0xFF)

            # Generate QR code matrix
            qr_matrix = uQR.make(data, error_correction=error_correction)

            # Calculate scaling to fit the display (200x200)
            qr_size = len(qr_matrix)

            # Calculate maximum possible scaling factor
            scale = 200 // qr_size
            if scale < 1:
                scale = 1

            # Calculate offset to center the QR code
            offset_x = (200 - (qr_size * scale)) // 2
            offset_y = (200 - (qr_size * scale)) // 2

            print(f"QR Code Size: {qr_size}x{qr_size}, Scale: {scale}, Offset: ({offset_x}, {offset_y})")

            # Draw QR code directly to the frame buffer
            self._draw_qr_matrix(qr_matrix, offset_x, offset_y, scale)

            # Single update to display everything at once
            self.epd.update()
            print("QR code displayed successfully!")

        except Exception as e:
            print(f"Error generating/displaying QR code: {e}")

    def _draw_qr_matrix(self, matrix, offset_x, offset_y, scale):
        """
        Draw the QR code matrix directly to the frame buffer
        """
        for y, row in enumerate(matrix):
            for x, module in enumerate(row):
                if module:  # Draw black module
                    # Draw a scaled rectangle for each QR code module
                    if scale > 1:
                        self.epd.rect(
                            offset_x + (x * scale),
                            offset_y + (y * scale),
                            scale, scale, 0
                        )
                    else:
                        # Single pixel for scale=1
                        self.epd.pixel(
                            offset_x + x,
                            offset_y + y,
                            0
                        )

    def sleep(self):
        """Put the display to sleep to save power"""
        self.epd.sleep()
        print("Display in sleep mode")

def main():
    # Create QR display instance
    qr_display = QRDisplay()

    try:
        # Display QR code with single update
        print("Displaying QR code...")
        qr_display.generate_and_display_qr("https://www.example.com")

        # Keep the display on for 5 seconds
        time.sleep(5)

    except Exception as e:
        print(f"Error: {e}")

    finally:
        # Put display to sleep
        qr_display.sleep()

if __name__ == "__main__":
    main()
