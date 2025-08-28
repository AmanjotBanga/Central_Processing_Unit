LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY sseg_modified IS
    PORT (
        bcd   : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);  -- 4-bit BCD input (0-F)
        leds_r : OUT STD_LOGIC_VECTOR(0 TO 6)  -- 7-segment output
    );
END sseg_modified;

ARCHITECTURE Behavior OF sseg_modified IS
BEGIN
    PROCESS (bcd)
    BEGIN
        CASE bcd IS
            WHEN "0000" => leds_r <= "1111110";  -- 0
            WHEN "0001" => leds_r <= "0110000";  -- 1
            WHEN "0010" => leds_r <= "1101101";  -- 2
            WHEN "0011" => leds_r <= "1111001";  -- 3
            WHEN "0100" => leds_r <= "0110011";  -- 4
            WHEN "0101" => leds_r <= "1011011";  -- 5
            WHEN "0110" => leds_r <= "1011111";  -- 6
            WHEN "0111" => leds_r <= "1110000";  -- 7
            WHEN "1000" => leds_r <= "1111111";  -- 8
            WHEN "1001" => leds_r <= "1111011";  -- 9
            WHEN "1010" => leds_r <= "1110111";  -- A
            WHEN "1011" => leds_r <= "0011111";  -- B
            WHEN "1100" => leds_r <= "1001110";  -- C
            WHEN "1101" => leds_r <= "0111101";  -- D
            WHEN "1110" => leds_r <= "1001111";  -- E
            WHEN "1111" => leds_r <= "1000111";  -- F
            WHEN OTHERS => leds_r <= "0000000";  -- Default (off)
        END CASE;
    END PROCESS;
END Behavior;
