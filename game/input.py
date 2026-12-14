"""Joypad input.

The Mega Drive pad is one byte of buttons.  The asm tests them with `btst #button_left,...`; here
they are the same bits, so the ported code reads almost exactly like the original:

    if pad.held & LEFT:          # btst #button_left,(Ctrl_1_Held_Logical)
    if pad.pressed & JUMP:       # btst #button_B,(Ctrl_1_Press_Logical)

`held`     buttons that are down right now
`pressed`  buttons that went down THIS frame (the asm's "Ctrl_1_Press")

Keyboard (change KEYMAP below to taste):
    arrows / WASD     D-pad
    Space, Z, X, C    the jump buttons  (A, B, C on the pad - Sonic uses all three the same way)
    Enter             Start
"""
UP, DOWN, LEFT, RIGHT = 0x01, 0x02, 0x04, 0x08
B, C, A, START = 0x10, 0x20, 0x40, 0x80
JUMP = A | B | C          # "button_A_mask|button_B_mask|button_C_mask"
DIRECTIONS = UP | DOWN | LEFT | RIGHT


class Pad:
    def __init__(self):
        self.held = 0
        self.pressed = 0
        self.locked = False      # Control_Locked: the game ignores the pad (death, cutscenes)

    def set(self, held):
        """Give the pad this frame's button state; works out which buttons are new."""
        self.pressed = held & ~self.held & 0xFF
        self.held = held & 0xFF

    def update_from_keyboard(self, keys, pygame):
        """`keys` = pygame.key.get_pressed()."""
        held = 0
        if keys[pygame.K_UP] or keys[pygame.K_w]:
            held |= UP
        if keys[pygame.K_DOWN] or keys[pygame.K_s]:
            held |= DOWN
        if keys[pygame.K_LEFT] or keys[pygame.K_a]:
            held |= LEFT
        if keys[pygame.K_RIGHT] or keys[pygame.K_d]:
            held |= RIGHT
        if keys[pygame.K_SPACE] or keys[pygame.K_z]:
            held |= A
        if keys[pygame.K_x]:
            held |= B
        if keys[pygame.K_c]:
            held |= C
        if keys[pygame.K_RETURN]:
            held |= START
        self.set(held)
