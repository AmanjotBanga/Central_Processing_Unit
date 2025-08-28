LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE ieee.numeric_std.all;

entity ALU_unit_2 is -- ALU unit includes Reg. 3
port ( clk, res : in std_logic ;
Reg1, Reg2 : in std_logic_vector(7 downto 0); -- 8-bit inputs A & B from Reg. 1 & Reg. 2
opcode : in std_logic_vector(15 downto 0); -- 8-bit opcode from Decoder
--Result : out std_logic_vector(7 downto 0);  --8-bit Result
R1 : out std_logic_vector(3 DOWNTO 0);
R2 : out std_logic_vector (3 DOWNTO 0));
end ALU_unit_2 ;

architecture calculation of ALU_unit_2 is

SIGNAL Result : std_logic_vector(7 downto 0);
SIGNAL Temp   : std_logic_vector(7 downto 0);

begin
process ( clk, res )
begin
if res = '1' then
Result <= "00000000" ;
elsif (clk'EVENT AND clk = '1') then
case opcode is

when "0000000000000001" =>
Result<= Reg2 - Reg1;

-- Difference between A and B

when "0000000000000010" =>
Result<= NOT(Reg2) + 1;

-- 2's compliment of B

when "0000000000000100" =>

Result(7 downto 4) <= Reg1(7 downto 4);  -- Upper 4 bits of Reg1
Result(3 downto 0) <= Reg2(3 downto 0);  -- Lower 4 bits of Reg2
-- Swap the lower 4 bits of A with lower 4 of B

when "0000000000001000" =>

Result<= "XXXXXXXX";
-- Produce NULL

when "0000000000010000" =>

Result<= (Reg2 - "0101");
-- Decrement B by 5

when "0000000000100000" =>

Temp(0) <= Reg1(7);
Temp(1) <= Reg1(6);
Temp(2) <= Reg1(5);
Temp(3) <= Reg1(4);
Temp(4) <= Reg1(3);
Temp(5) <= Reg1(2);
Temp(6) <= Reg1(1);
Temp(7) <= Reg1(0);

Result<= Temp;

-- Invert the bit significance of A

when "0000000001000000" =>

Result<= std_logic_vector(shift_left(unsigned(Reg2), 1));
-- Shift B to the left by 3 bits, input bit = 1 (SHL)

when "0000000010000000" =>

Result<= (Reg1 + "011");
-- Increment A by 3

when others =>
-- Don’t care, do nothing
end case ;
end if ;
end process ;
R1<= Result(3 DOWNTO 0);
R2<= Result(7 DOWNTO 4);
end calculation ;
