mov $0x80, %al          # Load AL with 0x80 to set the 8255 to Mode 0 with output ports
mov $0x643, %dx         # Load DX with the 8255 control register address
out %al, %dx            # Send the control word in AL to the control register

mov $300, %cx           # Load CX with 300 to control how long phase 1 is displayed

phase1:                 # Start of phase 1 display loop
    # S on dig-2
    mov $0x6D, %al      # Load AL with the segment pattern for the letter S
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for S to Port B
    mov $0x03, %al      # Load AL with the digit-select value for digit 2
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 2 so it shows S
    call delay          # Wait briefly so the digit stays visible

    # H on dig-1
    mov $0x76, %al      # Load AL with the segment pattern for the letter H
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for H to Port B
    mov $0x02, %al      # Load AL with the digit-select value for digit 1
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 1 so it shows H
    call delay          # Wait briefly so the digit stays visible

    # E on dig-0
    mov $0x79, %al      # Load AL with the segment pattern for the letter E
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for E to Port B
    mov $0x01, %al      # Load AL with the digit-select value for digit 0
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 0 so it shows E
    call delay          # Wait briefly so the digit stays visible

    loop phase1         # Decrease CX and repeat phase 1 until CX becomes 0

mov $300, %cx           # Load CX with 300 to control how long phase 2 is displayed

phase2:                 # Start of phase 2 display loop
    # S on dig-3
    mov $0x6D, %al      # Load AL with the segment pattern for the letter S
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for S to Port B
    mov $0x04, %al      # Load AL with the digit-select value for digit 3
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 3 so it shows S
    call delay          # Wait briefly so the digit stays visible

    # H on dig-2
    mov $0x76, %al      # Load AL with the segment pattern for the letter H
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for H to Port B
    mov $0x03, %al      # Load AL with the digit-select value for digit 2
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 2 so it shows H
    call delay          # Wait briefly so the digit stays visible

    # E on dig-1
    mov $0x79, %al      # Load AL with the segment pattern for the letter E
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for E to Port B
    mov $0x02, %al      # Load AL with the digit-select value for digit 1
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 1 so it shows E
    call delay          # Wait briefly so the digit stays visible

    loop phase2         # Decrease CX and repeat phase 2 until CX becomes 0

phase3:                 # Start of phase 3 display loop
    # S on dig-4
    mov $0x6D, %al      # Load AL with the segment pattern for the letter S
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for S to Port B
    mov $0x05, %al      # Load AL with the digit-select value for digit 4
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 4 so it shows S
    call delay          # Wait briefly so the digit stays visible

    # H on dig-3
    mov $0x76, %al      # Load AL with the segment pattern for the letter H
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for H to Port B
    mov $0x04, %al      # Load AL with the digit-select value for digit 3
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 3 so it shows H
    call delay          # Wait briefly so the digit stays visible

    # E on dig-2
    mov $0x79, %al      # Load AL with the segment pattern for the letter E
    mov $0x642, %dx     # Load DX with Port B address for segment output
    out %al, %dx        # Output the segment pattern for E to Port B
    mov $0x03, %al      # Load AL with the digit-select value for digit 2
    mov $0x641, %dx     # Load DX with Port A address for digit selection
    out %al, %dx        # Enable digit 2 so it shows E
    call delay          # Wait briefly so the digit stays visible

    jmp phase3          # Jump back to phase 3 so the word stays in this final position

delay:                  # Start of delay subroutine
    mov $300, %bx       # Load BX with 300 to create a short delay count
d1:                     # Start of inner delay loop
    dec %bx             # Decrease BX by 1
    jne d1              # Keep looping until BX becomes 0
    ret                 # Return from the delay subroutine