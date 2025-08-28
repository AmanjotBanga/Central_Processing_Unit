LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
USE ieee.numeric_std.all;

entity ALU_unit is -- ALU unit includes Reg. 3
port ( clk, res : in std_logic ;
Reg1, Reg2 : in std_logic_vector(7 downto 0); -- 8-bit inputs A & B from Reg. 1 & Reg. 2
opcode : in std_logic_vector(15 downto 0); -- 8-bit opcode from Decoder
--Result : out std_logic_vector(7 downto 0);  --8-bit Result
R1 : out std_logic_vector(3 DOWNTO 0);
R2 : out std_logic_vector (3 DOWNTO 0));
end ALU_unit ;

architecture calculation of ALU_unit is

SIGNAL Result : std_logic_vector(7 downto 0);
begin
process ( clk, res )
begin
if res = '1' then
Result <= "00000000" ;
elsif (clk'EVENT AND clk = '1') then
case opcode is

when "0000000000000001" =>
Result<= Reg1 + Reg2;

-- Do addition for Reg1 and Reg2

when "0000000000000010" =>
Result<= Reg2-Reg1;

-- Do subtraction for Reg1 and Reg2

when "0000000000000100" =>

Result<= NOT Reg1;
-- Do inverse

when "0000000000001000" =>

Result<= Reg1 NAND Reg2;
-- Do Boolean NAND

when "0000000000010000" =>

Result<= Reg1 NOR Reg2;
-- Do Boolean NOR

when "0000000000100000" =>

Result<= Reg1 AND Reg2;
-- Do Boolean AND

when "0000000001000000" =>

Result<= Reg1 XOR Reg2;
-- Do Boolean XOR

when "0000000010000000" =>

Result<= Reg1 OR Reg2;
-- Do Boolean OR

when others =>
-- Don’t care, do nothing
end case ;
end if ;
end process ;
R1<= Result(3 DOWNTO 0);
R2<= Result(7 DOWNTO 4);
end calculation ;