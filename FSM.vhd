LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY FSM IS
    PORT (
        data_in  : IN  std_logic;
        clk      : IN  std_logic;
        reset    : IN  std_logic;
        student_id : OUT std_logic_vector(3 DOWNTO 0);
        current_state : OUT std_logic_vector(3 DOWNTO 0)
    );
END FSM;

ARCHITECTURE fsm OF FSM IS
    TYPE state_type IS (s0, s1, s2, s3, s4, s5, s6, s7);
    SIGNAL yfsm : state_type;
BEGIN

    PROCESS (clk, reset)
    BEGIN
        IF reset = '1' THEN
            yfsm <= s0;
        ELSIF rising_edge(clk) THEN
            CASE yfsm IS
                -- SPECIFIC FOR FSM FIGURE 8
                WHEN s0 =>
                    IF data_in = '1' THEN
                        yfsm <= s1;
                    END IF;
               
                WHEN s1 =>
                    IF data_in = '1' THEN
                        yfsm <= s2;
                    END IF;

                WHEN s2 =>
                    IF data_in = '1' THEN
                        yfsm <= s3;
                    END IF;

                WHEN s3 =>
                    IF data_in = '1' THEN
                        yfsm <= s4;
                    END IF;

                WHEN s4 =>
                    IF data_in = '1' THEN
                        yfsm <= s5;
                    END IF;

                WHEN s5 =>
                    IF data_in = '1' THEN
                        yfsm <= s6;
                    END IF;

                WHEN s6 =>
                    IF data_in = '1' THEN
                        yfsm <= s7;
                    END IF;

                WHEN s7 =>
                    IF data_in = '1' THEN
                        yfsm <= s0;
                    END IF;
            END CASE;
        END IF;
    END PROCESS;

    PROCESS (yfsm)
    BEGIN
        CASE yfsm IS
            WHEN s0 =>
                current_state <= "0000";
                student_id <= "0000"; -- d2
            WHEN s1 =>
                current_state <= "0001";
                student_id <= "0001"; -- d3
            WHEN s2 =>
                current_state <= "0010";
                student_id <= "0010"; -- d4
            WHEN s3 =>
                current_state <= "0011";
                student_id <= "0011"; -- d5
            WHEN s4 =>
                current_state <= "0100";
                student_id <= "0001"; -- d6
            WHEN s5 =>
                current_state <= "0101";
                student_id <= "0000"; -- d7
            WHEN s6 =>
                current_state <= "0110";
                student_id <= "0111"; -- d8
            WHEN s7 =>
                current_state <= "0111";
                student_id <= "0001"; -- d9
        END CASE;
    END PROCESS;

END fsm;