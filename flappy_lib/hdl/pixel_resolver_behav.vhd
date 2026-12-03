--
-- VHDL Architecture flappy_lib.pixel_resolver.behav
--
-- Created:
--          by - simel521.student-liu.se (muxen1-113.ad.liu.se)
--          at - 10:04:03 11/26/26
--
-- using Siemens HDL Designer(TM) 2024.1 Built on 24 Jan 2024 at 18:06:06
--
LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.numeric_std.all;

ENTITY pixel_resolver IS
   PORT( 
      clk65M               : IN     std_logic;
      hcnt                 : IN     UNSIGNED (11 DOWNTO 0);
      reset_n              : IN     std_logic;
      vcnt                 : IN     unsigned (11 DOWNTO 0);
      vga_rgb              : OUT    std_logic_vector (23 DOWNTO 0);
      average_volume_left  : IN     std_logic_vector (9 DOWNTO 0);
      average_volume_right : IN     std_logic_vector (9 DOWNTO 0);
      volume_setting       : IN     std_logic_vector (3 DOWNTO 0)
   );

-- Declarations

END pixel_resolver ;

--
ARCHITECTURE behav OF pixel_resolver IS
  
  function in_rect(
    x : unsigned;
    y : unsigned;
    left : integer;
    right : integer;
    bottom : integer;
    top : integer) return boolean is 
    variable output : boolean;
  begin
    output := true when ((left<x) and (x<right) and (top<y) and (y<bottom)) else false;
    return output;
  end function;
  
  constant avl_l : integer := 512-50-100;
  constant avl_r : integer := 512-50;
  constant avl_b : integer := 128+512;
  constant avl_t : integer := 128;
  
  constant avr_l : integer := 512+50;
  constant avr_r : integer := 512+50+100;
  constant avr_b : integer := 128+512;
  constant avr_t : integer := 128;
  
  constant peak_l : integer := 512-50-300;
  constant peak_r : integer := 512-50-300+100;
  constant peak_b : integer := 128+512;
  constant peak_t : integer := 128;
  
  constant vol_l : integer := 512+50+200;
  constant vol_r : integer := 512+50+200+100;
  constant vol_b : integer := 128+512;
  constant vol_t : integer := 128;
  
  type letter is array(0 to 3, 0 to 3) of std_logic;
  constant A : letter := (('1', '1', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '1', '0'),
                          ('1', '0', '1', '0'));

  constant B : letter := (('1', '1', '0', '0'),
                          ('1', '1', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '1', '0'));
                          
  constant C : letter := (('1', '1', '1', '0'),
                          ('1', '0', '0', '0'),
                          ('1', '0', '0', '0'),
                          ('1', '1', '1', '0'));

  constant D : letter := (('1', '1', '0', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '0', '0'));

  constant E : letter := (('1', '1', '1', '0'),
                          ('1', '1', '0', '0'),
                          ('1', '0', '0', '0'),
                          ('1', '1', '1', '0'));

  constant F : letter := (('1', '1', '1', '0'),
                          ('1', '1', '0', '0'),
                          ('1', '0', '0', '0'),
                          ('1', '0', '0', '0'));

  constant G : letter := (('1', '1', '1', '0'),
                          ('1', '0', '0', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '1', '0'));

  constant H : letter := (('1', '0', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '1', '0'),
                          ('1', '0', '1', '0'));

  constant I : letter := (('1', '1', '1', '0'),
                          ('0', '1', '0', '0'),
                          ('0', '1', '0', '0'),
                          ('1', '1', '1', '0'));

  constant J : letter := (('0', '0', '1', '0'),
                          ('0', '0', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '1', '0'));

  constant K : letter := (('1', '0', '1', '0'),
                          ('1', '1', '0', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '0', '1', '0'));

  constant L : letter := (('1', '0', '0', '0'),
                          ('1', '0', '0', '0'),
                          ('1', '0', '0', '0'),
                          ('1', '1', '1', '0'));

  constant M : letter := (('1', '0', '1', '0'),
                          ('1', '1', '1', '0'),
                          ('1', '1', '1', '0'),
                          ('1', '0', '1', '0'));

  constant N : letter := (('1', '0', '1', '0'),
                          ('1', '1', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '0', '1', '0'));

  constant O : letter := (('1', '1', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '1', '0'));

  constant P : letter := (('1', '1', '0', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '0', '0'),
                          ('1', '0', '0', '0'));

  constant Q : letter := (('1', '1', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '1', '0'),
                          ('0', '0', '1', '0'));

  constant R : letter := (('1', '1', '0', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '0', '0'),
                          ('1', '0', '1', '0'));

  constant S : letter := (('1', '1', '1', '0'),
                          ('1', '0', '0', '0'),
                          ('0', '1', '1', '0'),
                          ('1', '1', '1', '0'));

  constant T : letter := (('1', '1', '1', '0'),
                          ('0', '1', '0', '0'),
                          ('0', '1', '0', '0'),
                          ('0', '1', '0', '0'));

  constant U : letter := (('1', '0', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '1', '1', '0'));

  constant V : letter := (('1', '0', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('1', '0', '1', '0'),
                          ('0', '1', '0', '0'));

  constant W : letter := (('1', '0', '1', '0'),
                          ('1', '1', '1', '0'),
                          ('1', '1', '1', '0'),
                          ('1', '0', '1', '0'));

  constant X : letter := (('1', '0', '1', '0'),
                          ('0', '1', '0', '0'),
                          ('0', '1', '0', '0'),
                          ('1', '0', '1', '0'));

  constant Y : letter := (('1', '0', '1', '0'),
                          ('0', '1', '0', '0'),
                          ('0', '1', '0', '0'),
                          ('0', '1', '0', '0'));

  constant Z : letter := (('1', '1', '1', '0'),
                          ('0', '0', '1', '0'),
                          ('0', '1', '0', '0'),
                          ('1', '1', '1', '0'));
                          
                                               
  type alphabet is array(0 to 25) of letter;
  constant alpha_mem : alphabet := (A, B, C, D, E, F, G, H, I, J,
                                    K, L, M, N, O, P, Q, R, S,
                                    T, U, V, W, X, Y, Z);

  function bound_text(
    x : unsigned;
    y : unsigned;
    left : integer;
    top : integer;
    text : string) return boolean is 
    variable output : boolean;
  begin
    output := true when ((left < x) and (x < left + 3 * 4 * text'length) and (top < y) and (y < y + 5 * 4)) else false;
    return output;
  end function;
  
  
  function draw_text(
    x : unsigned;
    y : unsigned;
    left : integer;
    top : integer;
    text : string) return unsigned is 
    variable selected_rgb : unsigned(23 downto 0);
    variable filled_pixel : std_logic;
    variable v_pixel_index : integer;
    variable h_pixel_index : integer;
    variable char : letter;
  begin
    --for letter_i in 0 to (text'length-1) loop
--      char := 
--    end loop;
    char := alpha_mem(0);
    --char := alpha_mem(text((hcount - (3 * 4))(11 downto 4)) - 'A');
    --char := alpha_mem(text(to_integer((hcount - (3 * 4)) - to_integer('A'))));
    v_pixel_index := (to_integer(x) - top);
    h_pixel_index := (to_integer(y) - left);
    filled_pixel := char(v_pixel_index, h_pixel_index);
    selected_rgb := x"FFFFFF" when filled_pixel = '1' else x"000000";
    return selected_rgb;
  --vga_rgb <= x"FFFFFF" when letter_a(to_integer(vcnt(7 downto 2)), to_integer(hcnt(7 downto 2))) = '0' else x"000000"; 
    
  end function;
  
  
  function in_text_box(
    x : unsigned(11 downto 0);
    y : unsigned(11 downto 0);
    left : integer;
    top : integer;
    text : string) return boolean is 
    variable output : boolean;
  begin
    output := true when ((left <= x) and (x < left + 4 * 4 * text'length) and (top <= y) and (y < top + 4 * 4)) else false;
    return output;
  end function;
  
  function to_box_coord(
    coord : unsigned(11 downto 0);
    ref : integer) return unsigned is
    variable full : unsigned(11 downto 0);
  begin
    full := (coord-ref);
    return shift_right(full, 2);
  end function;
  
  function get_char(
    x : unsigned(11 downto 0);
    left : integer;
    text : string) return letter is 
    variable char_index : unsigned(11 downto 0);
    variable box_coord : unsigned(11 downto 0);
    variable char : character;
    variable alph_index : integer;
    begin
      box_coord := to_box_coord(x,left);
      char_index := shift_right(box_coord, 2)+1; --+1 fixade lol :=)
      char := text(to_integer(char_index));
      alph_index := character'pos(char)-65;
      return alpha_mem(alph_index);
    end function;
    
    function fill_text(
      x : unsigned(11 downto 0);
      y : unsigned(11 downto 0);
      left : integer;
      top : integer;
      text : string) return boolean is 
        variable char_x : unsigned(11 downto 0);
        variable char_y : unsigned(11 downto 0);
        variable char : letter;
      begin
        char_x := to_box_coord(x, left);
        char_y := to_box_coord(y, top);
        char := get_char(x,left,text);
        return char(to_integer(char_y(1 downto 0)), to_integer(char_x(1 downto 0))) = '1';
      end function;
  
BEGIN
  
  
  PROCESS(clk65M, reset_n)
  BEGIN
    if reset_n = '0' then
      vga_rgb <= (others => '0');
    elsif rising_edge(clk65M) then
      if in_rect(hcnt, vcnt, avl_l, avl_r, avl_b, avl_t) then
        if (vcnt > (avl_b - unsigned(average_volume_right))) then
          vga_rgb <= x"FFFFFF";
        else
          vga_rgb <= x"000000";
        end if;
      elsif in_rect(hcnt, vcnt, avr_l, avr_r, avr_b, avr_t) then
        if (vcnt > (avr_b - unsigned(average_volume_left))) then
          vga_rgb <= x"FFFFFF";
        else
          vga_rgb <= x"000000";
        end if;
        
      ---text test
      elsif in_text_box(hcnt, vcnt, avl_l,100, "AVG LEFT") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, avl_l, 100, "AVG LEFT") else x"000000";
      elsif in_text_box(hcnt, vcnt, avr_l,100, "AVG RIGHT") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, avr_l, 100, "AVG RIGHT") else x"000000";
      elsif in_text_box(hcnt, vcnt, peak_l,100, "PEAK") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, peak_l, 100, "PEAK") else x"000000";
      elsif in_text_box(hcnt, vcnt, vol_l,100, "VOLUME") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, vol_l, 100, "VOLUME") else x"000000";
        
        
        
        
      elsif in_rect(hcnt, vcnt, peak_l, peak_r, peak_b, peak_t) then
        if (vcnt > (peak_b - unsigned(average_volume_left))) then
          vga_rgb <= x"FFFFFF";
        else
          vga_rgb <= x"000000";
        end if;  
      elsif in_rect(hcnt, vcnt, vol_l, vol_r, vol_b, vol_t) then
        if (vcnt > (vol_b - (to_unsigned(51,10) * unsigned(volume_setting)))) then
          vga_rgb <= x"FFFFFF";
        else
          vga_rgb <= x"000000";
        end if;  
      else -- background
        case vcnt(1 downto 0) is
            when "00" =>
              --vga_rgb <= x"FF0000";
              vga_rgb <= std_logic_vector(hcnt(9 downto 2)) & x"0000";
            when "01" =>
              --vga_rgb <= x"00FF00";
              vga_rgb <= x"00" & std_logic_vector(hcnt(9 downto 2)) & x"00";
            when "10" =>
              --vga_rgb <= x"0000FF";
              vga_rgb <= x"0000" & std_logic_vector(hcnt(9 downto 2));
            when others =>
              vga_rgb <= x"FF00FF";
          end case;
        end if;
    end if;
  END PROCESS;
END ARCHITECTURE behav;
