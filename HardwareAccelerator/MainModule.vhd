----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/25/2025 08:04:58 PM
-- Design Name: 
-- Module Name: stage1_parser - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
--use ieee.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity accel_top is
    generic (
        DATA_IN_WIDTH : integer := 64; -- packed input record
        DATA_OUT_WIDTH : integer := 64; -- packed out record
    );
    port (
        clk     : in std_logic;
        rst_n   : in std_logic;
        
        -- input stream
        in_valid    : in std_logic;
        in_data     : in std_logic_vector(DATA_IN_WIDTH-1 downto 0); -- 64 bit input
        in_ready    : out std_logic;
        
        -- output stream
        out_valid   : out std_logic;
        out_data    : out std_logic_vector(DATA_OUT_WIDTH-1 downto 0); -- 64 bit output
        out_ready   : in std_logic;
    )
end accel_top;

architecture Behavioral of accel_top is

    -- Variables
    -- Example: internal pipeline signals

begin
    in_ready <= '1';

    stage1_inst : entity work.stage1_parser
        generic map (
            DATA_IN_WIDTH => DATA_IN_WIDTH
        )
        port map (
            clk     => clk,
            rst_n   => rst_n,
            in_valid=> in_valid,
            in_data => in_data,
            out_valid   => s1_valid,
            out_data    => s1_data
        );

    stage2_inst : entity work.stage2_core
        generic map (
            DATA_IN_WIDTH => DATA_IN_WIDTH
        )

end Behavioral;
