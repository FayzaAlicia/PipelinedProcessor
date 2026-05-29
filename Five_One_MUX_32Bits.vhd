library ieee;
use ieee.std_logic_1164.all;

entity Five_One_MUX_32Bits is
    port (
        a, b, c, d, e : in std_logic_vector(31 downto 0);
        add, sub, andop, orop, slt : in std_logic;
        y : out std_logic_vector(31 downto 0)
    );
end entity;

architecture structural of Five_One_MUX_32Bits is
    signal a_en, b_en, c_en, d_en, e_en : std_logic_vector(31 downto 0);
begin

    -- Manually expand AND logic per bit (Quartus-safe)
    a_en(0)  <= a(0)  AND add;  b_en(0)  <= b(0)  AND sub;  c_en(0)  <= c(0)  AND andop;  d_en(0)  <= d(0)  AND orop;  e_en(0)  <= e(0)  AND slt;
    a_en(1)  <= a(1)  AND add;  b_en(1)  <= b(1)  AND sub;  c_en(1)  <= c(1)  AND andop;  d_en(1)  <= d(1)  AND orop;  e_en(1)  <= e(1)  AND slt;
    a_en(2)  <= a(2)  AND add;  b_en(2)  <= b(2)  AND sub;  c_en(2)  <= c(2)  AND andop;  d_en(2)  <= d(2)  AND orop;  e_en(2)  <= e(2)  AND slt;
    a_en(3)  <= a(3)  AND add;  b_en(3)  <= b(3)  AND sub;  c_en(3)  <= c(3)  AND andop;  d_en(3)  <= d(3)  AND orop;  e_en(3)  <= e(3)  AND slt;
    a_en(4)  <= a(4)  AND add;  b_en(4)  <= b(4)  AND sub;  c_en(4)  <= c(4)  AND andop;  d_en(4)  <= d(4)  AND orop;  e_en(4)  <= e(4)  AND slt;
    a_en(5)  <= a(5)  AND add;  b_en(5)  <= b(5)  AND sub;  c_en(5)  <= c(5)  AND andop;  d_en(5)  <= d(5)  AND orop;  e_en(5)  <= e(5)  AND slt;
    a_en(6)  <= a(6)  AND add;  b_en(6)  <= b(6)  AND sub;  c_en(6)  <= c(6)  AND andop;  d_en(6)  <= d(6)  AND orop;  e_en(6)  <= e(6)  AND slt;
    a_en(7)  <= a(7)  AND add;  b_en(7)  <= b(7)  AND sub;  c_en(7)  <= c(7)  AND andop;  d_en(7)  <= d(7)  AND orop;  e_en(7)  <= e(7)  AND slt;
    a_en(8)  <= a(8)  AND add;  b_en(8)  <= b(8)  AND sub;  c_en(8)  <= c(8)  AND andop;  d_en(8)  <= d(8)  AND orop;  e_en(8)  <= e(8)  AND slt;
    a_en(9)  <= a(9)  AND add;  b_en(9)  <= b(9)  AND sub;  c_en(9)  <= c(9)  AND andop;  d_en(9)  <= d(9)  AND orop;  e_en(9)  <= e(9)  AND slt;
    a_en(10) <= a(10) AND add;  b_en(10) <= b(10) AND sub;  c_en(10) <= c(10) AND andop;  d_en(10) <= d(10) AND orop;  e_en(10) <= e(10) AND slt;
    a_en(11) <= a(11) AND add;  b_en(11) <= b(11) AND sub;  c_en(11) <= c(11) AND andop;  d_en(11) <= d(11) AND orop;  e_en(11) <= e(11) AND slt;
    a_en(12) <= a(12) AND add;  b_en(12) <= b(12) AND sub;  c_en(12) <= c(12) AND andop;  d_en(12) <= d(12) AND orop;  e_en(12) <= e(12) AND slt;
    a_en(13) <= a(13) AND add;  b_en(13) <= b(13) AND sub;  c_en(13) <= c(13) AND andop;  d_en(13) <= d(13) AND orop;  e_en(13) <= e(13) AND slt;
    a_en(14) <= a(14) AND add;  b_en(14) <= b(14) AND sub;  c_en(14) <= c(14) AND andop;  d_en(14) <= d(14) AND orop;  e_en(14) <= e(14) AND slt;
    a_en(15) <= a(15) AND add;  b_en(15) <= b(15) AND sub;  c_en(15) <= c(15) AND andop;  d_en(15) <= d(15) AND orop;  e_en(15) <= e(15) AND slt;
    a_en(16) <= a(16) AND add;  b_en(16) <= b(16) AND sub;  c_en(16) <= c(16) AND andop;  d_en(16) <= d(16) AND orop;  e_en(16) <= e(16) AND slt;
    a_en(17) <= a(17) AND add;  b_en(17) <= b(17) AND sub;  c_en(17) <= c(17) AND andop;  d_en(17) <= d(17) AND orop;  e_en(17) <= e(17) AND slt;
    a_en(18) <= a(18) AND add;  b_en(18) <= b(18) AND sub;  c_en(18) <= c(18) AND andop;  d_en(18) <= d(18) AND orop;  e_en(18) <= e(18) AND slt;
    a_en(19) <= a(19) AND add;  b_en(19) <= b(19) AND sub;  c_en(19) <= c(19) AND andop;  d_en(19) <= d(19) AND orop;  e_en(19) <= e(19) AND slt;
    a_en(20) <= a(20) AND add;  b_en(20) <= b(20) AND sub;  c_en(20) <= c(20) AND andop;  d_en(20) <= d(20) AND orop;  e_en(20) <= e(20) AND slt;
    a_en(21) <= a(21) AND add;  b_en(21) <= b(21) AND sub;  c_en(21) <= c(21) AND andop;  d_en(21) <= d(21) AND orop;  e_en(21) <= e(21) AND slt;
    a_en(22) <= a(22) AND add;  b_en(22) <= b(22) AND sub;  c_en(22) <= c(22) AND andop;  d_en(22) <= d(22) AND orop;  e_en(22) <= e(22) AND slt;
    a_en(23) <= a(23) AND add;  b_en(23) <= b(23) AND sub;  c_en(23) <= c(23) AND andop;  d_en(23) <= d(23) AND orop;  e_en(23) <= e(23) AND slt;
    a_en(24) <= a(24) AND add;  b_en(24) <= b(24) AND sub;  c_en(24) <= c(24) AND andop;  d_en(24) <= d(24) AND orop;  e_en(24) <= e(24) AND slt;
    a_en(25) <= a(25) AND add;  b_en(25) <= b(25) AND sub;  c_en(25) <= c(25) AND andop;  d_en(25) <= d(25) AND orop;  e_en(25) <= e(25) AND slt;
    a_en(26) <= a(26) AND add;  b_en(26) <= b(26) AND sub;  c_en(26) <= c(26) AND andop;  d_en(26) <= d(26) AND orop;  e_en(26) <= e(26) AND slt;
    a_en(27) <= a(27) AND add;  b_en(27) <= b(27) AND sub;  c_en(27) <= c(27) AND andop;  d_en(27) <= d(27) AND orop;  e_en(27) <= e(27) AND slt;
    a_en(28) <= a(28) AND add;  b_en(28) <= b(28) AND sub;  c_en(28) <= c(28) AND andop;  d_en(28) <= d(28) AND orop;  e_en(28) <= e(28) AND slt;
    a_en(29) <= a(29) AND add;  b_en(29) <= b(29) AND sub;  c_en(29) <= c(29) AND andop;  d_en(29) <= d(29) AND orop;  e_en(29) <= e(29) AND slt;
    a_en(30) <= a(30) AND add;  b_en(30) <= b(30) AND sub;  c_en(30) <= c(30) AND andop;  d_en(30) <= d(30) AND orop;  e_en(30) <= e(30) AND slt;
    a_en(31) <= a(31) AND add;  b_en(31) <= b(31) AND sub;  c_en(31) <= c(31) AND andop;  d_en(31) <= d(31) AND orop;  e_en(31) <= e(31) AND slt;

    -- Final OR to produce output
    y <= a_en or b_en or c_en or d_en or e_en;

end structural;