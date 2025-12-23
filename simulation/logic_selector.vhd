library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity logic_selector is 
    port(
        A   : in std_logic;
        B   : in std_logic;
        I   : in std_logic_vector(1 downto 0);
        LED : out std_logic_vector(4 downto 0) 
    );
end entity logic_selector;

architecture rtl of logic_selector is 
begin 
 
    process(A, B, I)
    begin

        LED <= (others => '0');

      
        if (A = '1') then 
            LED(0) <= '1';
        end if;
        
        if (B = '1') then 
            LED(1) <= '1';
        end if;

     
        case I is
            when "00" => 
                LED(4) <= not (A or B); -- NOR 
                
            when "01" =>
                LED(3) <= '1';          -- Témoin 
                LED(4) <= A and B;      -- AND 
                
            when "10" => 
                LED(2) <= '1';          -- Témoin
                LED(4) <= A or B;       -- OR 
                
            when "11" => 
                LED(2) <= '1';          -- Témoins 
                LED(3) <= '1';
                LED(4) <= A xor B;      -- XOR 
                
            when others => 
                LED(4) <= '0';
        end case;
    end process;
end architecture rtl;