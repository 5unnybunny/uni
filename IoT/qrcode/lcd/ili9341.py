from micropython import const
import time
import framebuf

# ILI9341 commands
_SWRESET = const(0x01)
_SLPOUT  = const(0x11)
_DISPON  = const(0x29)
_CASET   = const(0x2A)
_PASET   = const(0x2B)
_RAMWR   = const(0x2C)
_MADCTL  = const(0x36)
_COLMOD  = const(0x3A)

_MADCTL_MX = const(0x40)
_MADCTL_MY = const(0x80)
_MADCTL_BGR = const(0x08)

def color565(r, g, b):
    """Convert 8-bit RGB to 16-bit color"""
    return ((r & 0xF8) << 8) | ((g & 0xFC) << 3) | (b >> 3)

class ILI9341:
    def __init__(self, spi, cs, dc, rst, width=240, height=320):
        self.spi = spi
        self.cs = cs
        self.dc = dc
        self.rst = rst
        self.width = width
        self.height = height

        self.cs(1)
        self.dc(1)
        self.reset()
        self.init_display()

    # ------------------------
    # Low-level functions
    # ------------------------
    def reset(self):
        self.rst(0)
        time.sleep_ms(50)
        self.rst(1)
        time.sleep_ms(50)

    def write_cmd(self, cmd):
        self.dc(0)
        self.cs(0)
        self.spi.write(bytearray([cmd]))
        self.cs(1)

    def write_data(self, data):
        self.dc(1)
        self.cs(0)
        self.spi.write(bytearray([data]))
        self.cs(1)

    def write_buf(self, buf):
        self.dc(1)
        self.cs(0)
        self.spi.write(buf)
        self.cs(1)

    def set_window(self, x0, y0, x1, y1):
        """Set active drawing window (16-bit coordinates!)"""
        self.write_cmd(_CASET)
        self.write_buf(bytearray([
            (x0 >> 8) & 0xFF, x0 & 0xFF,
            (x1 >> 8) & 0xFF, x1 & 0xFF
        ]))
        self.write_cmd(_PASET)
        self.write_buf(bytearray([
            (y0 >> 8) & 0xFF, y0 & 0xFF,
            (y1 >> 8) & 0xFF, y1 & 0xFF
        ]))
        self.write_cmd(_RAMWR)

    # ------------------------
    # Display initialization
    # ------------------------
    def init_display(self):
        self.write_cmd(_SWRESET)
        time.sleep_ms(120)
        self.write_cmd(_SLPOUT)
        time.sleep_ms(120)
        self.write_cmd(_COLMOD)
        self.write_data(0x55)  # 16-bit color
        self.write_cmd(_MADCTL)
        self.write_data(_MADCTL_MX | _MADCTL_BGR)
        self.write_cmd(_DISPON)
        time.sleep_ms(100)

    # ------------------------
    # Drawing functions
    # ------------------------
    def pixel(self, x, y, color):
        """Draw a single pixel"""
        if 0 <= x < self.width and 0 <= y < self.height:
            self.set_window(x, y, x, y)
            self.write_buf(bytearray([color >> 8, color & 0xFF]))

    def fill(self, color):
        """Fill entire screen memory-safe"""
        self.set_window(0, 0, self.width - 1, self.height - 1)
        hi = color >> 8
        lo = color & 0xFF

        row_bytes = bytearray([hi, lo] * self.width)
        chunk_rows = 32  # adjust for memory

        for y in range(0, self.height, chunk_rows):
            rows = min(chunk_rows, self.height - y)
            buf = bytearray(len(row_bytes) * rows)
            for i in range(rows):
                start = i * len(row_bytes)
                buf[start:start+len(row_bytes)] = row_bytes
            self.dc(1)
            self.cs(0)
            self.spi.write(buf)
            self.cs(1)

    def text(self, s, x, y, color):
        """Draw text using minimal framebuffer (memory-safe)"""
        w = 8 * len(s)
        h = 8
        buf = bytearray(w * h // 8)
        fb = framebuf.FrameBuffer(buf, w, h, framebuf.MONO_HLSB)
        fb.fill(0)
        fb.text(s, 0, 0, 1)
        for yy in range(h):
            for xx in range(w):
                if fb.pixel(xx, yy):
                    self.pixel(x + xx, y + yy, color)

    # ------------------------
    # QR Code Drawing Function
    # ------------------------
    def draw_qr(self, data, x, y, scale=2, color=0xFFFF, bgcolor=0x0000):
        """
        Draw QR code at position (x,y) on the display.
        scale: size of each QR module in pixels
        color: color of the QR blocks
        bgcolor: background color
        """
        import uQR  # Make sure uQR.py is uploaded to ESP32
        qr = uQR.QRCode()
        qr.add_data(data)
        matrix = qr.get_matrix()

        qr_size = len(matrix)
        for row in range(qr_size):
            for col in range(qr_size):
                px_color = color if matrix[row][col] else bgcolor
                # Draw scaled block
                for dy in range(scale):
                    for dx in range(scale):
                        self.pixel(x + col*scale + dx, y + row*scale + dy, px_color)
