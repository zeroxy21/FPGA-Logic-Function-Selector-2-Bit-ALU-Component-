library IEEE;
use IEEE.std_logic_1164.all;


entity tb_logic_selector is
end entity;

architecture behavior of tb_logic_selector is


    signal s_A : std_logic := '0';
    signal s_B : std_logic := '0';
    signal s_I : std_logic_vector(1 downto 0) := "00";
    signal s_S : std_logic;

begin

   
    uut: entity work.logic_selector
        port map (
            A => s_A,
            B => s_B,
            I => s_I,
            S => s_S
        );

    
    stim_proc: process
    begin
   
        s_I <= "00";
        s_A <= '0'; s_B <= '0'; wait for 10 ns; 
        s_A <= '1'; s_B <= '0'; wait for 10 ns; 
        
 
        s_I <= "01";
        s_A <= '1'; s_B <= '1'; wait for 10 ns; 
        s_A <= '0'; s_B <= '1'; wait for 10 ns;

      
        s_I <= "10";
        s_A <= '0'; s_B <= '1'; wait for 10 ns; 
        
      
        s_I <= "11";
        s_A <= '1'; s_B <= '1'; wait for 10 ns; 
    
        wait; 
    end process;

end architecture;