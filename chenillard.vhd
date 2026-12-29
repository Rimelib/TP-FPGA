library ieee;
use ieee.std_logic_1164.all;

entity chenillard is
    port (
        i_clk   : in  std_logic;
        i_rst_n : in  std_logic;
        o_leds  : out std_logic_vector(9 downto 0)
    );
end entity chenillard;

architecture rtl of chenillard is
    signal r_leds : std_logic_vector(9 downto 0) := "0000000001";
    signal s_tick : std_logic := '0';  -- impulsion générée toutes les 5 000 000 cycles
begin

    -- Process 1 : diviseur de fréquence, génère une impulsion s_tick
    process(i_clk, i_rst_n)
        variable counter : natural range 0 to 5000000 := 0;
    begin
        if (i_rst_n = '0') then
            counter := 0;
            s_tick  <= '0';
        elsif (rising_edge(i_clk)) then
            if (counter = 5000000) then
                counter := 0;
                s_tick  <= '1';
            else
                counter := counter + 1;
                s_tick  <= '0';
            end if;
        end if;
    end process;

    -- Process 2 : décalage du chenillard, déclenché par s_tick
    process(i_clk, i_rst_n)
    begin
        if (i_rst_n = '0') then
            r_leds <= "0000000001";
        elsif (rising_edge(i_clk)) then
            if (s_tick = '1') then
                r_leds <= r_leds(8 downto 0) & r_leds(9);
            end if;
        end if;
    end process;

    o_leds <= r_leds;

end architecture rtl;