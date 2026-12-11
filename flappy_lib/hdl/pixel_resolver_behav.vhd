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
      hcnt                 : IN     UNSIGNED (11 DOWNTO 0);
      reset_n              : IN     std_logic;
      vcnt                 : IN     unsigned (11 DOWNTO 0);
      vga_rgb              : OUT    std_logic_vector (23 DOWNTO 0);
      average_volume_left  : IN     std_logic_vector (19 DOWNTO 0);
      average_volume_right : IN     std_logic_vector (19 DOWNTO 0);
      volume_setting       : IN     std_logic_vector (3 DOWNTO 0);
      balance_setting      : IN     std_logic_vector (3 DOWNTO 0);
      random               : IN     std_logic_vector (63 DOWNTO 0);
      clk65M               : IN     std_logic;
      vga_background_magic : IN     std_logic;
      vga_next_background  : IN     std_logic;
      peak_left            : IN     std_logic_vector (19 DOWNTO 0);
      peak_right           : IN     std_logic_vector (19 DOWNTO 0)
   );

-- Declarations

END pixel_resolver ;

--
ARCHITECTURE behav OF pixel_resolver IS
  
  signal default_background : std_logic_vector(23 downto 0);
  signal random_lines_bg : std_logic_vector(23 downto 0);
  signal random_sample : std_logic_vector(63 downto 0);
  signal bg_state : unsigned(2 downto 0);
  
  signal vsync_op : std_logic;
  --FUNNY NOISE
  signal cutoff_noise_bg : std_logic_vector(23 downto 0);
  signal cutoff_bgr : std_logic_vector(7 downto 0);
  signal cutoff_bgg : std_logic_vector(7 downto 0);
  signal cutoff_bgb : std_logic_vector(7 downto 0);
  
  --STARFIELD
  signal star_field_bg : std_logic_vector(23 downto 0);
  type star is record
    x_pos : unsigned(10 downto 0);
    y_pos : unsigned(10 downto 0);
    x_vel : signed(3 downto 0);
    y_vel : signed(3 downto 0);
  end record;
  type star_field is array(0 to 1) of star; -- MAXIMUM OF 40 FOR CURRENT IMPLEMENTATION
  signal star_field_mem : star_field;
  
  --As the star gets closer to the edges it should grow in size.
  --Return true if a star should be drawn on the current pixel.
  function draw_star_bool(
    x : unsigned;
    y : unsigned;
    star_data : star) return boolean is 
    variable output : boolean;
    variable dist_horiz : unsigned(10 downto 0);
    variable dist_vert : unsigned(10 downto 0);
    variable size : unsigned(4 downto 0);
    variable speed_sum : unsigned(4 downto 0);
    
    variable in_bound_x : boolean;
    variable in_bound_y : boolean;
  begin
    
   -- dist_right := unsigned(1024, 10) - star.x_pos;
--    dist_left := unsigned(0, 10) + star.x_pos;
--    dist_top := unsigned(768, 10) - star.x_pos;
--    dist_bottom := unsigned(0, 10) + star.x_pos;
    if (star_data.x_pos < 512) then
      dist_horiz := to_unsigned(512, 10) - star_data.x_pos;
    else
      dist_horiz := star_data.x_pos - to_unsigned(512, 10);
    end if;
    if (star_data.y_pos < 384) then
      dist_vert := to_unsigned(384, 10) - star_data.y_pos;
    else
      dist_vert := star_data.y_pos - to_unsigned(384, 10);
    end if;
    
    -- Size is radius of star
    -- Change size depending on how close to edge of screen it is
    size := to_unsigned(1, 5);
    if(dist_horiz > 500) then size := size + 5;
    elsif(dist_horiz > 400) then size := size + 4;
    elsif(dist_horiz > 300) then size := size + 3;
    elsif(dist_horiz > 200) then size := size + 2;
    else size := size + 1;
    end if;
    if(dist_vert > 300) then size := size + 3;
    elsif(dist_vert > 200) then size := size + 2;
    else size := size + 1;
    end if;
    
    -- Change size depending on speed of star.
    speed_sum := resize(unsigned(abs(star_data.x_vel) + abs(star_data.y_vel)), 5);
    with to_integer(speed_sum) select size :=
          size   when 0 to 3,
          size + 1 when 4 to 7,
          size + 2 when 9 to 11 ,
          size + 3 when 13 to 15 ,
          size + 4 when others;
    
    
    
    --size := to_unsigned(1, 5);
    if (x > star_data.x_pos - size) and (x < star_data.x_pos + size) then
      in_bound_x := TRUE;
    else
      in_bound_x := FALSE;
    end if;
    
    if (y > star_data.y_pos - size) and (y < star_data.y_pos + size) then
      in_bound_y := TRUE;
    else
      in_bound_y := FALSE;
    end if;
    output := in_bound_x and in_bound_y;
    return output;
  end function;
  
  
  
  
  function in_rect(
    x : unsigned;
    y : unsigned;
    left : integer;
    right : integer;
    bottom : integer;
    top : integer) return boolean is 
    variable output : boolean;
  begin
    output := true when ((left<=x) and (x<=right) and (top<=y) and (y<=bottom)) else false;
    return output;
  end function;
  
  
  constant bar_width : integer := 100;
  constant bar_height : integer := 512;
  constant bar_gap : integer := 80;
  constant bar_top : integer := 128;
  
  constant monitor_r : integer := 1024;
  constant monitor_b : integer := 768;
  
  --PEAK_L AVR_L AVR_R PEAK_R VOLUME
  
  constant avl_l : integer := bar_gap + 150;
  constant avl_r : integer := avl_l + bar_width;
  constant avl_b : integer := 128 + bar_height;
  constant avl_t : integer := 128;
  
  
  constant peak_gap : integer := 30 ;
  constant peak_width : integer := 30 ;
  
  constant peakl_l : integer := avl_r + peak_gap;
  constant peakl_r : integer := peakl_l + peak_width;
  constant peakl_b : integer := 128 + bar_height;
  constant peakl_t : integer := 128;
  
  
  constant avr_l : integer := peakl_r + bar_gap;
  constant avr_r : integer := avr_l + bar_width;
  constant avr_b : integer := 128 + bar_height;
  constant avr_t : integer := 128;
  
  
  constant peakr_l : integer := avr_r + peak_gap;
  constant peakr_r : integer := peakr_l + peak_width;
  constant peakr_b : integer := 128 + bar_height;
  constant peakr_t : integer := 128;
  
  constant vol_l : integer := monitor_r - bar_width - bar_gap;
  constant vol_r : integer := monitor_r - bar_width;
  constant vol_b : integer := 128 + bar_height;
  constant vol_t : integer := 128;
  
  constant bal_sett_l : integer := avl_l;
  constant bal_sett_r : integer := peakr_r;
  constant bal_sett_b : integer := avl_b + 70;
  constant bal_sett_t : integer := avl_b + 50;
  constant bal_sett_width : integer := bal_sett_r - bal_sett_l;
  
  
  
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
      
      --LEFT SPEAKER AVERAGE
--      if in_rect(hcnt, vcnt, avl_l, avl_r, avl_b, avl_t) and 
--         (vcnt > (avl_b - unsigned(average_volume_right(19 downto 10)))) then
--        vga_rgb <= x"FFFFFF";
      if in_rect(hcnt, vcnt, avl_l, avl_r, avl_b, avl_t) and 
        ((vcnt = avl_b) or (vcnt = avl_t) or (hcnt = avl_r) or (hcnt = avl_l)) then
            vga_rgb <= x"CCCCCC"; 
      elsif in_rect(hcnt, vcnt, avl_l, avl_r, avl_b, avl_t) and 
        (vcnt > (avl_b - unsigned(average_volume_right(19 downto 10)))) then
            vga_rgb <= x"FFFFFF";
      --LEFT SPEAKER PEAK
      elsif in_rect(hcnt, vcnt, peakl_l, peakl_r, peakl_b, peakl_t) and 
          ((vcnt = peakl_b) or (vcnt = peakl_t) or (hcnt = peakl_r) or (hcnt = peakl_l)) then
            vga_rgb <= x"CCCCCC"; 
      elsif in_rect(hcnt, vcnt, peakl_l, peakl_r, peakl_b, peakl_t) and 
            (vcnt > (peakl_b - unsigned(peak_left(19 downto 10)))) then
        vga_rgb <= x"FFFFFF";
        
      --RIGHT SPEAKER AVERAGE
      elsif in_rect(hcnt, vcnt, avr_l, avr_r, avr_b, avr_t) and
        ((vcnt = avr_b) or (vcnt = avr_t) or (hcnt = avr_r) or (hcnt = avr_l)) then
            vga_rgb <= x"CCCCCC"; 
      elsif in_rect(hcnt, vcnt, avr_l, avr_r, avr_b, avr_t) and
            (vcnt > (avr_b - unsigned(average_volume_left(19 downto 10)))) then
        vga_rgb <= x"FFFFFF";
      --RIGHT SPEAKER PEAK
      elsif in_rect(hcnt, vcnt, peakr_l, peakr_r, peakr_b, peakr_t) and
        ((vcnt = peakr_b) or (vcnt = peakr_t) or (hcnt = peakr_r) or (hcnt = peakr_l)) then
            vga_rgb <= x"CCCCCC"; 
      elsif in_rect(hcnt, vcnt, peakr_l, peakr_r, peakr_b, peakr_t) and
            (vcnt > (peakr_b - unsigned(peak_right(19 downto 10)))) then
        vga_rgb <= x"FFFFFF";
      ---WRITE TEXT
      elsif in_text_box(hcnt, vcnt, avl_l + (bar_width + peak_gap + peak_width)/2 - 6*16, bar_top - 70, "LEFT CHANNEL") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, avl_l + (bar_width + peak_gap + peak_width)/2 - 6*16, bar_top - 70, "LEFT CHANNEL") else x"000000";
      elsif in_text_box(hcnt, vcnt, avl_l + bar_width/2 - 24, bar_top - 30, "AVG") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, avl_l + bar_width/2 - 24, bar_top - 30, "AVG") else x"000000";
      elsif in_text_box(hcnt, vcnt, peakl_l + peak_width/2 - 8, bar_top - 30, "P") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, peakl_l + peak_width/2 - 8, bar_top - 30, "P") else x"000000"; 
        
      --LEFT CHANNEL TEXT
      elsif in_text_box(hcnt, vcnt, avr_l + (bar_width + peak_gap + peak_width)/2 - 6*16 - 8, bar_top - 70, "RIGHT CHANNEL") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, avr_l + (bar_width + peak_gap + peak_width)/2 - 6*16 - 8, bar_top - 70, "RIGHT CHANNEL") else x"000000";
      elsif in_text_box(hcnt, vcnt, avr_l + bar_width/2 - 24, bar_top - 30, "AVG") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, avr_l + bar_width/2 - 24, bar_top - 30, "AVG") else x"000000";
      elsif in_text_box(hcnt, vcnt, peakr_l + peak_width/2 - 8, bar_top - 30, "P") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, peakr_l+ peak_width/2 - 8, bar_top - 30, "P") else x"000000"; 
      
      --VOLUME TEXT  
      elsif in_text_box(hcnt, vcnt, vol_l,100, "VOLUME") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, vol_l, 100, "VOLUME") else x"000000";
      elsif in_text_box(hcnt, vcnt, bal_sett_l + bal_sett_width/2 - 56 ,bal_sett_b + 15, "BALANCE") then
        vga_rgb <= x"FFFFFF" when fill_text(hcnt, vcnt, bal_sett_l + 150, bal_sett_b + 15, "BALANCE") else x"000000";
        
        


        
        
      --VOLUME BAR
      elsif in_rect(hcnt, vcnt, vol_l, vol_r, vol_b, vol_t) and 
          ((vcnt = vol_b) or (vcnt = vol_t) or (hcnt = vol_r) or (hcnt = vol_l)) then
        vga_rgb <= x"CCCCCC"; 
      elsif in_rect(hcnt, vcnt, vol_l, vol_r, vol_b, vol_t) and 
            (vcnt > (vol_b - (to_unsigned(51,10) * unsigned(volume_setting)))) then
        vga_rgb <= x"FFFFFF";
      
      
      
--      elsif in_rect(hcnt, vcnt, vol_l, vol_r, vol_b, vol_t) then
--        if (vcnt > (vol_b - (to_unsigned(51,10) * unsigned(volume_setting)))) then
--          vga_rgb <= x"FFFFFF";
--        else
--          vga_rgb <= x"000000";
--        end if;  
        
      --BALANCE BAR is 400 pixels wide(?)
--      elsif in_rect(hcnt, vcnt, bal_sett_l - 10, bal_sett_r + 10, bal_sett_b, bal_sett_t) then
--        if (hcnt > (bal_sett_l + (to_unsigned(bal_sett_width / 10,10) * (to_unsigned(10, 4) - unsigned(balance_setting)) - 10))) and 
--           (hcnt < (bal_sett_l + (to_unsigned(bal_sett_width / 10,10) * (to_unsigned(10, 4) - unsigned(balance_setting)) + 10))) then
--          vga_rgb <= x"FFFFFF";
--        else
--          vga_rgb <= x"000000";
--        end if;
      
      elsif in_rect(hcnt, vcnt, bal_sett_l, bal_sett_r, bal_sett_b, bal_sett_t) and 
          ((vcnt = bal_sett_b) or (vcnt = bal_sett_t) or (hcnt = bal_sett_r) or (hcnt = bal_sett_l)) then
        vga_rgb <= x"CCCCCC"; 
      elsif in_rect(hcnt, vcnt, bal_sett_l - 10, bal_sett_r + 10, bal_sett_b, bal_sett_t) and
           (hcnt > (bal_sett_l + (to_unsigned(bal_sett_width / 10,10) * (to_unsigned(10, 4) - unsigned(balance_setting)) - 10))) and 
           (hcnt < (bal_sett_l + (to_unsigned(bal_sett_width / 10,10) * (to_unsigned(10, 4) - unsigned(balance_setting)) + 10))) then
          vga_rgb <= x"FFFFFF";
      
      
      
      
      else -- background
        case bg_state is
            --when "000" => vga_rgb <= default_background;
            when "000" => vga_rgb <= star_field_bg;
            when "001" => vga_rgb <= random_lines_bg;
            when "010" => vga_rgb <= random(23 downto 0);
            when "011" => vga_rgb <= random_sample(23 downto 0);
            when "100" => vga_rgb <= cutoff_noise_bg;
            when "101" => vga_rgb <= star_field_bg;
            when others => vga_rgb <= default_background;
          end case;
        end if;
    end if;
  END PROCESS;
  

  magic: PROCESS(clk65M, reset_n) BEGIN
    if reset_n = '0' then
      random_sample <= (others => '0');
    elsif rising_edge(clk65M) then
      if vga_background_magic = '1' then
        random_sample <= random;
      end if;
    end if;
  END PROCESS;
  
  bg_sync_proc: PROCESS(clk65M, reset_n) BEGIN
    if reset_n = '0' then
      bg_state <= (others => '0');
    elsif rising_edge(clk65M) then
      if vga_next_background = '1' then
        bg_state <= bg_state + 1;
      end if;
    end if;
  END PROCESS;

  cutoff_bgr <= random(23 downto 16);
  cutoff_bgg <= random(15 downto 8);
  cutoff_bgb <= random(7 downto 0);
  cutoff_noise_bg <= random(23 downto 0) when (to_unsigned(0, 10) + unsigned(cutoff_bgr) + unsigned(cutoff_bgg) + unsigned(cutoff_bgb)) > 700 else
                     (others => '0');
  --Generate background with lines of specified color
  with vcnt(1 downto 0) select
    default_background <= std_logic_vector(hcnt(9 downto 2)) & x"0000"        when "00",
                          x"00" & std_logic_vector(hcnt(9 downto 2)) & x"00"  when "01",
                          x"0000" & std_logic_vector(hcnt(9 downto 2))        when "10",
                          x"FF00FF" when others;
  --Generate background with random lines
  with vcnt(1 downto 0) select
    random_lines_bg <= random_sample(63 downto 59)&"000" & random_sample(57 downto 53)&"000" & random_sample(52 downto 48)&"000" when "00",
                          random_sample(47 downto 43)&"000" & random_sample(42 downto 38)&"000" & random_sample(37 downto 33)&"000" when "01",
                          random_sample(32 downto 28)&"000" & random_sample(27 downto 23)&"000" & random_sample(22 downto 18)&"000" when "10",
                          random_sample(17 downto 13)&"000" & random_sample(12 downto 8 )&"000" & random_sample(7  downto 3 )&"000" when others;
     
     
  --Responsible for drawing stars
  star_field_proc: PROCESS(clk65M, reset_n) 
    variable draw_star : std_logic;
    variable star_color : std_logic_vector(23 downto 0);
    variable dist_center : unsigned(11 downto 0);
    constant screen_centerx : unsigned(11 downto 0) := to_unsigned(512, 12);
    constant screen_centery : unsigned(11 downto 0) := to_unsigned(384, 12);
  BEGIN
    if reset_n = '0' then
      draw_star := '0';


    elsif rising_edge(clk65M) then
      for i in star_field_mem'range loop
        --if hcnt = star_field_mem(i).x_pos and vcnt = star_field_mem(i).y_pos then
        if draw_star_bool(hcnt, vcnt, star_field_mem(i)) then
          draw_star := '1';
        end if;
        --if hcnt = star_field_mem(i).x_pos and vcnt = star_field_mem(i).y_pos then
--          draw_star := '1';
--        end if;
      end loop;
      if draw_star = '1' then
        --x"333333" -> x"AAAAAA" -> x"FFFFFF"
        --vcnt hcnt 386 512
        if hcnt > 512 then
          dist_center := (hcnt - screen_centerx);
        else 
          dist_center := (screen_centerx - hcnt);
        end if;
        if vcnt > 384 then
          dist_center := dist_center + (vcnt - screen_centery);
        else 
          dist_center := dist_center + (screen_centery - vcnt);
        end if;
        
        with to_integer(dist_center) select star_color :=
          x"111111" when 0 to 25,
          x"333333" when 26 to 50,
          x"555555" when 51 to 75 ,
          x"777777" when 76 to 100 ,
          x"999999" when 101 to 125 ,
          x"BBBBBB" when 126 to 150 ,
          x"DDDDDD" when 151 to 175 ,
          x"FFFFFF" when others;
        --star_field_bg <= x"FFFFFF";
        star_field_bg <= star_color;
        draw_star := '0';
      else
        star_field_bg <= x"000000";
      end if;
    end if;
  END PROCESS; 
  
  vsync_gen : PROCESS(clk65M,reset_n)
  variable old_vsync : std_logic;
  variable vsync : std_logic;
  BEGIN
    if rising_edge(clk65M) then
      vsync := '1' when (vcnt > 800) else '0';
      if(vsync = '1') and (old_vsync = '0') then
        vsync_op <= '1';
      else
        vsync_op <= '0'; 
      end if;
      old_vsync := vsync;
    end if;
  END PROCESS;  
  
  star_movement : PROCESS(clk65M) 
  variable new_posx : unsigned (10 downto 0);
  variable new_posy : unsigned (10 downto 0);
  BEGIN
    if reset_n = '0' then
      for i in star_field_mem'range loop
        star_field_mem(i).x_pos <= to_unsigned(1020-i, 11);
        star_field_mem(i).y_pos <= to_unsigned(30, 11);
        star_field_mem(i).x_vel <= to_signed(1, 4);
        star_field_mem(i).y_vel <= to_signed(1, 4);
      end loop;
    elsif rising_edge(clk65M) then
      if vsync_op = '1' then
        for i in star_field_mem'range loop
          -- if outside screen
          if (star_field_mem(i).x_pos > 1024) or (star_field_mem(i).y_pos > 768) then
          
            star_field_mem(i).x_vel <= signed(random((63-i) downto (60-i)));
            star_field_mem(i).y_vel <= signed(random((59-i) downto (56-i)));            
            star_field_mem(i).x_pos <= to_unsigned(1024/2, 11);
            star_field_mem(i).y_pos <= to_unsigned(768/2, 11);
          -- on screen
          else
            if(star_field_mem(i).x_vel = 0) and (star_field_mem(i).y_vel = 0) then
              star_field_mem(i).x_vel <= star_field_mem(i).x_vel +5;
              star_field_mem(i).y_vel <= star_field_mem(i).y_vel +5;
              
            --if star_field_mem(i).x_vel = 0 then
--              star_field_mem(i).x_vel <= star_field_mem(i).x_vel +5;
--            end if;
--            if star_field_mem(i).y_vel = 0 then
--              star_field_mem(i).y_vel <= star_field_mem(i).y_vel + 5;
            end if;
            new_posx := star_field_mem(i).x_pos + unsigned(resize(star_field_mem(i).x_vel, 11));
            new_posy := star_field_mem(i).y_pos + unsigned(resize(star_field_mem(i).y_vel, 11));
            star_field_mem(i).x_pos <= new_posx;
            star_field_mem(i).y_pos <= new_posy;
          end if;
        end loop;
      end if;
    end if;
  END PROCESS;
END ARCHITECTURE behav;
