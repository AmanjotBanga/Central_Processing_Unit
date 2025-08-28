LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all; -- for unsigned BCD processing

ENTITY sseg IS
    PORT (
        bcd     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);  -- 4-bit BCD input (0-F)
        sign    : IN  STD_LOGIC;                     -- Sign input: '0' for positive, '1' for negative
        leds_r  : OUT STD_LOGIC_VECTOR(1 TO 7);      -- Right display (BCD magnitude)
        leds_l  : OUT STD_LOGIC_VECTOR(1 TO 7)       -- Left display (sign indication)
    );
END sseg;

ARCHITECTURE Behavior OF sseg IS
BEGIN
    -- Right 7-segment display for BCD (0-F)
    PROCESS (bcd)
    BEGIN
        CASE bcd IS
            WHEN "0000" => leds_r <= "0000001"; -- 0
            WHEN "0001" => leds_r <= "1001111"; -- 1
            WHEN "0010" => leds_r <= "0010010"; -- 2
            WHEN "0011" => leds_r <= "0000110"; -- 3
            WHEN "0100" => leds_r <= "1001100"; -- 4
            WHEN "0101" => leds_r <= "0100100"; -- 5
            WHEN "0110" => leds_r <= "0100000"; -- 6
            WHEN "0111" => leds_r <= "0001111"; -- 7
            WHEN "1000" => leds_r <= "0000000"; -- 8
            WHEN "1001" => leds_r <= "0000100"; -- -7
            WHEN "1010" => leds_r <= "0100000"; -- -6
            WHEN "1011" => leds_r <= "0100100"; -- -5
            WHEN "1100" => leds_r <= "1001100"; -- -4
            WHEN "1101" => leds_r <= "0000110"; -- -3
            WHEN "1110" => leds_r <= "0010010"; -- -2
            WHEN "1111" => leds_r <= "1001111"; -- -1
            WHEN OTHERS => leds_r <= "1111111"; -- Default (off)
        END CASE;
    END PROCESS;

    -- Left 7-segment display for sign ('-' for negative, blank for positive)
    PROCESS (sign)
    BEGIN
        IF sign = '1' THEN
            leds_l <= "1111110"; -- Negative sign ("-") (only middle segment on)
        ELSE
            leds_l <= "1111111"; -- No sign (all segments off)
        END IF;
    END PROCESS;

END Behavior;