; Note - pydiss package was originally used to provide basic dissassembly before further
;        manual annotations.


; Define addresses

NATIVE_ADDR		= &1900    	; address at which code will run
RELOAD_ADDR		= &1100		; address at which code will load

OFFSET			= RELOAD_ADDR - NATIVE_ADDR

; Define code altering constants
; ==============================
; Only one code altering constant is present.

; DISABLESCREENBLANK = TRUE / FALSE - Disables blanking of the pallet when the new level screen is drawn
;  = FALSE, generate original code (blank whilst generating new level screen),
;  = TRUE remove blanking code ans show level screen as it's being built.

DISABLESCREENBLANK = FALSE
                                

; Constants

event_start_of_vertical_sync            = 4
inkey_key_p                             = 200
osbyte_acknowledge_escape               = 126
osbyte_disable_event                    = 13
osbyte_inkey                            = 129
osbyte_read_adc_or_get_buffer_status    = 128
osbyte_read_write_escape_break_effect   = 200
osbyte_tape                             = 140

SCREEN_LINE_OFFSET = &280 ; Amount to add on mode 2 screen to move an entire line down the screen.

; Memory locations (Note zero page locations are suffixed by _zp in their names)

L0000                                                               = &0000
zp_mr_ee_cell_index                                                 = &0001 ; Mr Ee's cell, as returned by get_maze_cell_from_xy
incrementing_counter_during_level_starting_at_scenenumber_plus_2_zp = &0002
scene_number_zp_plus_2_zp                                           = &0003
number_of_continuous_cherries_consumed_zp                           = &0004

score_zp                                                            = &0005 ; 3 Bytes used to store BCD player score.

remaining_cherry_count_zp                                           = &0008
number_of_apples_on_screen_zp                                       = &0009
sound_on_off_flag_zp                                                = &000A
L000B                                                               = &000B
L000C                                                               = &000C
main_game_timer_counter_zp                                          = &000F
L0010                                                               = &0010
L0011                                                               = &0011
next_monster_release_timer_zp                                       = &0012
number_of_all_enemies_on_stack_zp                                   = &0013
remaining_monsters_to_spawn_minus_1_zp                              = &0014
scene_number_zp                                                     = &0015
extra_monster_status_zp                                             = &0016

; Length (X-axis) of next sprite to print, but offset by screen address so divide stored value by 4 
; and then add 2 to get the actual number in pixels (due to BPL used).
x_sprite_screen_offset_zp                                           = &0017 

; Length (Y-axis) + 1 of next sprite to print in pixels (note = +1 due to BEQ)
y_sprite_length_zp                                                  = &0018 

possible_temp_ball_x_coordinate_zp                                  = &0019
possible_temp_ball_y_coordinate_zp                                  = &001A

; ball state
;
; 00000000 = Ball with Mr EE (holding ball)
;
; 01xxx100 = Ball in flight (released and bouncing)
; 01xxx1xx = Ball in flight (nn is some sort of direction indicator)
;
; 11nnnnnn = Ball is exploding
;   C0 to E3 = Ball explosion (counting up) radius (or stage) of explosion.
;
; 01nnnnnn = Ball is imploding (coming back to Mr.Ee!)
;   A3 to 81 = Ball implosion (A3 to 81) (counting down).
; 
ball_state_zp                                 = &001B
L001C                                         = &001C
number_of_normal_monsters_remaining_minus_1   = &001D
number_of_active_ghosts                       = &001E
extra_bitmap                                  = &001F
mr_ee_x_coord                                 = &0020
mr_ee_y_coord                                 = &0021

; Mr Ee direction (also used as offset in sprite selection)
; 0 = right; 1 = left; 2 = up; 3 = down
zp_mr_ee_direction                                              = &0022
level_number_scene_mod_10                                       = &0023
lives_remaining_zp                                           = &0024
L0025                                                           = &0025
L0026                                                           = &0026

; Mr ee status... (plus 6502 instruction that tests)
; 0xxxxxxx = Mr Ee is not squished (by apple) (BPL)
; 1xxxxxxx = Mr Ee is being squished (by apple) (BMI)
; 0111111x = Mr Ee squishing is complete (hit the floor) (BPL)
; xxxxxxx0 = Mr Ee is alive (BEQ)
; xxxxxxx1 = Mr Ee has died (BNE)
mr_ee_status                                                    = &0027
strange_unused_score                                            = &0028  ; Used in the code but seems to do nothing(?).  Could be from a score feature that couldn't quite fit into memory and was removed.
zp_random_seed                                                  = &002A ; 5 bytes (&2A-&2E): 40-bit shift register used by get_random_number
keyboard_or_joystick_flag                                       = &002F
L0030                                                           = &0030
L0034                                                           = &0034
L0038                                                           = &0038
unknown_counter                                                 = &003C
L0061                                                           = &0061
zp_70_sound_channel                                             = &0070
zp_72_sound_amplitude                                           = &0072
zp_74_sound_pitch                                               = &0074
zp_76_sound_duration                                            = &0076
zp_78_sound_channel                                             = &0078
zp_7A_sound_amplitude                                           = &007A
zp_7C_sound_pitch                                               = &007C
zp_7E_sound_duration                                            = &007E
dest_screenaddr_zp                                              = &0080 ; 80-81 - destination screen address
zp_82                                                           = &0082
zp_83                                                           = &0083
zp_source_sprite_address                                        = &0084
source_spriteaddr_zp                                             = &0084 ; 84-85 - Source sprite address
L0086                                                           = &0086
L0087                                                           = &0087
L0088                                                           = &0088
zp_cherry_pairs_left                                            = &0088 ; Reuses &88 - print_cherry_group: cherry pairs still to draw (4 down to 1)
zp_89_possible_ball_x_coordinate                                = &0089
zp_8A_possible_ball_y_coordinate                                = &008A
L008B                                                           = &008B
L008C                                                           = &008C
zp_8f_screencalc_temp_store                                     = &008F

; Zero page &90 and &91 is used for a number of different purposes.
; When generating the next level they point to the level data.
; 2) xxx
zp_90_current_x_coord                                           = &0090
zp_apples_to_place                                              = &0090 ; Reuses &90 - position_fruit_in_maze: apples still to place (6 down to 1)
L0091                                                           = &0091
zp_cell_column                                                  = &0091 ; Reuses &91 - get_maze_cell_from_xy: column of the cell (0-11)
zp_apple_column                                                 = &0091 ; Reuses &91 - position_fruit_in_maze: column of the apple being placed
zp_apple_row_x2                                                 = &0091 ; Reuses &91 - position_fruit_in_maze: row*2 of the apple being placed

L0092                                                           = &0092
zp_cell_x_offset                                                = &0092 ; Reuses &92 - get_maze_cell_from_xy: X offset within the cell (0-9, 0 = aligned)
zp_apple_row_x16                                                = &0092 ; Reuses &92 - position_fruit_in_maze: row*16 of the apple being placed
zp_first_vertical_cherry_group                                  = &0092 ; Reuses &92 - position_fruit_in_maze: level data byte 26
zp_93_current_y_coord                                           = &0093
zp_cherry_column_x4                                             = &0093 ; Reuses &93 - position_fruit_in_maze: cherry group column*4
zp_cherry_row_x2                                                = &0093 ; Reuses &93 - position_fruit_in_maze: cherry group row*2
L0094                                                           = &0094
zp_cell_row_plus_1                                              = &0094 ; Reuses &94 - get_maze_cell_from_xy: row of the cell, counted from 1 (1-13)
zp_cherry_grid_index                                            = &0094 ; Reuses &94 - position_fruit_in_maze / print_cherry_group: realtime_maze_grid index of a cherry
L0095                                                           = &0095
zp_cell_y_offset                                                = &0095 ; Reuses &95 - get_maze_cell_from_xy: Y offset within the cell (0-17, 0 = aligned)
zp_96_current_status_1                                          = &0096
L0097                                                           = &0097
L0098                                                           = &0098
zp_99_current_status_2                                          = &0099
L00A0                                                           = &00A0
L00A1                                                           = &00A1
L00A2                                                           = &00A2
L00A3                                                           = &00A3
L00A4                                                           = &00A4
L00A5                                                           = &00A5
escape_key_pressed_flag                                         = &00FF

unknown_monster_data_2                                          = &0101
L03A9                                                           = &03A9
; realtime_maze_grid: one byte per maze cell, index row*16 + column (rows 0-12,
; columns 0-11).  Built by loop_possible_build_maze from the level data and then
; updated as cells are dug.
;   Bit 0  Cell is tunnel (set when built, or when the cell is dug)
;   Bit 1  Cell holds a cherry (set by print_cherry_group, cleared when eaten)
;   Bit 2  Open to the cell below
;   Bit 3  Open to the cell above
;   Bit 4  Open to the cell on the left
;   Bit 5  Open to the cell on the right
;   Bit 6  Not used
;   Bit 7  Cell holds an apple (set when the apples are placed)
; get_maze_cell_from_xy returns a row counted from 1, so code using that index
; reads the grid through realtime_maze_grid_offset_minus_16 (= grid - 16).
realtime_maze_grid_offset_minus_16                              = &0720
realtime_maze_grid                                              = &0730
monster_stack_x_coord                                           = &0880
monster_stack_y_coord                                           = &0890
unknown_monster_data_1                                          = &08A0
L08A9                                                           = &08A9
apple_x_coordinate                                              = &08AF
L08B0                                                           = &08B0
L0CA9                                                           = &0CA9
sub_C3000                                                       = &3000
screen_memory_30F1                                              = &30F1
screen_memory_35F2                                              = &35F2
screen_memory_35F3                                              = &35F3
screen_memory_35F4                                              = &35F4
screen_memory_35F5                                              = &35F5
screen_memory_35F6                                              = &35F6
start_of_game_sprites_area                                      = &3618
data_to_relocate_3D00                                           = &3D00
data_to_relocate_3E00                                           = &3E00
data_to_relocate_3F00                                           = &3F00
data_to_relocate_4000                                           = &4000
data_to_relocate_4100                                           = &4100
data_to_relocate_4200                                           = &4200
L801B                                                           = &801B
L90E6                                                           = &90E6
LA1E6                                                           = &A1E6
LA2E6                                                           = &A2E6
user_via_t1c_l                                                  = &FE64
user_via_t1c_h                                                  = &FE65
user_via_t1l_l                                                  = &FE66
user_via_t1l_h                                                  = &FE67
user_via_acr                                                    = &FE6B
user_via_ifr                                                    = &FE6D
osnewl                                                          = &FFE7
oswrch                                                          = &FFEE
osword                                                          = &FFF1
osbyte                                                          = &FFF4


    ORG &0C00

.main_code_begin
; &C00 is normally used to store character data (e.g. definitions of VDU 224 to 255)
; In this case only the first 32 bytes are used for this, and defined the four types
; of brick which are plotted as the maze background.  The rest are used for other
; parts of data for the game.
    EQUB &C3, &66, &3C, &18, &3C, &66, &C3, &81   ; VDU 224 - Level block 1 - X
    EQUB &0F, &1E, &3C, &78, &F0, &E1, &C3, &87   ; VDU 225 - Level block 2 - Slide
    EQUB &00, &7E, &7E, &7E, &00, &E7, &E7, &E7   ; VDU 226 - Level block 3 - Brick
    EQUB &60, &F0, &F9, &FF, &9F, &0F, &06, &00   ; VDU 227 - Level block 4 - Wavey

.scene_and_score_zero_string_data
    EQUB &01, &0E, &1F, &30, &01, &05, &1F, &45   ; ...0...E
    EQUB &4E, &45, &43, &53, &00, &0D, &1F, &02   ; NECS....
    EQUB &11
    EQUB &04

; ***************************************************************************************
; Level data - 10 levels of 34 (&22) bytes.  The level used for a scene is
; (scene number MOD 10), so scene 10 uses the first table, scene 1 the second,
; and from scene 11 onwards the levels repeat.  Read by begin_next_level and
; position_fruit_in_maze.  Run tools/levels.py to see the levels as pictures.
;
;   Bytes 0-25   Maze: 13 rows of 2 bytes.  The top 12 bits of each row are the
;                12 columns, left to right.  Set = tunnel, clear = brick.
;                Cell (col,row) is realtime_maze_grid index row*16+col.  The
;                central base is cell (5,6), index &65, and is always cleared.
;                Mr Ee starts in cell (5,12).
;   Byte  26     Cherry groups at data index >= this value are drawn vertically
;                (2 wide x 4 high), the others horizontally (4 wide x 2 high).
;   Bytes 27-31  5 groups of 8 cherries (40 = &28 in total).  High nibble =
;                column, low nibble = row of the top left cherry.
;   Byte  32     Brick colours, each stored as physical colour EOR 7.  High
;                nibble -> logical colour 12 (foreground), low nibble ->
;                logical colour 8 (background).
;   Byte  33     Brick character: &E0-&E3 = VDU 224-227, defined above.
;
; In the maze maps below # = brick and . = tunnel.

.start_of_level_data

; Level 0 - used for scenes 10, 20, 30, ...
.scene_10_level_data
    EQUB &3F, &C0                                 ; Row 0   ##........##
    EQUB &60, &60                                 ; Row 1   #..######..#
    EQUB &F0, &30                                 ; Row 2   ....######..
    EQUB &98, &10                                 ; Row 3   .##..######.
    EQUB &8C, &10                                 ; Row 4   .###..#####.
    EQUB &84, &10                                 ; Row 5   .####.#####.
    EQUB &84, &10                                 ; Row 6   .####.#####.
    EQUB &86, &10                                 ; Row 7   .####..####.
    EQUB &83, &10                                 ; Row 8   .#####..###.
    EQUB &81, &90                                 ; Row 9   .######..##.
    EQUB &C0, &F0                                 ; Row 10  ..######....
    EQUB &60, &60                                 ; Row 11  #..######..#
    EQUB &3F, &C0                                 ; Row 12  ##........##
    EQUB &1F                                      ; Groups from data index 31 (&1F) are vertical
    EQUB &15, &73, &18, &4A, &96                  ; Cherry groups col,row: 1,5 H  7,3 H  1,8 H  4,10 H  9,6 V
    EQUB &10                                      ; Brick colours: foreground cyan, background white
    EQUB &E2                                      ; Brick character: VDU 226 (Brick)

; Level 1 - used for scenes 1, 11, 21, ...
.scene_1_level_data
    EQUB &0F, &C0                                 ; Row 0   ####......##
    EQUB &04, &60                                 ; Row 1   #####.###..#
    EQUB &04, &30                                 ; Row 2   #####.####..
    EQUB &04, &10                                 ; Row 3   #####.#####.
    EQUB &04, &10                                 ; Row 4   #####.#####.
    EQUB &04, &10                                 ; Row 5   #####.#####.
    EQUB &04, &10                                 ; Row 6   #####.#####.
    EQUB &04, &10                                 ; Row 7   #####.#####.
    EQUB &04, &10                                 ; Row 8   #####.#####.
    EQUB &04, &10                                 ; Row 9   #####.#####.
    EQUB &E4, &30                                 ; Row 10  ...##.####..
    EQUB &A4, &60                                 ; Row 11  .#.##.###..#
    EQUB &FF, &C0                                 ; Row 12  ..........##
    EQUB &1D                                      ; Groups from data index 29 (&1D) are vertical
    EQUB &62, &08, &01, &33, &86                  ; Cherry groups col,row: 6,2 H  0,8 H  0,1 V  3,3 V  8,6 V
    EQUB &15                                      ; Brick colours: foreground cyan, background green
    EQUB &E2                                      ; Brick character: VDU 226 (Brick)

; Level 2 - used for scenes 2, 12, 22, ...
.scene_2_level_data
    EQUB &3F, &C0                                 ; Row 0   ##........##
    EQUB &60, &60                                 ; Row 1   #..######..#
    EQUB &C0, &30                                 ; Row 2   ..########..
    EQUB &80, &10                                 ; Row 3   .##########.
    EQUB &00, &10                                 ; Row 4   ###########.
    EQUB &00, &10                                 ; Row 5   ###########.
    EQUB &04, &30                                 ; Row 6   #####.####..
    EQUB &07, &E0                                 ; Row 7   #####......#
    EQUB &1C, &00                                 ; Row 8   ###...######
    EQUB &70, &00                                 ; Row 9   #...########
    EQUB &C0, &00                                 ; Row 10  ..##########
    EQUB &80, &00                                 ; Row 11  .###########
    EQUB &FF, &F0                                 ; Row 12  ............
    EQUB &1D                                      ; Groups from data index 29 (&1D) are vertical
    EQUB &22, &49, &83, &05, &A8                  ; Cherry groups col,row: 2,2 H  4,9 H  8,3 V  0,5 V  10,8 V
    EQUB &13                                      ; Brick colours: foreground cyan, background blue
    EQUB &E1                                      ; Brick character: VDU 225 (Slide)

; Level 3 - used for scenes 3, 13, 23, ...
.scene_3_level_data
    EQUB &3F, &C0                                 ; Row 0   ##........##
    EQUB &60, &60                                 ; Row 1   #..######..#
    EQUB &C0, &30                                 ; Row 2   ..########..
    EQUB &80, &10                                 ; Row 3   .##########.
    EQUB &00, &10                                 ; Row 4   ###########.
    EQUB &00, &10                                 ; Row 5   ###########.
    EQUB &04, &30                                 ; Row 6   #####.####..
    EQUB &0F, &E0                                 ; Row 7   ####.......#
    EQUB &00, &30                                 ; Row 8   ##########..
    EQUB &00, &10                                 ; Row 9   ###########.
    EQUB &80, &10                                 ; Row 10  .##########.
    EQUB &C0, &30                                 ; Row 11  ..########..
    EQUB &7F, &E0                                 ; Row 12  #..........#
    EQUB &1D                                      ; Groups from data index 29 (&1D) are vertical
    EQUB &33, &79, &04, &83, &38                  ; Cherry groups col,row: 3,3 H  7,9 H  0,4 V  8,3 V  3,8 V
    EQUB &21                                      ; Brick colours: foreground magenta, background cyan
    EQUB &E0                                      ; Brick character: VDU 224 (X)

; Level 4 - used for scenes 4, 14, 24, ...
.scene_4_level_data
    EQUB &0F, &C0                                 ; Row 0   ####......##
    EQUB &08, &40                                 ; Row 1   ####.####.##
    EQUB &08, &40                                 ; Row 2   ####.####.##
    EQUB &18, &40                                 ; Row 3   ###..####.##
    EQUB &10, &40                                 ; Row 4   ###.#####.##
    EQUB &30, &40                                 ; Row 5   ##..#####.##
    EQUB &24, &40                                 ; Row 6   ##.##.###.##
    EQUB &3C, &40                                 ; Row 7   ##....###.##
    EQUB &E0, &40                                 ; Row 8   ...######.##
    EQUB &80, &40                                 ; Row 9   .########.##
    EQUB &FF, &F0                                 ; Row 10  ............
    EQUB &00, &40                                 ; Row 11  #########.##
    EQUB &07, &C0                                 ; Row 12  #####.....##
    EQUB &1D                                      ; Groups from data index 29 (&1D) are vertical
    EQUB &01, &1B, &04, &74, &A2                  ; Cherry groups col,row: 0,1 H  1,11 H  0,4 V  7,4 V  10,2 V
    EQUB &42                                      ; Brick colours: foreground yellow, background magenta
    EQUB &E0                                      ; Brick character: VDU 224 (X)

; Level 5 - used for scenes 5, 15, 25, ...
.scene_5_level_data
    EQUB &FF, &F0                                 ; Row 0   ............
    EQUB &80, &00                                 ; Row 1   .###########
    EQUB &80, &00                                 ; Row 2   .###########
    EQUB &80, &00                                 ; Row 3   .###########
    EQUB &80, &00                                 ; Row 4   .###########
    EQUB &FF, &E0                                 ; Row 5   ...........#
    EQUB &0E, &30                                 ; Row 6   ####...###..
    EQUB &0E, &10                                 ; Row 7   ####...####.
    EQUB &00, &10                                 ; Row 8   ###########.
    EQUB &00, &10                                 ; Row 9   ###########.
    EQUB &80, &10                                 ; Row 10  .##########.
    EQUB &C0, &30                                 ; Row 11  ..########..
    EQUB &7F, &E0                                 ; Row 12  #..........#
    EQUB &1E                                      ; Groups from data index 30 (&1E) are vertical
    EQUB &22, &83, &49, &17, &97                  ; Cherry groups col,row: 2,2 H  8,3 H  4,9 H  1,7 V  9,7 V
    EQUB &14                                      ; Brick colours: foreground cyan, background yellow
    EQUB &E0                                      ; Brick character: VDU 224 (X)

; Level 6 - used for scenes 6, 16, 26, ...
.scene_6_level_data
    EQUB &3F, &F0                                 ; Row 0   ##..........
    EQUB &60, &00                                 ; Row 1   #..#########
    EQUB &C0, &00                                 ; Row 2   ..##########
    EQUB &80, &00                                 ; Row 3   .###########
    EQUB &80, &00                                 ; Row 4   .###########
    EQUB &80, &00                                 ; Row 5   .###########
    EQUB &84, &00                                 ; Row 6   .####.######
    EQUB &FF, &E0                                 ; Row 7   ...........#
    EQUB &80, &30                                 ; Row 8   .#########..
    EQUB &80, &10                                 ; Row 9   .##########.
    EQUB &80, &10                                 ; Row 10  .##########.
    EQUB &C0, &30                                 ; Row 11  ..########..
    EQUB &7F, &E0                                 ; Row 12  #..........#
    EQUB &1E                                      ; Groups from data index 30 (&1E) are vertical
    EQUB &53, &19, &6A, &23, &A3                  ; Cherry groups col,row: 5,3 H  1,9 H  6,10 H  2,3 V  10,3 V
    EQUB &21                                      ; Brick colours: foreground magenta, background cyan
    EQUB &E0                                      ; Brick character: VDU 224 (X)

; Level 7 - used for scenes 7, 17, 27, ...
.scene_7_level_data
    EQUB &FF, &F0                                 ; Row 0   ............
    EQUB &80, &10                                 ; Row 1   .##########.
    EQUB &00, &30                                 ; Row 2   ##########..
    EQUB &00, &60                                 ; Row 3   #########..#
    EQUB &00, &C0                                 ; Row 4   ########..##
    EQUB &01, &80                                 ; Row 5   #######..###
    EQUB &07, &00                                 ; Row 6   #####...####
    EQUB &06, &00                                 ; Row 7   #####..#####
    EQUB &04, &00                                 ; Row 8   #####.######
    EQUB &04, &00                                 ; Row 9   #####.######
    EQUB &04, &00                                 ; Row 10  #####.######
    EQUB &04, &00                                 ; Row 11  #####.######
    EQUB &04, &00                                 ; Row 12  #####.######
    EQUB &1D                                      ; Groups from data index 29 (&1D) are vertical
    EQUB &43, &08, &12, &78, &A5                  ; Cherry groups col,row: 4,3 H  0,8 H  1,2 V  7,8 V  10,5 V
    EQUB &24                                      ; Brick colours: foreground magenta, background yellow
    EQUB &E3                                      ; Brick character: VDU 227 (Wavey)

; Level 8 - used for scenes 8, 18, 28, ...
.scene_8_level_data
    EQUB &3F, &C0                                 ; Row 0   ##........##
    EQUB &60, &60                                 ; Row 1   #..######..#
    EQUB &C0, &30                                 ; Row 2   ..########..
    EQUB &80, &10                                 ; Row 3   .##########.
    EQUB &80, &10                                 ; Row 4   .##########.
    EQUB &C0, &30                                 ; Row 5   ..########..
    EQUB &64, &60                                 ; Row 6   #..##.###..#
    EQUB &3F, &C0                                 ; Row 7   ##........##
    EQUB &E0, &70                                 ; Row 8   ...######...
    EQUB &80, &10                                 ; Row 9   .##########.
    EQUB &80, &10                                 ; Row 10  .##########.
    EQUB &C0, &30                                 ; Row 11  ..########..
    EQUB &7F, &E0                                 ; Row 12  #..........#
    EQUB &1D                                      ; Groups from data index 29 (&1D) are vertical
    EQUB &19, &6A, &22, &52, &82                  ; Cherry groups col,row: 1,9 H  6,10 H  2,2 V  5,2 V  8,2 V
    EQUB &51                                      ; Brick colours: foreground green, background cyan
    EQUB &E3                                      ; Brick character: VDU 227 (Wavey)

; Level 9 - used for scenes 9, 19, 29, ...
.scene_9_level_data
    EQUB &3F, &C0                                 ; Row 0   ##........##
    EQUB &60, &60                                 ; Row 1   #..######..#
    EQUB &C0, &30                                 ; Row 2   ..########..
    EQUB &80, &10                                 ; Row 3   .##########.
    EQUB &80, &10                                 ; Row 4   .##########.
    EQUB &80, &10                                 ; Row 5   .##########.
    EQUB &C4, &10                                 ; Row 6   ..###.#####.
    EQUB &7F, &F0                                 ; Row 7   #...........
    EQUB &00, &10                                 ; Row 8   ###########.
    EQUB &00, &10                                 ; Row 9   ###########.
    EQUB &00, &30                                 ; Row 10  ##########..
    EQUB &00, &60                                 ; Row 11  #########..#
    EQUB &FF, &C0                                 ; Row 12  ..........##
    EQUB &1E                                      ; Groups from data index 30 (&1E) are vertical
    EQUB &52, &75, &69, &23, &08                  ; Cherry groups col,row: 5,2 H  7,5 H  6,9 H  2,3 V  0,8 V
    EQUB &14                                      ; Brick colours: foreground cyan, background yellow
    EQUB &E3                                      ; Brick character: VDU 227 (Wavey)

; VDU string for PLOT4, which moves the graphics cursor to the next line in on
; order to allor the blocks that make up the screen to be plotted.
; VDU sequence is backwards (as index X is decremented in the plotting loop).
.plot_4_x_y_movement_string
    EQUB 0
    EQUB 0
    EQUB 0
    EQUB 144
    EQUB 4
    EQUB 25

; Following probably isn't used.
    EQUB &10,   0, &F4
    EQUB &FF,   2,   0,   1,   0

.begin_new_game
    JSR restore_sprite_xy_length_offset_to_default_x18_x10;
    LDX #2
    STX lives_remaining_zp
    STX scene_number_zp_plus_2_zp
    DEX
    DEX
    STX scene_number_zp                           ; Initialise player score to 0
    STX score_zp
    STX score_zp+1
    STX score_zp+2
    STX strange_unused_score                      ; Unknown unused score? stored to 0
    STX strange_unused_score+1
    STX extra_monster_status_zp
    STX extra_bitmap
    LDA #5
    STA L0011

.begin_next_level
    LDA scene_number_zp
    SED
    CLC
    ADC #1
    CLD
    STA scene_number_zp
    AND #&0F
    STA level_number_scene_mod_10
    INC scene_number_zp_plus_2_zp
    LDA scene_number_zp_plus_2_zp
    STA incrementing_counter_during_level_starting_at_scenenumber_plus_2_zp;
    LDA scene_number_zp
    CMP #5
    BCC skip_to_0DCF
    LSR A
    BCC skip_to_0DD8

.skip_to_0DCF
    LDA L0011
    SED
    CLC
    ADC #5
    CLD
    STA L0011

.skip_to_0DD8
    LDA #5
    LDX scene_number_zp
    CPX #3
    BCC skip_to_0DE2
    LDA #7

.skip_to_0DE2
    STA remaining_monsters_to_spawn_minus_1_zp
    STA number_of_normal_monsters_remaining_minus_1;
    LDA #&28
    STA remaining_cherry_count_zp
    LDX #&1C


.loop_initial_screen_setup_mode2_gcol
    LDA initial_screen_setup_vdus,X
    JSR oswrch                                    ; Write character
    DEX
    BNE loop_initial_screen_setup_mode2_gcol
    STX L0091                                     ; &91 = 0
    LDA level_number_scene_mod_10                 ; The following finds the level data.
    ASL A                                         ; = level data = ((scene number MOD 10) * 16 ) + scene number MOD 10) * 2 + ??? 
    ASL A
    ASL A
    ASL A
    ADC level_number_scene_mod_10
    ASL A
    ROL L0091
    ADC # start_of_level_data MOD 256             ; Add start of level data address to offset and store in zp 90/91
    STA zp_90_current_x_coord
    LDA L0091
    ADC # start_of_level_data DIV 256
    STA L0091
    LDA #&F7                                      ; logical color 15 (flash white/black) -> 7 EOR 7 = Actual color 0 (Black)

.loop_until_all_pallet_colours_are_set_to_black

IF DISABLESCREENBLANK
; DemRepOfDave - Alternate build - Don't blank during screen update (to see how it is built and what code builds it).
    NOP
    NOP
    NOP
ELSE
; DemRepOfDave - Original game code
    STA &FE21                                      ; BBC video ula palette
ENDIF

    SEC
    SBC #&10                                      ; subtract 1 from logical color, set this to actual color 0 (Black)
    BCS loop_until_all_pallet_colours_are_set_to_black;
    LDA #&10                                      ; VDU 16 (CLG - clear graphics area)
    JSR oswrch                                    ; Write character 16
    LDY #&20  
    LDA (zp_90_current_x_coord),Y                 ; Get brick pallet for level
    LSR A
    LSR A
    LSR A
    LSR A
    ORA #&C0
    STA game_pallet_brick_color_foreground        ; Set correct foreground brick for level (Logical color 12)
    LDA (zp_90_current_x_coord),Y
    AND #&0F
    ORA #&80
    STA game_pallet_brick_color_background        ; Set correct backgound brick for level (Logical color 8)
    INY
    LDA #&1E
    STA dest_screenaddr_zp
    LDA #3
    STA plot_4_x_y_movement_string
    LDA #&B0
    STA plot_4_x_y_movement_string + 1

.perform_vdu_25_plot_a_x_y
    LDX #5

.loop_plot
    LDA plot_4_x_y_movement_string,X
    JSR oswrch                                    ; Write character
    DEX
    BPL loop_plot
    LDX #&10
    LDA (zp_90_current_x_coord),Y

.loop_until_brick_line_is_plotted
    JSR oswrch                                    ; Write character
    DEX
    BNE loop_until_brick_line_is_plotted
    LDA plot_4_x_y_movement_string + 1
    SEC
    SBC #&20
    STA plot_4_x_y_movement_string + 1
    BCS skip_to_0E63
    DEC plot_4_x_y_movement_string

.skip_to_0E63
    DEC dest_screenaddr_zp
    BNE perform_vdu_25_plot_a_x_y
    LDA #&48
    STA dest_screenaddr_zp
    LDA #&35
    STA dest_screenaddr_zp+1
    LDA #3
    STA zp_82
    LDA #0
    STA zp_83
    STA L0092
    LDA #&80
    STA source_spriteaddr_zp

; The following is called to build out the empty blocks on the brick map, performing
; the calculations for smoothing between the adjacent blocks.  This is called for each
; block left to right and top down.  At entry 0x92 contains the YX coordinates (Y top
; nibble from 1-x dec. X bottom nibble 0-11) This is the next block to work on.
; &1B7D referenced 1 time by &0FE7

.loop_possible_build_maze
    LDX L0092
    LDA #0
    STA realtime_maze_grid,X
    LDY zp_83
    LDA (zp_90_current_x_coord),Y
    AND source_spriteaddr_zp
    BNE skip_to_0E8F
    JMP skip_to_0FA0

.skip_to_0E8F
    LDA #&FF
    CPX #&65
    BNE skip_to_0E97
    LDA #0

.skip_to_0E97
    LDX #&77

.loop_C0E99
    STA possible_current_tunnel_brick_map,X
    DEX
    BPL loop_C0E99
    TAX
    BEQ skip_to_0EC6
    LDX #&0D

.loop_C0EA4
    JSR sub_C0B84
    CPX #&6D
    BNE loop_C0EA4
    DEC L063D
    DEC L0640
    DEC L0697
    DEC L069A
    LDA #&AA
    STA L0643
    STA L0691
    LSR A
    STA L0646
    STA L0694

.skip_to_0EC6
    LDA #0
    STA source_spriteaddr_zp + 1
    LDY zp_83
    DEY
    DEY
    BMI skip_to_0EE3
    LDA (zp_90_current_x_coord),Y
    AND source_spriteaddr_zp
    BEQ skip_to_0EE3
    INC source_spriteaddr_zp + 1
    INC source_spriteaddr_zp + 1
    LDX #1

.loop_C0EDC
    JSR sub_C0B84
    CPX #&19
    BNE loop_C0EDC

.skip_to_0EE3
    LDY zp_83
    INY
    INY
    CPY #&1A
    BCS skip_to_0EFC
    LDA (zp_90_current_x_coord),Y
    AND source_spriteaddr_zp
    BEQ skip_to_0EFC
    INC source_spriteaddr_zp + 1
    LDX #&61

.loop_C0EF5
    JSR sub_C0B84
    CPX #&79
    BNE loop_C0EF5

.skip_to_0EFC
    LDY zp_83
    LDA source_spriteaddr_zp
    LSR A
    BCC skip_to_0F05
    ROR A
    INY

.skip_to_0F05
    AND (zp_90_current_x_coord),Y
    BEQ skip_to_0F26
    LDX #&0E

.loop_C0F0B
    JSR sub_C0B84
    CPX #&6E
    BNE loop_C0F0B
    LDX #&55
    LDA source_spriteaddr_zp + 1
    ORA #8
    STA source_spriteaddr_zp + 1
    LSR A
    BCC skip_to_0F20
    STX L06A1

.skip_to_0F20
    LSR A
    BCC skip_to_0F26
    STX L063B

.skip_to_0F26
    LDY zp_83
    LDA source_spriteaddr_zp
    ASL A
    BCC skip_to_0F31
    ROL A
    DEY
    BMI skip_to_0F52

.skip_to_0F31
    AND (zp_90_current_x_coord),Y
    BEQ skip_to_0F52
    LDX #&0C

.loop_C0F37
    JSR sub_C0B84
    CPX #&6C
    BNE loop_C0F37
    LDX #&AA
    LDA source_spriteaddr_zp + 1
    ORA #4
    STA source_spriteaddr_zp + 1
    LSR A
    BCC skip_to_0F4C
    STX L069C

.skip_to_0F4C
    LSR A
    BCC skip_to_0F52
    STX L0636

.skip_to_0F52
    LDX L0092
    ASL source_spriteaddr_zp + 1
    ASL source_spriteaddr_zp + 1
    INC source_spriteaddr_zp + 1
    LDA source_spriteaddr_zp + 1
    STA realtime_maze_grid,X
    LDA dest_screenaddr_zp
    STA L0088
    LDA dest_screenaddr_zp + 1
    STA zp_89_possible_ball_x_coordinate
    LDX #0
    LDY zp_82
    LDA #&14
    STA source_spriteaddr_zp + 1

.skip_to_0F6F
    LDA #6
    STA L0086

.loop_until_empty_space_is_plotted
    LDA possible_current_tunnel_brick_map,X
    AND (L0088),Y
    STA (L0088),Y
    INX
    TYA
    CLC
    ADC #8
    TAY
    DEC L0086
    BNE loop_until_empty_space_is_plotted
    TYA
    SEC
    SBC #&2F
    TAY
    CPY #8
    BNE skip_to_0F9C
    LDY #0
    LDA L0088
    CLC
    ADC # SCREEN_LINE_OFFSET MOD 256
    STA L0088
    LDA zp_89_possible_ball_x_coordinate
    ADC # SCREEN_LINE_OFFSET DIV 256
    STA zp_89_possible_ball_x_coordinate

.skip_to_0F9C
    DEC source_spriteaddr_zp + 1
    BNE skip_to_0F6F

.skip_to_0FA0
    INC L0092
    LDA dest_screenaddr_zp
    CLC
    ADC #&28
    STA dest_screenaddr_zp
    BCC skip_to_0FAD
    INC dest_screenaddr_zp + 1

.skip_to_0FAD
    LSR source_spriteaddr_zp
    BCC skip_to_0FB5
    ROR source_spriteaddr_zp
    INC zp_83

.skip_to_0FB5
    LDA L0092
    AND #&0F
    CMP #&0C
    BNE skip_end_of_maze_line
    LDA L0092
    CLC
    ADC #4
    STA L0092
    INC zp_83
    LDA #&80
    STA source_spriteaddr_zp
    LDA dest_screenaddr_zp
    CLC
    ADC #&20
    STA dest_screenaddr_zp
    LDA dest_screenaddr_zp + 1
    ADC #3
    STA dest_screenaddr_zp + 1
    LDY zp_82
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_increment_y_pos_and_recalc_screen_addr
    STY zp_82
    LDY zp_83
    CPY #&1A
    BEQ position_fruit_in_maze

.skip_end_of_maze_line
    JMP loop_possible_build_maze

; ***************************************************************************************
; Draws the level's 5 cherry groups, then carries on to set up the apples.
;
; On Entry:
;     Y: 26 (&1A), the index of level data byte 26
;     &90-&91: Address of the level data
.position_fruit_in_maze
    LDA (zp_90_current_x_coord),Y                 ; Level byte 26: index of the first vertical cherry group
    STA zp_first_vertical_cherry_group

.loop_draw_next_cherry_group
    INY                                           ; Next cherry group byte (data index 27-31)
    TYA
    PHA                                           ; Save the data index
    LDA (zp_90_current_x_coord),Y                 ; Group byte: high nibble = column, low nibble = row
    PHA
    AND #&F0
    LSR A
    LSR A
    STA zp_cherry_column_x4                       ; column*4
    LSR A
    LSR A
    STA zp_cherry_grid_index                      ; column
    ADC zp_cherry_column_x4                       ; column*5
    ADC #&0A
    TAX                                           ; X = column*5 + 10 = sprite X coordinate
    PLA
    AND #&0F
    ASL A
    STA zp_cherry_row_x2                          ; row*2
    ASL A
    ASL A
    ASL A                                         ; row*16
    ORA zp_cherry_grid_index
    STA zp_cherry_grid_index                      ; Grid index = row*16 + column
    LDA zp_cherry_row_x2
    ASL A
    ASL A
    ASL A
    ADC zp_cherry_row_x2                          ; row*18
    ADC #&15                                      ; row*18 + 21 = sprite Y coordinate
    CPY zp_first_vertical_cherry_group            ; Carry set (vertical group) if index >= level byte 26
    TAY                                           ; Y = sprite Y coordinate
    JSR print_cherry_group
    PLA
    TAY                                           ; Restore the data index
    CPY #&1F
    BNE loop_draw_next_cherry_group               ; Until all 5 groups (data index 27-31) are drawn
    JSR sub_C1A6C
    JSR sub_C26E8
; Place the 6 apples at random.  An apple goes in a cell in columns 1-10 and rows
; 0-10 that is brick with no cherry or apple, and has brick below it.
    LDA #6
    STA number_of_apples_on_screen_zp
    STA zp_apples_to_place

.skip_to_1031
    JSR get_random_number

.loop_C1034
    SEC
    SBC #&0A
    BCS loop_C1034
    ADC #&0B                                      ; Column = (random MOD 10) + 1, 1-10
    PHA
    STA zp_apple_column
    ASL A
    ASL A
    ADC zp_apple_column                           ; column*5
    ADC #&0A
    ASL A                                         ; X = (column*5 + 10)*2
    LDY zp_apples_to_place
    STA apple_x_coordinate,Y
    TAX
    LDA #0
    STA apple_status_data_minus_1,Y
    JSR get_random_number

.loop_C1053
    SEC
    SBC #&0B
    BCS loop_C1053
    ADC #&0B                                      ; Row = random MOD 11, 0-10
    ASL A
    STA zp_apple_row_x2                           ; row*2
    ASL A
    ASL A
    ASL A
    STA zp_apple_row_x16                          ; row*16
    PLA
    ORA zp_apple_row_x16
    TAY                                           ; Y = grid index, row*16 + column
    LDA realtime_maze_grid+16,Y
    LSR A
    BCS skip_to_1031                              ; Try again if the cell below is tunnel
    LDA realtime_maze_grid,Y
    BNE skip_to_1031                              ; Try again unless brick with no cherry or apple
    ORA #&80
    STA realtime_maze_grid,Y                      ; Bit 7: cell holds an apple
    LDA zp_apple_row_x2
    ASL A
    ASL A
    ASL A
    ADC zp_apple_row_x2                           ; row*18
    ADC #&15                                      ; Y = row*18 + 21
    LDY zp_apples_to_place
    STA game_pallet_data_4_or_apple_y_coord_minus_1,Y
    TAY
    JSR write_apple_to_screen_uncorrected
    DEC zp_apples_to_place
    BNE skip_to_1031                              ; Until all 6 apples are placed

.initial_write_of_central_base_to_screen
    LDA #7
    JSR write_sprite_at_central_base
    LDX #3
    LDA #0

; &1D95 referenced 1 time by &1098
.loop_decrement_three_unknown_counters
    STA unknown_counter,X
    DEX
    BPL loop_decrement_three_unknown_counters
    TXS
    STA L001C
    STA ball_state_zp
    STA next_monster_release_timer_zp
    STA number_of_all_enemies_on_stack_zp
    STA zp_mr_ee_direction
    STA mr_ee_status
    LDX #&10

; &1DA9 referenced 1 time by &10B4
.loop_possible_reset_game_pallete
    LDA game_pallet_data-1,X
    STA &FE21                                      ; BBC video ula palette
    STX L000C
    STX L000B
    DEX
    BNE loop_possible_reset_game_pallete
; set ACR register to 01000000 = 01 Continuous Interupts, PB7 disabled + 0 = Timed
; Interrupt + 000 Shift Control Register Disabled + 00 (PA/PB Latch Disabled)
    LDA #&40 ; '@'
    STA user_via_acr
    LDA #&90
    STA user_via_t1l_l
    STA user_via_t1l_h
    STA user_via_t1c_h
    LDA #&19
    JSR delay_routine
    LDX #&46 ; 'F'
    STX mr_ee_x_coord
    LDY #&ED
    STY mr_ee_y_coord
    JSR sub_plot_mr_ee_on_screen

; &1DD6 referenced 1 time by &112D
.main_game_action_loop
    JSR sub_called_by_main_game_loop_1
    JSR sub_update_and_squishing_monsters_on_screen
    LDA main_game_timer_counter_zp
    LSR A
    BCC skip_over_some_sprite_plotting
    JSR sub_update_and_squishing_monsters_on_screen ; every other main loop tick we perform one extra squishing, which means players/monsters below may not be able to escape being squished

; &1DE4 referenced 1 time by &10DF
.skip_over_some_sprite_plotting
    JSR run_music_and_pause_waiting_for_timer_interrupt_900
    LDA remaining_monsters_to_spawn_minus_1_zp
    CMP #&FD
    BNE possible_all_ghosts_killed
    LDA main_game_timer_counter_zp
    AND #3
    BEQ skip_over_all_ghosts_killed_check

; &1DF3 referenced 1 time by &10EB
.possible_all_ghosts_killed
    LDA scene_number_zp
    CMP #8
    BCC C1102
    LDA main_game_timer_counter_zp
    AND #7
    BNE C1102

; &1DFF referenced 1 time by &10F1
.skip_over_all_ghosts_killed_check
    JSR sub_C1FDC

; &1E02 referenced 2 times by &10F7, &10FD
.C1102
    LDY zp_mr_ee_cell_index
    LDA realtime_maze_grid_offset_minus_16,Y      ; Is Mr Ee's cell tunnel?
    LSR A
    BCS C1115
    LDA main_game_timer_counter_zp
    AND #7
    CMP #4
    BNE C1115
    JSR sub_C1FDC

; &1E15 referenced 2 times by &1108, &1110
.C1115
    LDA mr_ee_status
    BEQ mr_ee_is_still_alive
    LDA #0
    JSR flush_all_sound_channels
    JMP loop_keep_plotting_animations_post_event

; &1E21 referenced 1 time by &1117
.mr_ee_is_still_alive
    LDA remaining_cherry_count_zp
    BEQ game_event_detected
    LDA number_of_normal_monsters_remaining_minus_1
    BMI game_event_detected
    LDA extra_bitmap
    CMP #&1F
    BNE main_game_action_loop

; &1E2F referenced 2 times by &1123, &1127
.game_event_detected
    LDA #&65 ; 'e'
    JSR flush_all_sound_channels

; &1E34 referenced 3 times by &111E, &1147, &114B
.loop_keep_plotting_animations_post_event
    LDA #0
    STA L0026
    JSR sub_update_and_squishing_monsters_on_screen
    JSR sub_C1653
    JSR run_music_and_pause_waiting_for_timer_interrupt_900
    LDX ball_state_zp
    BPL detect_event_type
    CPX #&E3
    BNE loop_keep_plotting_animations_post_event

; &1E49 referenced 1 time by &1143
.detect_event_type
    LDA L0026
    BNE loop_keep_plotting_animations_post_event
    LDA #&1E
    JSR delay_routine
    LDA extra_bitmap
    CMP #&1F
    BEQ extra_completed
    LDA remaining_cherry_count_zp
    BEQ level_completed
    LDA number_of_normal_monsters_remaining_minus_1
    BMI level_completed
    BPL mr_ee_just_got_killed

; &1E62 referenced 1 time by &1156
.extra_completed
    JSR extra_player_routine

; &1E65 referenced 2 times by &115A, &115E
.level_completed
    JMP begin_next_level

; &1E68 referenced 1 time by &1160
.mr_ee_just_got_killed
    LDA mr_ee_status
    CMP #&7F
    BNE not_killed_by_apple
    JSR sub_print_squished_mr_ee
    JMP death_ditty

; &1E74 referenced 1 time by &116C
.not_killed_by_apple
    JSR sub_plot_mr_ee_on_screen

; &1E77 referenced 1 time by &1171
.death_ditty
    LDA #&0B
    STA zp_90_current_x_coord

; &1E7B referenced 1 time by &11CD
.loop_death_ditty
    LDA #2
    STA zp_78_sound_channel
    STA zp_7E_sound_duration
    ASL A
    STA zp_7A_sound_amplitude
    LDX zp_90_current_x_coord
    LDA &52,X
    PHA
    LDA &56,X
    PHA
    LDA &4E,X
    PHA
    LDA &4A,X
    PHA
    LDA &46,X 
   
    STA zp_7C_sound_pitch
    JSR play_precompile_sound_block_at_zp_78
    DEC zp_78_sound_channel
    PLA
    STA zp_7C_sound_pitch
    JSR play_precompile_sound_block_at_zp_78
    PLA
    STA zp_7C_sound_pitch
    PLA
    STA zp_7E_sound_duration
    JSR play_precompile_sound_block_at_zp_78
    INC zp_78_sound_channel
    PLA
    STA zp_7C_sound_pitch
    JSR play_precompile_sound_block_at_zp_78
    LDA mr_ee_x_coord
    LSR A
    TAX                                           ; X=X screen coordinate
    LDY mr_ee_y_coord                             ; Y=Y screen coordinate
    LDA zp_90_current_x_coord                     ; A=sprite number
    JSR write_sprite_to_screen_routine
    LDA #&0C
    JSR delay_routine
    LDA zp_90_current_x_coord
    CMP #8
    BEQ lose_a_life
    JSR write_sprite_to_screen_routine
    DEC zp_90_current_x_coord
    BPL loop_death_ditty

; &1ECF referenced 1 time by &11C6
.lose_a_life
    DEC lives_remaining_zp
    BPL still_have_lives
    JMP game_over_routine

; &1ED6 referenced 1 time by &11D1
.still_have_lives
    LDA #&32 ; '2'
    JSR delay_routine
    JSR write_mr_ee_right
    BIT ball_state_zp
    BMI possible_reset_sprites_after_death_routines
    BVC possible_reset_sprites_after_death_routines
    JSR possible_update_ball_if_exists

; &1EE7 referenced 2 times by &11E0, &11E2
.possible_reset_sprites_after_death_routines
    LDX number_of_all_enemies_on_stack_zp
    BEQ C11F8

; &1EEB referenced 1 time by &11F6
.loop_C11EB
    TXA
    PHA
    JSR fetch_monster_and_get_maze_cell
    JSR sub_print_or_erase_monster_on_screen
    PLA
    TAX
    DEX
    BNE loop_C11EB

; &1EF8 referenced 1 time by &11E9
.C11F8
    LDA extra_monster_status_zp
    BPL skip_extra_monster_not_in_playing_field
    JSR sub_C26E8
    LDA #&0F
    BIT extra_monster_status_zp
    BVC C1207
    LDA #&0C

; &1F07 referenced 1 time by &1203
.C1207
    STA L0097
    LDA extra_monster_status_zp
    JSR update_extra_letters_at_top_of_screen

; &1F0E referenced 1 time by &11FA
.skip_extra_monster_not_in_playing_field
    LDX remaining_monsters_to_spawn_minus_1_zp
    BMI C1220
    LDY #7                                        ; Sprite 7 to write (center_base)
    DEC next_monster_release_timer_zp
    LDA next_monster_release_timer_zp
    AND #8
    BNE write_current_base_sprite
    LDY #&18                                      ; Sprite &18 to write (enemy right)
    BNE write_current_base_sprite

; &1F20 referenced 1 time by &1210
.C1220
    LDY #2
    INX
    BNE C1229

; &1F25 referenced 2 times by &121A, &121E
.write_current_base_sprite
    TYA
    JSR write_sprite_at_central_base

; &1F29 referenced 1 time by &1223
.C1229
    LDA number_of_normal_monsters_remaining_minus_1
    STA remaining_monsters_to_spawn_minus_1_zp
    LDA lives_remaining_zp
    ASL A
    STA dest_screenaddr_zp
    ASL A
    ASL A
    ASL A
    ADC dest_screenaddr_zp
    STA dest_screenaddr_zp
    LDA #&EE
    SBC dest_screenaddr_zp
    TAY
    LDX #2
    JSR write_mr_ee_right
    LDA #&1E
    JSR delay_routine
    JMP initial_write_of_central_base_to_screen

; &1F4B referenced 1 time by &10D6
.sub_called_by_main_game_loop_1
    INC main_game_timer_counter_zp
    JSR sub_C1FDC
    JSR sub_C1653
    LDA main_game_timer_counter_zp
    AND #2
    BEQ C126C
    LDX number_of_apples_on_screen_zp
    BEQ C126C

; &1F5D referenced 1 time by &126A
.loop_C125D
    LDA apple_status_data_minus_1,X
    CMP #&40 ; '@'
    BCS C1269
    AND #&FE
    STA apple_status_data_minus_1,X

; &1F69 referenced 1 time by &1262
.C1269
    DEX
    BNE loop_C125D

; &1F6C referenced 2 times by &1257, &125B
.C126C
    LDX remaining_monsters_to_spawn_minus_1_zp
    INX
    BNE mr_ee_has_not_triggered_ghosts
    LDX mr_ee_x_coord
    LDY mr_ee_y_coord
    CPX #&46
    BNE mr_ee_has_not_triggered_ghosts
    CPY #&81
    BNE mr_ee_has_not_triggered_ghosts
    LDA #3
    STA number_of_active_ghosts
    LDA #&84
    STA remaining_monsters_to_spawn_minus_1_zp
    LDA #1
    STA next_monster_release_timer_zp
    LDA #2                                        ; Sprite 2 to write (bonus base graphic)
    JSR write_sprite_at_central_base
    LDA L0011
    JSR C2603
    LDA #&86                                      ; logical color 8 (flash black/white) -> 6 EOR 7 = Actual color 1 (Red)
    STA &FE21                                     ; BBC video ula palette
    LDA #&C6                                      ; logical color 12 (flash blue/yellow) -> 6 EOR 7 = Actual color 1 (Red)
    STA &FE21                                     ; BBC video ula palette
    JSR introduce_extra_monster_to_playscreen
    LDA #&55
    JSR flush_all_sound_channels
    LDA #&F1
    STA zp_7A_sound_amplitude
    LDX #4

; &1FAB referenced 1 time by &12C7
.loop_C12AB
    LDA #2
    STA zp_78_sound_channel
    STA zp_7E_sound_duration
    LDA base_eaten_ghosts_triggered_music,X
    STA zp_7C_sound_pitch
    TXA
    PHA
    JSR play_precompile_sound_block_at_zp_78
    DEC zp_7C_sound_pitch
    DEC zp_7C_sound_pitch
    INC zp_78_sound_channel
    JSR play_precompile_sound_block_at_zp_78
    PLA
    TAX
    DEX
    BPL loop_C12AB

; &1FC9 referenced 3 times by &126F, &1277, &127B
.mr_ee_has_not_triggered_ghosts
    LDA mr_ee_x_coord
    STA zp_90_current_x_coord
    LDA mr_ee_y_coord
    STA zp_93_current_y_coord
    JSR get_maze_cell_from_xy
    STY zp_mr_ee_cell_index
    JSR sub_check_for_eaten_cherries
    JSR sub_C0990
    LDA L0000
    BMI begin_keyboard_checks
    BNE C12E6
    STA number_of_continuous_cherries_consumed_zp
    BEQ begin_keyboard_checks

; &1FE6 referenced 1 time by &12E0
.C12E6
    LDA #3
    STA dest_screenaddr_zp

; &1FEA referenced 1 time by &12FC
.loop_unknown_sound_loop
    LDX number_of_continuous_cherries_consumed_zp
    LDA &40,X
    TAX                                           ; Pitch = Pitch table located at &40 + (number of number_of_continuous_cherries_consumed_zp)
    LDA #1                                        ; Prepare sound call equivalent to SOUND ? <A>, <X>, <Y>
    LDY #2                                        ; 
    JSR compile_sound_from_AXY_data               ; SOUND (what is in &70), 1, <cherry number pitch>,2
    LDA #1
    STA zp_70_sound_channel                       ; Sound channel set to 1.
    DEC dest_screenaddr_zp
    BNE loop_unknown_sound_loop
    LDA #&11
    STA zp_70_sound_channel
    INC number_of_continuous_cherries_consumed_zp ; Another cherry consumed, increment count
    LDY number_of_continuous_cherries_consumed_zp
    CPY #8
    BNE skip_zero_cherry_count
    LDA #0                                        ; If cherry count has reached 8 then we have consumed the group
    STA number_of_continuous_cherries_consumed_zp ; and reset cherry count to 0.
    LDA mr_ee_x_coord
    LSR A
    TAX
    LDY mr_ee_y_coord
    LDA #5
    JSR C2603

; &2019 referenced 1 time by &1308
.skip_zero_cherry_count
    LDX #0                                        ; Add 50 point to player score and 
    LDA #&50 ; 'P'                                ; update printed score
    JSR increment_score     

; &2020 referenced 2 times by &12DE, &12E4
.begin_keyboard_checks
    ; Check if key S is being pressed.
    LDX #&AE                                      ; Negative INKEY value for key S
    JSR execute_inkey                             ; Read key: A=&FF if key pressed, 0 if key not pressed.
    BEQ check_key_press_Q                         ; Branch if S key not pressed.
    LDA #7                                        ; Key S was pressed, store 7 (0x0000111) in
    BNE store_sound_mask                          ; sound flag.

; &202B referenced 1 time by &1325
.check_key_press_Q
    ; Check if key Q is being pressed.
    LDX #&EF                                      ; Negative INKEY value for key Q
    JSR execute_inkey                             ; Read key: A=&FF if key pressed, 0 if key not pressed.
    BEQ possibly_check_game_keyboard_and_joystick
    LDA #0                                        ; Key Q was pressed store 0 in sound flag.

; &2034 referenced 1 time by &1329
.store_sound_mask
    STA sound_on_off_flag_zp                        ; Either 7 (sound on) or 0 (sound off) is stored here.

; &2036 referenced 1 time by &1330
.possibly_check_game_keyboard_and_joystick
    LDA keyboard_or_joystick_flag
    BEQ check_keys_return_Z_X
.handle_joystick_input
    LDX #0
    JSR osbyte
    TXA
    AND #1
    JSR handle_firing_the_the_ball_if_mree_has_it
    LDA #osbyte_read_adc_or_get_buffer_status
    LDX #1
    JSR osbyte                                    ; Read the ADC conversion value for channel X=1
    CPY #&10                                      ; X and Y contain the ADC value read (low,high)
    BCC right_input_detected
    CPY #&F0
    BCS handle_left_input
    LDX #2
    JSR osbyte
    CPY #&10
    BCC handle_down_input
    CPY #&F0
    BCS up_input_detected
    BCC reset_cherries_consumed_counter
; &2063 referenced 1 time by &1338
.check_keys_return_Z_X
    LDX #&B6
    JSR execute_inkey                             ; Read key: A=&FF if key pressed, 0 if key not pressed.
    JSR handle_firing_the_the_ball_if_mree_has_it
    LDX #&9E
    JSR execute_inkey                             ; Read key: A=&FF if key pressed, 0 if key not pressed.
    BNE handle_left_input
    LDX #&BD
    JSR execute_inkey                             ; Read key: A=&FF if key pressed, 0 if key not pressed.
    BEQ check_key_colon
; &2079 referenced 1 time by &134E
.right_input_detected
    JMP handle_right_input

; &207C referenced 1 time by &1377
.check_key_colon
    LDX #&B7
    JSR execute_inkey                             ; Read key: A=&FF if key pressed, 0 if key not pressed.
    BEQ check_key_forward_slash
; &2083 referenced 1 time by &135F
.up_input_detected
    JMP handle_up_input

; &2086 referenced 1 time by &1381
.check_key_forward_slash
    LDX #&97
    JSR execute_inkey                             ; Read key: A=&FF if key pressed, 0 if key not pressed.
    BEQ reset_cherries_consumed_counter
; &208D referenced 1 time by &135B
.handle_down_input
    JMP C14C9

; &2090 referenced 6 times by &1361, &138B, &13A5, &13AD, &142F, &14B7
.reset_cherries_consumed_counter
    LDA #4
    STA L0025
    LDA #0
    STA number_of_continuous_cherries_consumed_zp
    RTS

; &2099 referenced 3 times by &1352, &1370, &140C
.handle_left_input
    JSR sub_C1490
    LDX mr_ee_x_coord
    LDY mr_ee_y_coord
    JSR sub_C1EAE
    CPY #&14
    BEQ reset_cherries_consumed_counter
    CPY L0088
    BEQ C13F3
    CMP #&0C
    BCS reset_cherries_consumed_counter
    LDA main_game_timer_counter_zp
    LSR A
    LSR A
    BCC C1407
    LDX number_of_all_enemies_on_stack_zp
    BEQ C13F0
; &20B9 referenced 1 time by &13EE
.loop_another_unknown_stuff
    LDA L0087
    CMP monster_stack_y_coord-1,X
    BNE C13ED
    LDA unknown_monster_data_1-1,X
    AND #&0A
    BNE C13ED
    LDA monster_stack_x_coord-1,X
    SBC L0086
    CMP #&F0
    BCC C13ED
    TXA
    PHA
    JSR fetch_monster_and_get_maze_cell
    LDA L0092
    BNE C13E0
    LDA realtime_maze_grid_offset_minus_16,Y
    AND #&10
    BEQ C13EB
; &20E0 referenced 1 time by &13D7
.C13E0
    DEC monster_stack_x_coord-1,X
    JSR sub_print_or_erase_monster_on_screen
    DEC zp_90_current_x_coord
    JSR sub_print_or_erase_monster_on_screen
; &20EB referenced 1 time by &13DE
.C13EB
    PLA
    TAX
; &20ED referenced 3 times by &13BE, &13C5, &13CE
.C13ED
    DEX
    BNE loop_another_unknown_stuff
; &20F0 referenced 1 time by &13B7
.C13F0
    JSR C1F08
; &20F3 referenced 1 time by &13A9
.C13F3
    JSR sub_plot_mr_ee_on_screen
    LDA mr_ee_x_coord
    LSR A
    BCS C13FE
    JSR sub_C17DC
; &20FE referenced 1 time by &13F9
.C13FE
    DEC mr_ee_x_coord
    LDA #1

; ***************************************************************************************
; Sets Mr Ee new direction and plots mree sprite
; 
; On Entry:
;     A: 0-Right, 1-Left, 2-Up, 3-Down

.set_mr_ee_direction
    STA zp_mr_ee_direction
    JSR sub_plot_mr_ee_on_screen

; &2107 referenced 2 times by &13B3, &143E
.C1407
    LDA zp_mr_ee_direction
    STA L0025
    RTS

; &210C referenced 2 times by &141B, &141F
.C140C
    JMP handle_left_input

; &210F referenced 2 times by &14AB, &14CF
.sub_C140F
    LDX L0092
    BNE C1414
    RTS

.C1414
    PLA
    PLA
    LDY L0025
    BEQ handle_right_input
    DEY
    BEQ C140C
    CPX #5
    BCC C140C

; &2121 referenced 2 times by &1379, &1418
.handle_right_input
    JSR sub_C1490
    LDX mr_ee_x_coord
    LDY mr_ee_y_coord
    JSR sub_C1F45
    CPY #&82
    BNE C1432
; &212F referenced 1 time by &1438
.loop_C142F
    JMP reset_cherries_consumed_counter

; &2132 referenced 1 time by &142D
.C1432
    CPY L0088
    BEQ C147E
    CMP #&0C
    BCS loop_C142F
    LDA main_game_timer_counter_zp
    LSR A
    LSR A
    BCC C1407
    LDX number_of_all_enemies_on_stack_zp
    BEQ C147B
; &2144 referenced 1 time by &1479
.C1444
    LDA L0087
    CMP monster_stack_y_coord-1,X
    BNE C1478
    LDA unknown_monster_data_1-1,X
    AND #&0A
    BNE C1478
    LDA monster_stack_x_coord-1,X
    SBC L0086
    CMP #9
    BCS C1478
    TXA
    PHA
    JSR fetch_monster_and_get_maze_cell
    LDA L0092
    BNE C146B
    LDA realtime_maze_grid_offset_minus_16,Y
    AND #&20 ; ' '
    BEQ C1476
; &216B referenced 1 time by &1462
.C146B
    INC monster_stack_x_coord-1,X
    JSR sub_print_or_erase_monster_on_screen
    INC zp_90_current_x_coord
    JSR sub_print_or_erase_monster_on_screen
; &2176 referenced 1 time by &1469
.C1476
    PLA
    TAX
; &2178 referenced 3 times by &1449, &1450, &1459
.C1478
    DEX
    BNE C1444
; &217B referenced 1 time by &1442
.C147B
    JSR C1F9F
; &217E referenced 1 time by &1434
.C147E
    JSR sub_plot_mr_ee_on_screen
    LDA mr_ee_x_coord
    LSR A
    BCC C1489
    JSR sub_C1863
; &2189 referenced 1 time by &1484
.C1489
    INC mr_ee_x_coord
    LDA #0
    JMP set_mr_ee_direction

; &2190 referenced 2 times by &1399, &1421
.sub_C1490
    LDX L0095
    BNE C1495
    RTS

.C1495
    PLA
    PLA
    LDA L0025
    CMP #2
    BEQ handle_up_input
    CMP #3
    BEQ C14C9
    CPX #5
    BCS C14C9

; &21A5 referenced 2 times by &1383, &149B
.handle_up_input
    LDY mr_ee_y_coord
    CPY #&15
    BEQ C14B7
    JSR sub_C140F
    LDX mr_ee_x_coord
    LDY mr_ee_y_coord
    JSR sub_C1E8A
    BCC C14BA
; &21B7 referenced 3 times by &14A9, &14CD, &14D9
.C14B7
    JMP reset_cherries_consumed_counter

; &21BA referenced 1 time by &14B5
.C14BA
    JSR sub_plot_mr_ee_on_screen
    JSR sub_C18F5
    DEC mr_ee_y_coord
    DEC mr_ee_y_coord
    LDA #2
; &21C6 referenced 1 time by &14E7
.C14C6
    JMP set_mr_ee_direction

; &21C9 referenced 3 times by &138D, &149F, &14A3
.C14C9
    LDY mr_ee_y_coord
    CPY #&ED
    BEQ C14B7
    JSR sub_C140F
    LDX mr_ee_x_coord
    LDY mr_ee_y_coord
    JSR sub_C1E66
    BCS C14B7
    JSR sub_plot_mr_ee_on_screen
    JSR C1999
    INC mr_ee_y_coord
    INC mr_ee_y_coord
    LDA #3
    BNE C14C6
; &21E9 referenced 8 times by &1692, &1697, &169E, &16A3, &16AF, &16B4, &16C6, &16CB
.sub_C14E9
    LDA zp_90_current_x_coord
    ASL A
    BCS end_routine_01
    ASL A
    BCS end_routine_01
    STA L0091
    LDA possible_temp_ball_y_coordinate_zp
    SEC
    SBC L0091
    BCC C14FD
    JSR sub_C1509
; &21FD referenced 1 time by &14F8
.C14FD
    LDA possible_temp_ball_y_coordinate_zp
    JSR sub_C1509
    LDA possible_temp_ball_y_coordinate_zp
    CLC
    ADC L0091
    BCS end_routine_01
; &2209 referenced 2 times by &14FA, &14FF
.sub_C1509
    PHA
    TAY
    LDA possible_temp_ball_x_coordinate_zp
    SEC
    SBC zp_90_current_x_coord
    TAX
    BCC C1516
    JSR sub_possible_ball_printing_or_in_motion_routine
; &2216 referenced 1 time by &1511
.C1516
    PLA
    PHA
    TAY
    LDX possible_temp_ball_x_coordinate_zp
    CPY possible_temp_ball_y_coordinate_zp
    BEQ C1522
    JSR sub_possible_ball_printing_or_in_motion_routine
; &2222 referenced 1 time by &151D
.C1522
    PLA
    TAY
    LDA possible_temp_ball_x_coordinate_zp
    CLC
    ADC zp_90_current_x_coord
    TAX
    CPX #&4F ; 'O'
    BCS end_routine_01
    JMP sub_possible_ball_printing_or_in_motion_routine

; &2231 referenced 4 times by &14EC, &14EF, &1507, &152C
.end_routine_01
    RTS

; &2232 referenced 1 time by &1162
; ***************************************************************************************
; Subroutine for extra player animation
; 
; When Mr.Ee! wins an extra life, a special animation screen with music is displayed 
; informing the player of the extra life.  This is similar to the animation screen on
; the acrade game version Mr.Do!, although this version only uses the existing in-game
; sprites.
;
; For the purposes of clarity, all labels to do with the extra player animation are
; prefixed with epa_
; 
; On Entry:
;     A: Not used (corrupted)
;     X: Not used (corrupted)
;     Y: Not used (corrupted)
;

.extra_player_routine
    LDA #&72 ; 'r'
    STA L000C
    LDX #&33 ; '3'

.epa_loop_write_win_extra_mr_ee_text_to_screen
    LDA epa_extra_player_string_data - 1,X
    JSR oswrch                                    ; Write character
    DEX
    BNE epa_loop_write_win_extra_mr_ee_text_to_screen
    STX ball_state_zp
    STX zp_mr_ee_direction
    STX mr_ee_x_coord
    LDY #&81                                      ; Y=Y screen coordinate
    STY mr_ee_y_coord
    LDX #&28 ; '('                                ; X=X screen coordinate
    LDA #&19                                      ; A=sprite number
    JSR write_sprite_to_screen_routine
    JSR sub_C1A6C
    JSR sub_plot_mr_ee_on_screen

.epa_move_mr_ee_towards_enemy
    JSR sub_plot_mr_ee_on_screen                  ; remove mree from screen (EOR)
    INC mr_ee_x_coord
    JSR sub_plot_mr_ee_on_screen                  ; plot mree on screen (EOR)
    JSR run_music_and_pause_waiting_for_timer_interrupt_900
    LDA mr_ee_x_coord
    CMP #&3C ; '<'
    BNE epa_move_mr_ee_towards_enemy
    JSR calculate_ball_x_y_position_relative_to_mr_ee
    STX possible_temp_ball_x_coordinate_zp
    STY possible_temp_ball_y_coordinate_zp
; &2270 referenced 1 time by &1590
.epa_loop_fired_ball_in_transit
    JSR possible_update_ball_if_exists
    INC possible_temp_ball_x_coordinate_zp
    LDY possible_temp_ball_y_coordinate_zp
    INY
    INY
    INY
    INY
    LDA possible_temp_ball_x_coordinate_zp
    CMP #&26 ; '&'
    BCC C1584
    JSR sub_C1A66
; &2284 referenced 1 time by &157F
.C1584
    STY possible_temp_ball_y_coordinate_zp
    JSR possible_update_ball_if_exists
    JSR run_music_and_pause_waiting_for_timer_interrupt_900
    LDA possible_temp_ball_x_coordinate_zp
    CMP #&27 ; '''
    BNE epa_loop_fired_ball_in_transit
    JSR possible_update_ball_if_exists
    LDA lives_remaining_zp
    ASL A
    STA dest_screenaddr_zp
    ASL A
    ASL A
    ASL A
    ADC dest_screenaddr_zp
    STA dest_screenaddr_zp
    LDA #&EE
    SBC dest_screenaddr_zp
    STA mr_ee_y_coord
    LDA #4
    STA mr_ee_x_coord
    LDA #&C0
    STA ball_state_zp
; &22AF referenced 1 time by &15B9
.epa_loop_ball_exploding
    JSR sub_possible_handle_ball_update_movement
    JSR run_music_and_pause_waiting_for_timer_interrupt_900
    LDA ball_state_zp
    CMP #&E3
    BNE epa_loop_ball_exploding
    JSR sub_C1688
; &22BE referenced 1 time by &15C6
.epa_loop_C15BE
    JSR sub_possible_handle_ball_update_movement
    JSR run_music_and_pause_waiting_for_timer_interrupt_900
    LDA ball_state_zp
    BNE epa_loop_C15BE
    LDX #2
    LDY mr_ee_y_coord
    LDA #0
    STA extra_bitmap
    JSR write_mr_ee_right
    JSR sub_possible_fire_ball_then_in_motion_routine
    INC lives_remaining_zp
    LDA #&A0
.epa_sub_C15DA
    JMP delay_routine

; &22DC referenced 1 time by &1538
.epa_extra_player_string_data
    EQUB &21, &65, &45, &20, &2E, &72, &4D, &20
    EQUB   3, &11, &41, &52, &54, &58, &45,   7
    EQUB   5, &1F, &4E, &49, &57, &20, &55, &4F
    EQUB &59,   6,   2, &1F,   4, &11, &53, &4E
    EQUB &4F, &49, &54, &41, &4C, &55, &54, &41
    EQUB &52, &47, &4E, &4F, &43,   4,   2, &1F
    EQUB   1, &11
    EQUB &0C

; &2310 referenced 2 times by &0904, &11D3
.game_over_routine
    LDA #0
    JSR flush_all_sound_channels
    LDA #osbyte_acknowledge_escape
    JSR osbyte                                    ; Clear escape condition and perform escape effects
    LDX #&14
; &231C referenced 1 time by &1625
.loop_print_game_black_box
    LDA game_over_string_data-1,X
    JSR oswrch                                    ; Write character
    DEX
    CPX #&0E
    BNE loop_print_game_black_box

.loop_print_game_over_characters_slowly
    LDA game_over_string_data-1,X
    JSR oswrch                                    ; Write character
    LDA #5
    JSR delay_routine
    DEX
    BNE loop_print_game_over_characters_slowly

.wait_for_input_space_or_fire
    STX keyboard_or_joystick_flag

.loop_no_space_or_fire_pressed
    LDA #osbyte_acknowledge_escape
    JSR osbyte                                    ; Clear escape condition and perform escape effects
    LDX #&9D                                      ; Negative INKEY value for key SPACE
    JSR execute_inkey                             ; Read key: A=&FF if key pressed, 0 if key not pressed.
    BNE space_or_fire_press_detected
    LDA #osbyte_read_adc_or_get_buffer_status     ; Check for fire button press
    LDX #0
    JSR osbyte                                    ; Read the channel number last used for an ADC conversion and joystick fire buttons (X=0)
    TXA                                           ; X has the joystick fire buttons status in the lower two bits: bit 0=left button, bit 1=right button
    LSR A
    BCC loop_no_space_or_fire_pressed
    ROR keyboard_or_joystick_flag

.space_or_fire_press_detected
    JMP begin_new_game

; &2353 referenced 2 times by &113B, &1250
.sub_C1653
    LDX #3
; &2355 referenced 1 time by &1671
.loop_unknown_counter_check
    LDA unknown_counter,X
    BEQ C1670
    INC L0026
    DEC unknown_counter,X
    BNE C1670
    TXA
    PHA
    LDA L0034,X
    TAY
    LDA L0038,X
    PHA
    LDA L0030,X
    TAX
    PLA
    JSR sub_C262A
    PLA
    TAX
; &2370 referenced 2 times by &1657, &165D
.C1670
    DEX
    BPL loop_unknown_counter_check

; ***************************************************************************************
; Possibly Examines ball state and updates the ball position accordingly (any screen
; printing?)
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Unused - Corrupted?
;     Y: Unused - Corrupted?
; &2373 referenced 2 times by &15AF, &15BE
.sub_possible_handle_ball_update_movement
; ball state
; 00000000 = Ball with Mr EE (holding ball)
; 01xxx100 = Ball in flight (released and bouncing)
; 01xxx1xx = Ball in flight (nn is some sort of direction indicator)


; C0 to E3 = Ball explosion (counting up) radius (or stage) of explosion.
; A3 to 81 = Ball implosion (A3 to 81) (counting down).

; 11 = C0
; 10 = A0

    LDA ball_state_zp                             ; Is ball imploding or exploding (bit 7 set)?
    BPL ball_is_not_imploding_or_exploding        ; It is not, so branch.
    AND #&40 ; '@'                                ; Ball may be imploding or exploding, check implosion / explosion bit
    BEQ ball_is_imploding                         ; Bit = 0, it is imploding
    LDA ball_state_zp
    CMP #&E3                                      ; Has the explosion ended?
    BNE continue_ball_explosion                   ; It has not ended, branch
    JSR get_random_number                         ; It has ended.  Call routine ???
    AND #&3F
    BNE end_routine_02

; &2388 referenced 1 time by &15BB
.sub_C1688
    LDA #&A3
    STA ball_state_zp
    BNE ball_is_imploding

; &238E referenced 1 time by &167F
.continue_ball_explosion
    ASL A
    ASL A
    STA zp_90_current_x_coord
    JSR sub_C14E9
    LSR zp_90_current_x_coord
    JSR sub_C14E9
    INC zp_90_current_x_coord
    INC zp_90_current_x_coord
    JSR sub_C14E9
    ASL zp_90_current_x_coord
    JSR sub_C14E9
    INC ball_state_zp

; &23A8 referenced 3 times by &1686, &16D0, &16E0
.end_routine_02
    RTS

; &23A9 referenced 2 times by &1679, &168C
.ball_is_imploding
    LDA ball_state_zp
    ASL A
    ASL A
    STA zp_90_current_x_coord
    JSR sub_C14E9
    LSR zp_90_current_x_coord
    JSR sub_C14E9
    LDA mr_ee_x_coord
    LSR A
    STA possible_temp_ball_x_coordinate_zp
    LDA mr_ee_y_coord
    STA possible_temp_ball_y_coordinate_zp
    DEC zp_90_current_x_coord
    DEC zp_90_current_x_coord
    BEQ C16D2
    JSR sub_C14E9
    ASL zp_90_current_x_coord
    JSR sub_C14E9
    DEC ball_state_zp
    BNE end_routine_02
; &23D2 referenced 1 time by &16C4
.C16D2
    LDA mr_ee_status
    CMP #&7F
    BCS ball_with_mr_ee
    JSR sub_possible_fire_ball_then_in_motion_routine
; &23DB referenced 1 time by &16D6
.ball_with_mr_ee
    LDA #0
    STA ball_state_zp
    RTS

; &23E0 referenced 1 time by &1675
.ball_is_not_imploding_or_exploding
    BEQ end_routine_02
    JSR possible_update_ball_if_exists
    LDA #4
    STA L008B
; &23E9 referenced 1 time by &17D6
.C16E9
    LDA L008B
    EOR ball_state_zp
    STA L0088
    LDX possible_temp_ball_x_coordinate_zp
    LDY possible_temp_ball_y_coordinate_zp
    INX
    LSR A
    BCC C16F9
    DEX
    DEX
; &23F9 referenced 1 time by &16F5
.C16F9
    DEY
    DEY
    DEY
    DEY
    EOR L0088
    LSR A
    BCC C1705
    JSR sub_add_8_to_y_register
; &2405 referenced 1 time by &1700
.C1705
    STX zp_89_possible_ball_x_coordinate
    STY zp_8A_possible_ball_y_coordinate
    CPY #&15
    BCC C172B
    JSR calculate_screen_write_address_from_x_y_coords
    LDA dest_screenaddr_zp
    AND #7
    TAY
    LDA dest_screenaddr_zp
    AND #&F8
    STA dest_screenaddr_zp
    LDA (dest_screenaddr_zp),Y
    PHA
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_increment_y_pos_and_recalc_screen_addr
    PLA
    ORA (dest_screenaddr_zp),Y
    AND #&C0
    BEQ C172E
; &242B referenced 1 time by &170B
.C172B
    JMP C17D2

; &242E referenced 1 time by &1729
.C172E
    LDA (dest_screenaddr_zp),Y
    BNE process_all_monsters
    JSR sub_add_8_to_y_register
    LDA (dest_screenaddr_zp),Y
    BNE process_all_monsters
    LDA L008B
    CMP #4
    BEQ C1746
    LDX #&8C
    LDY #&0D
    JSR play_sound_if_enabled
; &2446 referenced 2 times by &173D, &17CF
.C1746
    LDX zp_89_possible_ball_x_coordinate
    STX possible_temp_ball_x_coordinate_zp
    LDY zp_8A_possible_ball_y_coordinate
    STY possible_temp_ball_y_coordinate_zp
    LDA L0088
    AND #3
    ORA #&40 ; '@'
    STA ball_state_zp
    JMP sub_possible_ball_printing_or_in_motion_routine

; &2459 referenced 2 times by &1730, &1737
.process_all_monsters
    LDX number_of_all_enemies_on_stack_zp
    BEQ no_more_monsters_to_process_1
; &245D referenced 1 time by &1792
.loop_process_next_monster_1
    JSR get_monster_data_off_stack
    LDA zp_96_current_status_1
    BMI finished_processing_this_monster_1
    LDA zp_90_current_x_coord
    LSR A
    SEC
    SBC zp_89_possible_ball_x_coordinate
    CMP #2
    BCC C1772
    CMP #&FC
    BCC finished_processing_this_monster_1
; &2472 referenced 1 time by &176C
.C1772
    LDA zp_93_current_y_coord
    SEC
    SBC zp_8A_possible_ball_y_coordinate
    CMP #4
    BCC C177F
    CMP #&F0
    BCC finished_processing_this_monster_1
; &247F referenced 1 time by &1779
.C177F
    LDA #&C0
    STA ball_state_zp
    JSR sub_monster_hit_by_ball_sprite_print
    LDA zp_90_current_x_coord
    LSR A
    TAX
    LDY zp_93_current_y_coord
    LDA #5
    JMP C2603

; &2491 referenced 3 times by &1762, &1770, &177D
.finished_processing_this_monster_1
    DEX
    BNE loop_process_next_monster_1
; &2494 referenced 1 time by &175B
.no_more_monsters_to_process_1
    LDA mr_ee_status
    BNE C17BB
    LDA mr_ee_x_coord
    LSR A
    SEC
    SBC zp_89_possible_ball_x_coordinate
    CMP #2
    BCC C17A6
    CMP #&FC
    BCC C17BB
; &24A6 referenced 1 time by &17A0
.C17A6
    LDA mr_ee_y_coord
    SEC
    SBC zp_8A_possible_ball_y_coordinate
    CMP #4
    BCC C17B3
    CMP #&F0
    BCC C17BB
; &24B3 referenced 1 time by &17AD
.C17B3
    JSR sub_possible_fire_ball_then_in_motion_routine
    LDA #0
    STA ball_state_zp
    RTS

; &24BB referenced 3 times by &1796, &17A4, &17B1
.C17BB
    LDA zp_89_possible_ball_x_coordinate
    CMP #&22 ; '"'
    BCC C17D2
    CMP #&28 ; '('
    BCS C17D2
    LDA zp_8A_possible_ball_y_coordinate
    CMP #&7E ; '~'
    BCC C17D2
    CMP #&91
    BCS C17D2
    JMP C1746

; &24D2 referenced 5 times by &172B, &17BF, &17C3, &17C9, &17CD
.C17D2
    DEC L008B
    BEQ C17D9
    JMP C16E9

; &24D9 referenced 1 time by &17D4
.C17D9
    JMP possible_update_ball_if_exists

; &24DC referenced 2 times by &13FB, &227D
.sub_C17DC
    LDA dest_screenaddr_zp
    AND #7
    TAY
    LDA dest_screenaddr_zp
    AND #&F8
    SEC
    SBC #8
    STA dest_screenaddr_zp
    LDA dest_screenaddr_zp + 1
    SBC #5
    STA dest_screenaddr_zp + 1
    LDA (dest_screenaddr_zp),Y
    PHA
    JSR sub_add_8_to_y_register
    PLA
    AND #&C0
    BNE C17FE
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
; &24FE referenced 1 time by &17F9
.C17FE
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE C180D
    JSR sub_C1A66
    JSR C18E8
    JSR sub_add_8_to_y_register
; &250D referenced 1 time by &1802
.C180D
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_C18E5
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    JSR sub_C1A66
    JSR C18E8
    LDX #&0C
; &2521 referenced 1 time by &1828
.loop_C1821
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_C18E5
    DEX
    BNE loop_C1821
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR C18E8
    JSR sub_add_8_to_y_register
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_C18E5
    JSR sub_increment_y_pos_and_recalc_screen_addr
    LDA (dest_screenaddr_zp),Y
    PHA
    JSR sub_C1A66
    PLA
    AND #&C0
    BNE C184D
    JSR C18E8
; &254D referenced 1 time by &1848
.C184D
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE skip_mask_result_is_zero
    JSR sub_add_8_to_y_register
; ***************************************************************************************
; Writes &C0 to screen address at &80-&81, unless result is 0, in which case mask of 5F
; is written
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Unused - Preserver
;     Y: Unused - Preserved
; &2556 referenced 16 times by &17FB, &1816, &1833, &188F, &18A6, &18B7, &18D6, &18E5, &1945, &1956, &196B, &198E, &19CE, &19D7, &1A25, &1A39
.sub_write_a_mask_to_80_81_screen_address_plus_y
    LDA (dest_screenaddr_zp),Y
    AND #&80
    BEQ skip_mask_result_is_zero
    LDA (dest_screenaddr_zp),Y
    AND #&5F ; '_'
    STA (dest_screenaddr_zp),Y
; &2562 referenced 2 times by &1851, &185A
.skip_mask_result_is_zero
    RTS

; &2563 referenced 2 times by &1486, &2271
.sub_C1863
    LDA dest_screenaddr_zp
    AND #7
    CLC
    ADC #&20 ; ' '
    TAY
    LDA dest_screenaddr_zp
    AND #&F8
    STA dest_screenaddr_zp
    LDA dest_screenaddr_zp + 1
    SEC
    SBC #5
    STA dest_screenaddr_zp + 1
    LDA (dest_screenaddr_zp),Y
    PHA
    JSR sub_C1A66
    PLA
    AND #&C0
    BNE C1886
    JSR C18E8
; &2586 referenced 1 time by &1881
.C1886
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE C1895
    JSR sub_add_8_to_y_register
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    JSR sub_C1A66
; &2595 referenced 1 time by &188A
.C1895
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_C18E5
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR C18E8
    TYA
    CLC
    ADC #8
    TAY
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    LDX #&0C
; &25AB referenced 1 time by &18B2
.loop_C18AB
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_C18E5
    DEX
    BNE loop_C18AB
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    TYA
    SEC
    SBC #8
    TAY
    JSR C18E8
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_C18E5
    JSR sub_increment_y_pos_and_recalc_screen_addr
    LDA (dest_screenaddr_zp),Y
    PHA
    JSR sub_add_8_to_y_register
    PLA
    AND #&C0
    BNE C18D9
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
; &25D9 referenced 1 time by &18D4
.C18D9
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE end_routine_04
    JSR sub_C1A66
    JMP C18E8

; &25E5 referenced 15 times by &1810, &1824, &1839, &1898, &18AE, &18C5, &1914, &193C, &195C, &1988, &19B4, &19BA, &19DF, &1A0E, &1A16
.sub_C18E5
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
; &25E8 referenced 16 times by &1807, &181C, &182D, &184A, &1883, &189E, &18BF, &18E2, &192B, &1934, &197F, &1996, &19E8, &19F9, &1A05, &1A31
.C18E8
    LDA (dest_screenaddr_zp),Y
    AND #&40 ; '@'
    BEQ end_routine_04
    LDA (dest_screenaddr_zp),Y
    AND #&AF
    STA (dest_screenaddr_zp),Y
; &25F4 referenced 2 times by &18DD, &18EC
.end_routine_04
    RTS

; &25F5 referenced 2 times by &14BD, &2286
.sub_C18F5
    LDA dest_screenaddr_zp
    AND #7
    CLC
    ADC #&10
    TAY
    LDA dest_screenaddr_zp
.sub_C18FF
code_to_relocate_1900 = sub_C18FF+1
    AND #&F8
    SEC
    SBC #&10
    STA dest_screenaddr_zp
    LDA dest_screenaddr_zp + 1
    SBC #5
    STA dest_screenaddr_zp + 1
    JSR sub_C1A4B
    LDX #2
; &2611 referenced 1 time by &1918
.loop_C1911
    JSR sub_add_8_to_y_register
    JSR sub_C18E5
    DEX
    BNE loop_C1911
    TYA
    SEC
    SBC #&18
    TAY
    JSR sub_increment_y_pos_and_recalc_screen_addr
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE C1931
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR C18E8
    JSR sub_C1A4B
; &2631 referenced 1 time by &1926
.C1931
    JSR sub_add_8_to_y_register
    JSR C18E8
    LDX #2
; &2639 referenced 1 time by &1940
.loop_C1939
    JSR sub_add_8_to_y_register
    JSR sub_C18E5
    DEX
    BNE loop_C1939
    JSR sub_add_8_to_y_register
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    JSR sub_add_8_to_y_register
    LDA (dest_screenaddr_zp),Y
    PHA
    JSR sub_increment_y_pos_and_recalc_screen_addr
    PLA
    AND #&C0
    BNE C1959
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
; &2659 referenced 1 time by &1954
.C1959
    JSR sub_C1A66
    JSR sub_C18E5
    JSR sub_add_8_to_y_register
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE C1971
    JSR sub_C1A4B
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    JSR sub_increment_y_pos_and_recalc_screen_addr
; &2671 referenced 1 time by &1966
.C1971
    TYA
    SEC
    SBC #&28 ; '('
    TAY
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE C1985
    JSR sub_C1A4B
    JSR C18E8
    JSR sub_increment_y_pos_and_recalc_screen_addr
; &2685 referenced 1 time by &197A
.C1985
    JSR sub_add_8_to_y_register
    JSR sub_C18E5
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    TYA
    CLC
    ADC #&18
    TAY
    JMP C18E8

; &2699 referenced 3 times by &14DE, &1E63, &228C
.C1999
    LDA dest_screenaddr_zp
    AND #7
    CLC
    ADC #&18
    TAY
    LDA dest_screenaddr_zp
    AND #&F8
    SEC
    SBC #&10
    STA dest_screenaddr_zp
    BCS C19AE
    DEC dest_screenaddr_zp + 1
; &26AE referenced 1 time by &19AA
.C19AE
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_C18E5
    JSR sub_add_8_to_y_register
    JSR sub_C18E5
    JSR sub_C1A4B
    TYA
    CLC
    ADC #&10
    TAY
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE C19D4
    JSR sub_C1A4B
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    JSR sub_increment_y_pos_and_recalc_screen_addr
; &26D4 referenced 1 time by &19C9
.C19D4
    JSR sub_C1A66
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    LDX #2
; &26DC referenced 1 time by &19E3
.loop_C19DC
    JSR sub_C1A66
    JSR sub_C18E5
    DEX
    BNE loop_C19DC
    JSR sub_C1A66
    JSR C18E8
    JSR sub_C1A66
    LDA (dest_screenaddr_zp),Y
    PHA
    JSR sub_C1A4B
    PLA
    AND #&C0
    BNE C19FC
    JSR C18E8
; &26FC referenced 1 time by &19F7
.C19FC
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE C1A0B
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR C18E8
    JSR sub_C1A4B
; &270B referenced 1 time by &1A00
.C1A0B
    JSR sub_add_8_to_y_register
    JSR sub_C18E5
    TYA
    CLC
    ADC #&18
    TAY
    JSR sub_C18E5
    JSR sub_add_8_to_y_register
    LDA (dest_screenaddr_zp),Y
    AND #&C0
    BNE C1A2B
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_write_a_mask_to_80_81_screen_address_plus_y
    JSR sub_C1A4B
; &272B referenced 1 time by &1A20
.C1A2B
    JSR sub_C1A4B
    JSR sub_C1A66
    JSR C18E8
    TYA
    SEC
    SBC #&18
    TAY
    JMP sub_write_a_mask_to_80_81_screen_address_plus_y

; ***************************************************************************************
; Inrements Y position of object, then calculates if this affects screen address in
; &80-&81 and modifies that screen address if required
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Unused - Preserved
;     Y: Y coordinate of object - Incremented Y coord

.sub_increment_y_pos_and_recalc_screen_addr
    INY
    TYA
    AND #7
    BNE end_routine_05
    JSR sub_move_80_81_screen_address_down_one_line
    TYA
    SEC
    SBC #8
    TAY
; &274A referenced 1 time by &1A40
.end_routine_05
    RTS

; &274B referenced 10 times by &190C, &192E, &1968, &197C, &19BD, &19CB, &19F1, &1A08, &1A28, &1A2B
.sub_C1A4B
    DEY
    TYA
    AND #7
    CMP #7
    BNE end_routine_06
    LDA dest_screenaddr_zp
    SEC
    SBC #&80
    STA dest_screenaddr_zp
    LDA dest_screenaddr_zp + 1
    SBC #2
    STA dest_screenaddr_zp + 1
; ***************************************************************************************
; Adds 8 to y register - possibly something to do with screen writing routines
; 
; On Entry:
;     A: Unused
;     X: Unused
;     Y: Amount to increment by 8
; &2760 referenced 20 times by &1702, &1732, &17F3, &180A, &1830, &1853, &188C, &18CE, &1911, &1931, &1939, &1942, &1948, &195F, &1985, &19B7, &1A0B, &1A19, &26AF, &26BE
.sub_add_8_to_y_register
    TYA
    CLC
    ADC #8
    TAY
; &2765 referenced 1 time by &1A51
.end_routine_06
    RTS

; &2766 referenced 15 times by &1581, &1804, &1819, &1842, &187B, &1892, &18DF, &1959, &19D4, &19DC, &19E5, &19EB, &1A2E, &26B5, &26C4
.sub_C1A66
    TYA
    SEC
    SBC #8
    TAY
    RTS

; &276C referenced 2 times by &1025, &1552
.sub_C1A6C
    LDX #&11
; &276E referenced 1 time by &1A75
.loop_C1A6E
    LDA scene_and_score_zero_string_data,X
    JSR oswrch                                    ; Write character
    DEX
    BPL loop_C1A6E
    LDA scene_number_zp
    LSR A
    LSR A
    LSR A
    LSR A
    BEQ print_unknown_number_char_on_screen
    ORA #&30 ; '0'
; overlapping: BIT L09A9
    EQUB &2C

; &2782 referenced 1 time by &1A7D
.print_unknown_number_char_on_screen
    LDA #9
    JSR oswrch                                    ; Write character 9
    LDA scene_number_zp
    AND #&0F
    ORA #&30 ; '0'
    JSR oswrch                                    ; Write character
    JSR print_score_to_screen
    LDY #&ED
    LDX lives_remaining_zp
    BEQ no_more_mr_ee_lives_to_print
; &2799 referenced 1 time by &1AA8
.loop_print_mr_ee_remaining_lives_on_left
    TXA
    PHA
    LDX #2
    JSR write_mr_ee_right
    TYA
    SEC
    SBC #&12
    TAY
    PLA
    TAX
    DEX
    BNE loop_print_mr_ee_remaining_lives_on_left
; &27AA referenced 1 time by &1A97
.no_more_mr_ee_lives_to_print
    LDA extra_bitmap
    STA L0094
    LDY #5
    LDX #&2F ; '/'
    LDA #4
    STA zp_93_current_y_coord
; &27B6 referenced 1 time by &1ACC
.loop_C1AB6
    LDA #&0F
    LSR L0094
    BCC C1ABE
    LDA #&0C
; &27BE referenced 1 time by &1ABA
.C1ABE
    STA L0097
    LDA zp_93_current_y_coord
    JSR update_extra_letters_at_top_of_screen
    TXA
    SEC
    SBC #4
    TAX
    DEC zp_93_current_y_coord
    BPL loop_C1AB6
    LDX #&14
    LDY #0
; &27D2 referenced 1 time by &1AEE
.loop_draw_extra_box_lines_horizontal
    LDA #&0F
    STA screen_memory_30F1,Y
    STA screen_memory_35F2,Y
    LDA #0
    STA screen_memory_35F3,Y
    STA screen_memory_35F4,Y
    STA screen_memory_35F5,Y
    STA screen_memory_35F6,Y
    TYA
    CLC
    ADC #8
    TAY
    DEX
    BNE loop_draw_extra_box_lines_horizontal
    LDA #&E8
    STA dest_screenaddr_zp
    LDA #&30 ; '0'
    STA dest_screenaddr_zp + 1
    LDA #&90
    STA zp_82
    LDA #&31 ; '1'
    STA zp_83
    LDY #1
    LDX #&12
; &2804 referenced 1 time by &1B22
.loop_draw_extra_box_lines_vertical
    LDA #&0F
    STA (dest_screenaddr_zp),Y
    STA (zp_82),Y
    INY
    CPY #8
    BNE skip_move_row_down
    LDY #0
    JSR sub_move_80_81_screen_address_down_one_line
    LDA zp_82
    CLC
    ADC # SCREEN_LINE_OFFSET MOD 256
    STA zp_82
    LDA zp_83
    ADC # SCREEN_LINE_OFFSET DIV 256
    STA zp_83
; &2821 referenced 1 time by &1B0D
.skip_move_row_down
    DEX
    BNE loop_draw_extra_box_lines_vertical
    RTS

; ***************************************************************************************
; Updates realtime_maze_grid for a sprite that has moved into the maze cell found by
; get_maze_cell_from_xy.  Called for Mr Ee, from the apple code and from the monster
; code (when L0098 = 4).
;
; If the sprite is exactly on the cell, the cell is marked as tunnel, and if it holds
; a cherry the cherry is removed and remaining_cherry_count_zp reduced.
; If it is between cells, the passage it is in is marked open in both cells: to the
; right when the X offset is 4-7, and downwards when the Y offset is 2-7 (not 8).
;
; On Entry:
;     Y: Cell index from get_maze_cell_from_xy (row counted from 1)
;     zp_cell_x_offset, zp_cell_y_offset: from get_maze_cell_from_xy
;     zp_90_current_x_coord, zp_93_current_y_coord: sprite position
; On Exit:
;     L0000: 2 = cherry eaten, 0 = no cherry, bit 7 set = not exactly on a cell
;     A, X, Y corrupted
; &2825 referenced 3 times by &12D6, &1E59, &2261
.sub_check_for_eaten_cherries
    LDA zp_cell_x_offset
    ORA zp_cell_y_offset
    BNE C1B4D                                     ; Not exactly on the cell
    LDA realtime_maze_grid_offset_minus_16,Y
    ORA #1                                        ; Bit 0: the cell is now tunnel
    STA realtime_maze_grid_offset_minus_16,Y
    AND #2                                        ; Bit 1: cherry?
    STA L0000
    BEQ possible_skip_no_cherry_eaten
    LDA realtime_maze_grid_offset_minus_16,Y
    AND #&FD                                      ; Remove the cherry from the grid
    STA realtime_maze_grid_offset_minus_16,Y
    LDA zp_90_current_x_coord
    LSR A
    TAX
    LDY zp_93_current_y_coord
    JSR set_self_modified_code_NOP_JSR_0B3F_unknown_mod_2
    DEC remaining_cherry_count_zp
; &284C referenced 3 times by &1B37, &1B6E, &1B72
.possible_skip_no_cherry_eaten
    RTS

; &284D referenced 1 time by &1B29
.C1B4D
    SEC
    ROR L0000                                     ; Bit 7 set: not exactly on a cell
    LDA zp_cell_x_offset
    CMP #8
    BCS C1B6A
    CMP #4
    BCC C1B6A
    LDA realtime_maze_grid_offset_minus_16,Y      ; X offset 4-7: open this cell to the right ...
    ORA #&20 ; ' '
    STA realtime_maze_grid_offset_minus_16,Y
    LDA realtime_maze_grid_offset_minus_16+1,Y    ; ... and the cell on the right to the left
    ORA #&10
    STA realtime_maze_grid_offset_minus_16+1,Y
; &286A referenced 2 times by &1B54, &1B58
.C1B6A
    LDA zp_cell_y_offset
    CMP #2
    BCC possible_skip_no_cherry_eaten
    CMP #8
    BEQ possible_skip_no_cherry_eaten
    LDA realtime_maze_grid_offset_minus_16,Y      ; Y offset 2-7: open this cell downwards ...
    ORA #4
    STA realtime_maze_grid_offset_minus_16,Y
    LDA realtime_maze_grid,Y                      ; ... and the cell below upwards
    ORA #8
    STA realtime_maze_grid,Y
    RTS

; ***************************************************************************************
; Handles when fire key is pressed.  Note if the ball is already in flight or not
; available no action will happen
; 
; On Entry:
;     A: If non-zero user is pressing the first key
;     X: unused?
;     Y: unused?
; &2885 referenced 2 times by &1342, &1368
.handle_firing_the_the_ball_if_mree_has_it
    BEQ C1B9E
    LDA L001C
    BNE skip_no_ball_action_required
    LDA ball_state_zp
    BNE skip_no_ball_action_required
    LDA zp_mr_ee_direction
    AND #1
    ORA #&40 ; '@'
    STA ball_state_zp
    JSR calculate_ball_x_y_position_relative_to_mr_ee
    STX possible_temp_ball_x_coordinate_zp
    STY possible_temp_ball_y_coordinate_zp
; &289E referenced 1 time by &1B85
.C1B9E
    STA L001C
; &28A0 referenced 2 times by &1B89, &1B8D
.skip_no_ball_action_required
    RTS

; ***************************************************************************************
; For monsters that are currently in 'squishing' state (i.e. apple has squished them
; and they are currently moving down the screen), they will be moved down the screen
; (in sync with the apple in another routine
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Unused - Corrupted
;     Y: Unused - Corrupted?
; &28A1 referenced 3 times by &10D9, &10E1, &1138
.sub_update_and_squishing_monsters_on_screen
    LDX number_of_all_enemies_on_stack_zp
    BEQ possible_skip_sprint_print
    LDA #8
    STA y_sprite_length_zp                                     ; Stores 8 to y_sprite_length_zp
; &28A9 referenced 1 time by &1BDF
.loop_next_item
    LDA unknown_monster_data_1-1,X
    BPL skip_next_item
    TXA
    PHA
    LDA monster_stack_y_coord-1,X
    CLC
    ADC #2
    STA monster_stack_y_coord-1,X
    ADC #6
    TAY                                           ; Y=Y screen coordinate
    LDA unknown_monster_data_1-1,X
    AND #8
    ASL A
    ASL A
    ORA #&50 ; 'P'
    PHA
    STA source_spriteaddr_zp
    LDA #4
    STA source_spriteaddr_zp + 1
    LDA monster_stack_x_coord-1,X
    LSR A                                         ; A=(unused)
    TAX                                           ; X=X screen coordinate
    JSR write_pre_selected_sprite_to_screen_routine
    INY
    INY                                           ; Y=Y screen coordinate
    PLA                                           ; A=(unused)
    STA source_spriteaddr_zp
    JSR write_pre_selected_sprite_to_screen_routine
    PLA
    TAX
; &28DE referenced 1 time by &1BAC
.skip_next_item
    DEX
    BNE loop_next_item
    JSR restore_sprite_xy_length_offset_to_default_x18_x10
; &28E4 referenced 1 time by &1BA3
.possible_skip_sprint_print
    LDA mr_ee_status
    BPL mr_ee_not_squished_by_apple
    JSR sub_print_squished_mr_ee
    INC mr_ee_y_coord
    INC mr_ee_y_coord
    JSR sub_print_squished_mr_ee
; &28F2 referenced 1 time by &1BE6
.mr_ee_not_squished_by_apple
    LDX number_of_apples_on_screen_zp
    BNE C1BF7
    RTS

; &28F7 referenced 2 times by &1BF4, &1E00
.C1BF7
    TXA
    PHA
    LDA apple_x_coordinate,X
    STA zp_90_current_x_coord
    LDA game_pallet_data_4_or_apple_y_coord_minus_1,X
    STA zp_93_current_y_coord
    JSR get_maze_cell_from_xy
    LDA apple_status_data_minus_1,X
    STA zp_96_current_status_1
    CMP #&20 ; ' '
    BNE C1C15
    JSR write_apple_to_screen_using_90x_93y
    JMP C1CE0

; &2915 referenced 1 time by &1C0D
.C1C15
    BIT zp_96_current_status_1
    BMI C1C1C
    JMP C1D93

; &291C referenced 1 time by &1C17
.C1C1C
    INC L0026
    BIT zp_96_current_status_1
    BVC C1C50
    DEC zp_96_current_status_1
    LDA zp_96_current_status_1
    AND #&1F
    BEQ C1C37
    CMP #&10
    BNE C1C34
    JSR sub_C1E38
    JSR sub_C1E10
; &2934 referenced 1 time by &1C2C
.C1C34
    JMP update_apple_data_in_memory

; &2937 referenced 1 time by &1C28
.C1C37
    JSR sub_C1E10
; &293A referenced 1 time by &1D79
.C1C3A
    LDY number_of_apples_on_screen_zp
    LDA apple_x_coordinate,Y
    STA zp_90_current_x_coord
    LDA game_pallet_data_4_or_apple_y_coord_minus_1,Y
    STA zp_93_current_y_coord
    LDA apple_status_data_minus_1,Y
    STA zp_96_current_status_1
    DEC number_of_apples_on_screen_zp
    JMP update_apple_data_in_memory

; &2950 referenced 1 time by &1C20
.C1C50
    LDA L0092
    BEQ C1C68
    JSR write_apple_to_screen_using_90x_93y
    LDA L0092
    CMP #5
    BCS C1C60
    DEC zp_90_current_x_coord
; overlapping: BIT L90E6
    EQUB &2C

; &2960 referenced 1 time by &1C5B
.C1C60
    INC zp_90_current_x_coord
    JSR write_apple_to_screen_using_90x_93y
; &2965 referenced 1 time by &1CC2
.C1C65
    JMP update_apple_data_in_memory

; &2968 referenced 1 time by &1C52
.C1C68
    LDA L0095
    BNE C1C8D
    LDA zp_96_current_status_1
    CMP #&81
    BNE C1C7F
    TYA
    PHA
    LDA #2                                        ; Prepare sound call equivalent to SOUND ? <A>, <X>, <Y> A = Sound amplitude?
    LDX #&BE                                      ; X = Sound pitch
    LDY #&24                                      ; Y = Sound duration (DM
    JSR compile_sound_from_AXY_data               ; SOUND (what is in &70), 2, &BE, 36

    PLA
    TAY
; &297F referenced 1 time by &1C70
.C1C7F
    LDA L0094
    CMP #&0D
    BEQ C1CE0
    LDA realtime_maze_grid,Y
    LSR A
    BCC C1CE0
    INC zp_96_current_status_1
; &298D referenced 1 time by &1C6A
.C1C8D
    JSR sub_C1E52
    INC zp_93_current_y_coord
    INC zp_93_current_y_coord
    JSR write_apple_to_screen_using_90x_93y
    LDA mr_ee_status
    BNE C1CBB
    LDA mr_ee_y_coord
    SEC
    SBC zp_93_current_y_coord
    CMP #9
    BCS C1CBB
    LDA mr_ee_x_coord
    SEC
    SBC zp_90_current_x_coord
    CMP #&FC
    BCS C1CB1
    CMP #6
    BCS C1CBB
; &29B1 referenced 1 time by &1CAB
.C1CB1
    JSR sub_plot_mr_ee_on_screen
    JSR sub_print_squished_mr_ee
    LDA #&80
    STA mr_ee_status
; &29BB referenced 3 times by &1C99, &1CA2, &1CAF
.C1CBB
    LDX zp_90_current_x_coord
    LDY zp_93_current_y_coord
    JSR sub_C1E66
    BCC C1C65
    LDA apple_status_data_minus_1,X
    BMI C1CDC
    LDA #&DF
    STA apple_status_data_minus_1,X
    LDA game_pallet_data_4_or_apple_y_coord_minus_1,X
    TAY
    LDA apple_x_coordinate,X
    TAX
    JSR write_apple_to_screen_uncorrected
    JSR sub_C1E3F
; &29DC referenced 1 time by &1CC7
.C1CDC
    LDA #&82
    STA zp_96_current_status_1
; &29E0 referenced 3 times by &1C12, &1C83, &1C89
.C1CE0
    LDA #3
    LDX #&84
    LDY #4
    JSR compile_sound_from_AXY_data
    LDA #0
    STA L0098
    LDX number_of_all_enemies_on_stack_zp
    BEQ no_more_monsters_to_process_2
; &29F1 referenced 1 time by &1D3B
.loop_process_next_monster_2
    LDA unknown_monster_data_1-1,X
    BPL C1D3A
    STA zp_99_current_status_2
    LDA monster_stack_y_coord-1,X
    SEC
    SBC zp_93_current_y_coord
    CMP #&17
    BCS C1D3A
    LDA monster_stack_x_coord-1,X
    SBC zp_90_current_x_coord
    CMP #&FA
    BCS C1D0F
    CMP #8
    BCS C1D3A
; &2A0F referenced 1 time by &1D09
.C1D0F
    INC L0098
    TXA
    PHA
    LDA monster_stack_y_coord-1,X
    CLC
    ADC #8
    TAY                                           ; Y=Y screen coordinate
    LDA zp_99_current_status_2
    AND #8
    ASL A
    ASL A
    ORA #&50 ; 'P'
    STA source_spriteaddr_zp
    LDA #4
    STA source_spriteaddr_zp + 1
    LDA monster_stack_x_coord-1,X
    LSR A                                         ; A=(unused)
    TAX                                           ; X=X screen coordinate
    LSR y_sprite_length_zp
    JSR write_pre_selected_sprite_to_screen_routine
    JSR restore_sprite_xy_length_offset_to_default_x18_x10
    PLA
    TAX
    JSR sub_remove_monster_from_stack
; &2A3A referenced 3 times by &1CF4, &1D00, &1D0D
.C1D3A
    DEX
    BNE loop_process_next_monster_2
; &2A3D referenced 1 time by &1CEF
.no_more_monsters_to_process_2
    LDA mr_ee_status
    BPL C1D59
    LDA mr_ee_y_coord
    SEC
    SBC zp_93_current_y_coord
    CMP #&0D
    BCS C1D59
    LDA mr_ee_x_coord
    SEC
    SBC zp_90_current_x_coord
    CMP #&FA
    BCS C1D57
    CMP #8
    BCS C1D59
; &2A57 referenced 1 time by &1D51
.C1D57
    DEC mr_ee_status
; &2A59 referenced 3 times by &1D3F, &1D48, &1D55
.C1D59
    LDA zp_96_current_status_1
    CMP #&20 ; ' '
    BEQ C1D79
    LDA L0098
    BEQ C1D7C
    JSR write_apple_to_screen_using_90x_93y
    LDY L0098
    CPY #7
    BCC C1D6E
    LDY #6
; &2A6E referenced 1 time by &1D6A
.C1D6E
    LDA &47,Y
    LDY zp_93_current_y_coord
    JSR C2603
    JSR sub_C2596
; &2A79 referenced 1 time by &1D5D
.C1D79
    JMP C1C3A

; &2A7C referenced 1 time by &1D61
.C1D7C
    LDX #0
    LDA zp_96_current_status_1
    AND #&0F
    CMP #1
    BEQ C1D8E
; &2A86 referenced 1 time by &1DBD
.C1D86
    JSR write_apple_to_screen_using_90x_93y
    JSR sub_C1E38
    LDX #&DF
; &2A8E referenced 1 time by &1D84
.C1D8E
    STX zp_96_current_status_1
    JMP update_apple_data_in_memory

; &2A93 referenced 1 time by &1C19
.C1D93
    AND #&40 ; '@'
    BEQ C1DB9
    INC zp_96_current_status_1
    INC L0026
    LDA zp_96_current_status_1
    AND #7
    CMP #4
    BNE C1DAB
    JSR sub_C1E52
    INC zp_93_current_y_coord
    JSR write_apple_to_screen_using_90x_93y
; &2AAB referenced 1 time by &1DA1
.C1DAB
    LDA zp_96_current_status_1
    AND #&0F
    CMP #&0F
    BNE update_apple_data_in_memory
    LDA #&81
    STA zp_96_current_status_1
    BNE update_apple_data_in_memory
; &2AB9 referenced 1 time by &1D95
.C1DB9
    LDA L0094
    CMP #&0D
    BEQ C1D86
    LDA L0092
    CMP #5
    BCC C1DC6
    INY
; &2AC6 referenced 1 time by &1DC3
.C1DC6
    LDA realtime_maze_grid,Y
    LSR A
    BCC update_apple_data_in_memory
    LDA mr_ee_y_coord
    SEC
    SBC zp_93_current_y_coord
    CMP #&13
    BCS C1DE2
    LDA mr_ee_x_coord
    SEC
    SBC zp_90_current_x_coord
    CMP #8
    BCC update_apple_data_in_memory
    CMP #&FE
    BCS update_apple_data_in_memory
; &2AE2 referenced 1 time by &1DD3
.C1DE2
    LDA zp_96_current_status_1
    LSR A
    LDA #&40 ; '@'
    BCC C1DEA
    ASL A
; &2AEA referenced 1 time by &1DE7
.C1DEA
    STA zp_96_current_status_1
; &2AEC referenced 9 times by &1C34, &1C4D, &1C65, &1D90, &1DB1, &1DB7, &1DCA, &1DDC, &1DE0
.update_apple_data_in_memory
    PLA
    TAX
    LDA zp_90_current_x_coord
    STA apple_x_coordinate,X
    LDA zp_93_current_y_coord
    STA game_pallet_data_4_or_apple_y_coord_minus_1,X
    LDA zp_96_current_status_1
    STA apple_status_data_minus_1,X
    DEX
    BEQ C1E03
    JMP C1BF7

; &2B03 referenced 1 time by &1DFE
.C1E03
    RTS

; ***************************************************************************************
; Writes the full apple sprite to the screen at the x,y coordinates specified in &90,
; &93
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Unused - Corrupted?
;     Y: Unused - Corrupted?
; &2B04 referenced 8 times by &1C0F, &1C54, &1C62, &1C94, &1D63, &1D86, &1DA8, &1E5C
.write_apple_to_screen_using_90x_93y
    LDX zp_90_current_x_coord
    LDY zp_93_current_y_coord                     ; Y=Y screen coordinate
; ***************************************************************************************
; Writes the full apple sprite to the screen at the x,y coordinates specified.  X
; coordinate has not been corrected and will be shifted correctly
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Apple x position (uncorrected)
;     Y: Apple y position
; &2B08 referenced 2 times by &1085, &1CD6
.write_apple_to_screen_uncorrected
    TXA
    LSR A
    TAX                                           ; X=X screen coordinate
; ***************************************************************************************
; Writes the full apple sprite to the screen at the x,y coordinates specified.  X
; coordinate has already been shifted correctly
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Apple x position (already corrected)
;     Y: Apple y position
; &2B0B referenced 5 times by &1F37, &1F3B, &1FCE, &1FD2, &251A
.write_apple_to_screen_corrected
    LDA #1                                        ; Sprite 1 to write (apple?); A=sprite number
    JMP write_sprite_to_screen_routine

; &2B10 referenced 2 times by &1C31, &1C37
.sub_C1E10
    LDA zp_90_current_x_coord
    LSR A
    TAX
    DEX
    DEX
    LDA zp_93_current_y_coord
    CLC
    ADC #8
    TAY
    LDA #8
    STA y_sprite_length_zp
    JSR sub_C1E2D
    INX
    INX
    INX
    INX
    JSR sub_C1E2D
    JMP restore_sprite_xy_length_offset_to_default_x18_x10

; &2B2D referenced 2 times by &1E20, &1E27
.sub_C1E2D
    LDA #sprite_squashed_apple_half DIV 256
    STA source_spriteaddr_zp + 1
    LDA #sprite_squashed_apple_half MOD 256
    STA source_spriteaddr_zp
    JMP write_pre_selected_sprite_to_screen_routine

; &2B38 referenced 2 times by &1C2E, &1D89
.sub_C1E38
    LDX zp_90_current_x_coord
    LDY zp_93_current_y_coord                     ; Y=Y screen coordinate
    TXA
    LSR A
    TAX
; &2B3F referenced 1 time by &1CD9
.sub_C1E3F
    DEX                                           ; X=X screen coordinate
    LDA #&28 ; '('
    STA x_sprite_screen_offset_zp
    LDA #sprite_breaking_apple DIV 256
    STA source_spriteaddr_zp + 1
    LDA #sprite_breaking_apple MOD 256
    STA source_spriteaddr_zp
    JSR write_pre_selected_sprite_to_screen_routine
    JMP restore_sprite_xy_length_offset_to_default_x18_x10

; &2B52 referenced 2 times by &1C8D, &1DA3
.sub_C1E52
    LDA realtime_maze_grid_offset_minus_16,Y
    LSR A
    PHP
    BCC C1E5C
    JSR sub_check_for_eaten_cherries
; &2B5C referenced 1 time by &1E57
.C1E5C
    JSR write_apple_to_screen_using_90x_93y
    PLP
    BCS C1E63
    RTS

; &2B63 referenced 1 time by &1E60
.C1E63
    JMP C1999

; &2B66 referenced 3 times by &14D6, &1CBF, &2317
.sub_C1E66
    STX dest_screenaddr_zp
    LDX number_of_apples_on_screen_zp
    BEQ C1E88
; &2B6C referenced 1 time by &1E86
.loop_C1E6C
    TYA
    SEC
    SBC game_pallet_data_4_or_apple_y_coord_minus_1,X
    CMP #&F0
    BCC C1E85
    LDA dest_screenaddr_zp
    SEC
    SBC apple_x_coordinate,X
    CMP #8
    BCC C1E83
    CMP #&F9
    BCC C1E85
; &2B83 referenced 1 time by &1E7D
.C1E83
    SEC
    RTS

; &2B85 referenced 2 times by &1E73, &1E81
.C1E85
    DEX
    BNE loop_C1E6C
; &2B88 referenced 1 time by &1E6A
.C1E88
    CLC
    RTS

; &2B8A referenced 2 times by &14B2, &2309
.sub_C1E8A
    STX dest_screenaddr_zp
    LDX number_of_apples_on_screen_zp
    BEQ C1EAC
; &2B90 referenced 1 time by &1EAA
.loop_C1E90
    TYA
    SEC
    SBC game_pallet_data_4_or_apple_y_coord_minus_1,X
    CMP #&11
    BCS C1EA9
    LDA dest_screenaddr_zp
    SEC
    SBC apple_x_coordinate,X
    CMP #8
    BCC C1EA7
    CMP #&F9
    BCC C1EA9
; &2BA7 referenced 1 time by &1EA1
.C1EA7
    SEC
    RTS

; &2BA9 referenced 2 times by &1E97, &1EA5
.C1EA9
    DEX
    BNE loop_C1E90
; &2BAC referenced 1 time by &1E8E
.C1EAC
    CLC
    RTS

; &2BAE referenced 2 times by &13A0, &22D7
.sub_C1EAE
    STX L0086
    STY L0087
    STX L0088
; &2BB4 referenced 1 time by &1ED7
.C1EB4
    LDX number_of_apples_on_screen_zp
    BEQ C1EDC
; &2BB8 referenced 1 time by &1EDA
.C1EB8
    LDA apple_status_data_minus_1,X
    AND #&C0
    BNE C1ED9
    LDA L0087
    CMP game_pallet_data_4_or_apple_y_coord_minus_1,X
    BNE C1ED9
    LDA L0086
    SEC
    SBC apple_x_coordinate,X
    BEQ C1ED9
    CMP #9
    BCS C1ED9
    LDA apple_x_coordinate,X
    STA L0086
    BNE C1EB4
; &2BD9 referenced 4 times by &1EBD, &1EC4, &1ECC, &1ED0
.C1ED9
    DEX
    BNE C1EB8
; &2BDC referenced 1 time by &1EB6
.C1EDC
    LDA #0
    STA L008C
    LDX number_of_all_enemies_on_stack_zp
    BEQ no_more_monsters_to_process_3
; &2BE4 referenced 1 time by &1F01
.loop_process_next_monster_3
    LDA L0087
    CMP monster_stack_y_coord-1,X
    BNE C1F00
    LDA monster_stack_x_coord-1,X
    SEC
    SBC L0086
    CMP #&F0
    BCC C1F00
    LDA unknown_monster_data_1-1,X
    AND #&0C
    EOR #8
    ORA L008C
    STA L008C
; &2C00 referenced 2 times by &1EE9, &1EF3
.C1F00
    DEX
    BNE loop_process_next_monster_3
; &2C03 referenced 1 time by &1EE2
.no_more_monsters_to_process_3
    LDA L008C
    LDY L0086
    RTS

; &2C08 referenced 4 times by &13F0, &1F32, &1F3E, &22FB
.C1F08
    LDX number_of_apples_on_screen_zp
    BEQ C1F44
; &2C0C referenced 1 time by &1F42
.C1F0C
    LDA apple_status_data_minus_1,X
    BNE C1F41
    LDA L0087
    CMP game_pallet_data_4_or_apple_y_coord_minus_1,X
    BNE C1F41
    LDA L0088
    SEC
    SBC apple_x_coordinate,X
    CMP #2
    BEQ C1F41
    CMP #9
    BCS C1F41
    INC apple_status_data_minus_1,X
    LDA apple_x_coordinate,X
    STA L0088
    DEC apple_x_coordinate,X
    LSR A
    BCS C1F08
    TAX
    LDY L0087
    JSR write_apple_to_screen_corrected
    DEX
    JSR write_apple_to_screen_corrected
    JMP C1F08

; &2C41 referenced 4 times by &1F0F, &1F16, &1F20, &1F24
.C1F41
    DEX
    BNE C1F0C
; &2C44 referenced 1 time by &1F0A
.C1F44
    RTS

; &2C45 referenced 2 times by &1428, &22A5
.sub_C1F45
    STX L0086
    STY L0087
    STX L0088
; &2C4B referenced 1 time by &1F6E
.C1F4B
    LDX number_of_apples_on_screen_zp
    BEQ C1F73
; &2C4F referenced 1 time by &1F71
.C1F4F
    LDA apple_status_data_minus_1,X
    AND #&C0
    BNE C1F70
    LDA L0087
    CMP game_pallet_data_4_or_apple_y_coord_minus_1,X
    BNE C1F70
    LDA L0086
    SEC
    SBC apple_x_coordinate,X
    BEQ C1F70
    CMP #&F8
    BCC C1F70
    LDA apple_x_coordinate,X
    STA L0086
    BNE C1F4B
; &2C70 referenced 4 times by &1F54, &1F5B, &1F63, &1F67
.C1F70
    DEX
    BNE C1F4F
; &2C73 referenced 1 time by &1F4D
.C1F73
    LDA #0
    STA L008C
    LDX number_of_all_enemies_on_stack_zp
    BEQ no_more_monsters_to_process_4
; &2C7B referenced 1 time by &1F98
.loop_process_next_monster_4
    LDA L0087
    CMP monster_stack_y_coord-1,X
    BNE C1F97
    LDA monster_stack_x_coord-1,X
    SEC
    SBC L0086
    CMP #9
    BCS C1F97
    LDA unknown_monster_data_1-1,X
    AND #&0C
    EOR #8
    ORA L008C
    STA L008C
; &2C97 referenced 2 times by &1F80, &1F8A
.C1F97
    DEX
    BNE loop_process_next_monster_4
; &2C9A referenced 1 time by &1F79
.no_more_monsters_to_process_4
    LDA L008C
    LDY L0086
    RTS

; &2C9F referenced 4 times by &147B, &1FC9, &1FD5, &22C9
.C1F9F
    LDX number_of_apples_on_screen_zp
    BEQ C1FDB
; &2CA3 referenced 1 time by &1FD9
.C1FA3
    LDA apple_status_data_minus_1,X
    BNE C1FD8
    LDA L0087
    CMP game_pallet_data_4_or_apple_y_coord_minus_1,X
    BNE C1FD8
    LDA L0088
    SEC
    SBC apple_x_coordinate,X
    CMP #&FE
    BEQ C1FD8
    CMP #&F8
    BCC C1FD8
    INC apple_status_data_minus_1,X
    LDA apple_x_coordinate,X
    STA L0088
    INC apple_x_coordinate,X
    LSR A
    BCC C1F9F
    TAX
    LDY L0087
    JSR write_apple_to_screen_corrected
    INX
    JSR write_apple_to_screen_corrected
    JMP C1F9F

; &2CD8 referenced 4 times by &1FA6, &1FAD, &1FB7, &1FBB
.C1FD8
    DEX
    BNE C1FA3
; &2CDB referenced 1 time by &1FA1
.C1FDB
    RTS

; &2CDC referenced 3 times by &10FF, &1112, &124D
.sub_C1FDC
    LDA remaining_monsters_to_spawn_minus_1_zp
    BMI C2020
    LDA next_monster_release_timer_zp
    BNE C1FEF
    JSR get_random_number
    AND #&1F
    BNE C2020
    LDA #&30 ; '0'
    STA next_monster_release_timer_zp
; &2CEF referenced 1 time by &1FE2
.C1FEF
    DEC next_monster_release_timer_zp
    LDA next_monster_release_timer_zp
    AND #7
    BNE C2020
    LDX #&23 ; '#'                                ; X=X screen coordinate
    LDY #&81                                      ; Y=Y screen coordinate
    LDA #7                                        ; Sprite 7 to write (center_base); A=sprite number
    JSR write_sprite_to_screen_routine
    LDA next_monster_release_timer_zp
    BNE C201B
    DEC remaining_monsters_to_spawn_minus_1_zp
    BPL C2012
    LDA #7                                        ; Sprite 7 to write (center_base); A=sprite number
    JSR write_sprite_to_screen_routine
    LDA #2                                        ; Sprite 2 to write (bonus_base_graphic); A=sprite number
    JSR write_sprite_to_screen_routine
; &2D12 referenced 1 time by &2006
.C2012
    LDX #&46 ; 'F'
    LDY #&81
    LDA #3
    JSR sub_add_new_monster_to_stack
; &2D1B referenced 1 time by &2002
.C201B
    LDA #&18                                      ; A=sprite number
    JSR write_sprite_to_screen_routine
; &2D20 referenced 3 times by &1FDE, &1FE9, &1FF5
.C2020
    LDA strange_unused_score+1
    CMP #&50 ; 'P'
    BCC C202D
    SBC #&50 ; 'P'
    STA strange_unused_score+1
    JSR introduce_extra_monster_to_playscreen
; &2D2D referenced 1 time by &2024
.C202D
    LDA extra_monster_status_zp
    BMI C204D
    JSR get_random_number
    LSR A
    BNE C204D
    LDA extra_monster_status_zp
    JSR C2700
    LDA extra_monster_status_zp
    AND #7
    TAX
    INX
    CPX #5
    BNE C2048
    LDX #0
; &2D48 referenced 1 time by &2044
.C2048
    STX extra_monster_status_zp
    JSR sub_C26E8
; &2D4D referenced 2 times by &202F, &2035
.C204D
    LDA #&FF
    STA L0010
    LDX number_of_all_enemies_on_stack_zp
    BNE loop_process_next_monster_on_stack
    RTS

; &2D56 referenced 3 times by &2053, &209B, &2420
.loop_process_next_monster_on_stack
    TXA
    PHA
    JSR fetch_monster_and_get_maze_cell
    LDA zp_96_current_status_1
    BPL monster_is_active
    JMP this_monster_processing_complete

; &2D62 referenced 1 time by &205D
.monster_is_active
    AND #&0C
    STA L0098
    BIT remaining_monsters_to_spawn_minus_1_zp
    BVS C209E
    BPL C209E
    CMP #8
    BCS still_monsters_spawning
; &2D70 referenced 2 times by &207D, &20D7
.C2070
    JMP C2347

; &2D73 referenced 1 time by &206E
.still_monsters_spawning
    BNE C209E
    LDA remaining_monsters_to_spawn_minus_1_zp
    AND #&3F ; '?'
    BEQ C209E
    DEC next_monster_release_timer_zp
    BNE C2070
    DEC remaining_monsters_to_spawn_minus_1_zp
    LDA remaining_monsters_to_spawn_minus_1_zp
    AND #&3F ; '?'
    BEQ C209E
    LDA #&10
    STA next_monster_release_timer_zp
    LDX zp_90_current_x_coord
    LDY zp_93_current_y_coord
    LDA zp_96_current_status_1
    AND #3
    ORA #&0C
    JSR sub_add_new_monster_to_stack
    PLA
    TAX
    DEX
    BNE loop_process_next_monster_on_stack
    RTS

; &2D9E referenced 5 times by &2068, &206A, &2073, &2079, &2085
.C209E
    LDA remaining_monsters_to_spawn_minus_1_zp
    CMP #&FD
    BNE possible_monster_not_hit_by_ball
    LDA L0098
    CMP #&0C
    BNE possible_monster_not_hit_by_ball
    JSR sub_monster_hit_by_ball_sprite_print
    PLA
    TAX
    JMP C241D

; &2DB2 referenced 2 times by &20A2, &20A8
.possible_monster_not_hit_by_ball
    LDA zp_99_current_status_2
    BEQ C20D9
    LDA zp_96_current_status_1
    AND #8
    BEQ C20D5
    LDA zp_99_current_status_2
    CMP #1
    BEQ C20C6
    AND #7
    BNE C20D1
; &2DC6 referenced 1 time by &20C0
.C20C6
    JSR sub_print_or_erase_monster_on_screen
    DEC zp_99_current_status_2
    JSR sub_print_or_erase_monster_on_screen
; &2DCE referenced 1 time by &20D3
.loop_C20CE
    JMP check_for_mr_ee_collision_x

; &2DD1 referenced 1 time by &20C4
.C20D1
    DEC zp_99_current_status_2
    BPL loop_C20CE
; &2DD5 referenced 1 time by &20BA
.C20D5
    DEC zp_99_current_status_2
    BPL C2070
; &2DD9 referenced 1 time by &20B4
.C20D9
    LDA apple_status_data,Y
    CMP L0010
    BCS C20E2
    STA L0010
; &2DE2 referenced 1 time by &20DE
.C20E2
    LDX #0
    LDA L0092
    BEQ C20EC
    LDA #2
    BNE C20F2
; &2DEC referenced 1 time by &20E6
.C20EC
    LDX L0095
    BEQ C20FC
    LDX #2
; &2DF2 referenced 1 time by &20EA
.C20F2
    STA L00A0
    STA L00A1
    STX L00A2
    STX L00A3
    BNE C2110
; &2DFC referenced 1 time by &20EE
.C20FC
    LDX #3
    LDA realtime_maze_grid_offset_minus_16,Y
    LSR A
    LSR A
    STA dest_screenaddr_zp
; &2E05 referenced 1 time by &210E
.loop_C2105
    LSR dest_screenaddr_zp
    LDA #0
    ROL A
    ROL A
    STA L00A0,X
    DEX
    BPL loop_C2105
; &2E10 referenced 1 time by &20FA
.C2110
    LDA apple_status_data,Y
    LDX L0092
    BEQ C2124
    CMP L0621,Y
    BCC C211F
    INC L00A0
; overlapping: BIT LA1E6
    EQUB &2C

; &2E1F referenced 1 time by &211A
.C211F
    INC L00A1
    JMP C2151

; &2E24 referenced 1 time by &2115
.C2124
    LDX L0095
    BEQ C2135
    CMP possible_current_tunnel_brick_map,Y
    BCC C2130
    INC L00A3
; overlapping: BIT LA2E6
    EQUB &2C

; &2E30 referenced 1 time by &212B
.C2130
    INC L00A2
    JMP C2151

; &2E35 referenced 1 time by &2126
.C2135
    CMP L0621,Y
    BCC local_skip_1
    INC L00A0
; &2E3C referenced 1 time by &2138
.local_skip_1
    CMP apple_status_data_minus_1,Y
    BCC local_skip_2
    INC L00A1
; &2E43 referenced 1 time by &213F
.local_skip_2
    CMP L0610,Y
    BCC local_skip_3
    INC L00A2
; &2E4A referenced 1 time by &2146
.local_skip_3
    CMP possible_current_tunnel_brick_map,Y
    BCC C2151
    INC L00A3
; &2E51 referenced 3 times by &2121, &2132, &214D
.C2151
    TYA
    PHA
    JSR sub_print_or_erase_monster_on_screen
    STY L00A5
    PLA
    TAY
    LDA L0092
    ORA L0095
    BEQ C2169
    LDA zp_96_current_status_1
    AND #&10
    BNE C21D6
; &2E66 referenced 1 time by &21D8
.C2166
    JMP C225B

; &2E69 referenced 1 time by &215E
.C2169
    LDA zp_96_current_status_1
    AND #&2C ; ','
    CMP #&20 ; ' '
    BNE C217F
    LDA zp_96_current_status_1
    EOR #&24 ; '$'
    STA zp_96_current_status_1
    AND #&0C
    STA L0098
    LDA #&0A
    STA zp_99_current_status_2
; &2E7F referenced 1 time by &216F
.C217F
    LDA L0098
    CMP #4
    BNE C21D6
    LDA zp_96_current_status_1
    AND #3
; &2E89 referenced 2 times by &21AE, &21B6
.C2189
    LDX mr_ee_x_coord
    CPX zp_90_current_x_coord
    BCS C2197
    CMP #0
    BEQ C21A6
    LDX #1
    BNE C21BF
; &2E97 referenced 1 time by &218D
.C2197
    LDX L0091
    CPX #&0B
    BEQ C21A5
    CMP #1
    BEQ C21A6
    LDX #0
    BEQ C21BF
; &2EA5 referenced 1 time by &219B
.C21A5
    TXA
; &2EA6 referenced 2 times by &2191, &219F
.C21A6
    LDX zp_93_current_y_coord
    CPX mr_ee_y_coord
    BCS C21B4
; &2EAC referenced 1 time by &21BB
.loop_C21AC
    CMP #2
    BEQ C2189
    LDX #3
    BNE C21BF
; &2EB4 referenced 1 time by &21AA
.C21B4
    CMP #3
    BEQ C2189
    LDX L0094
    DEX
    BEQ loop_C21AC
    LDX #2
; &2EBF referenced 3 times by &2195, &21A3, &21B2
.C21BF
    LDA L00A0,X
    AND #2
    BNE C21C8
    JMP C2238

; &2EC8 referenced 1 time by &21C3
.C21C8
    LDA zp_96_current_status_1
    EOR #4
    STA zp_96_current_status_1
    LDA #0
    STA L0098
    LDA #&0A
    STA zp_99_current_status_2
; &2ED6 referenced 2 times by &2164, &2183
.C21D6
    LDA L0094
    BEQ C2166
    LDA L0098
    BNE C21E2
    BIT zp_96_current_status_1
    BVS C220F
; &2EE2 referenced 1 time by &21DC
.C21E2
    CMP #8
    BNE C21F4
    LDA ball_state_zp
    BNE C21F4
    LDA apple_status_data,Y
    CMP L0010
    BNE C21F4
    LDA #2
; overlapping: BIT L03A9
    EQUB &2C

; &2EF4 referenced 3 times by &21E4, &21E8, &21EF
.C21F4
    LDA #3
    LDX #3
; &2EF8 referenced 1 time by &21FD
.loop_C21F8
    CMP L00A0,X
    BEQ C2201
    DEX
    BPL loop_C21F8
    EOR #1
; &2F01 referenced 2 times by &21FA, &220B
.C2201
    PHA
    JSR get_random_number
    AND #3
    TAX
    PLA
    CMP L00A0,X
    BNE C2201
    BEQ C2238
; &2F0F referenced 1 time by &21E0
.C220F
    LDA zp_96_current_status_1
    AND #3
    EOR #1
    STA L00A4
    LDX #3
; &2F19 referenced 1 time by &2224
.loop_C2219
    CPX L00A4
    BEQ C2223
    LDA L00A0,X
    AND #2
    BNE C2228
; &2F23 referenced 1 time by &221B
.C2223
    DEX
    BPL loop_C2219
    BMI C223A
; &2F28 referenced 3 times by &2221, &222F, &2236
.C2228
    JSR get_random_number
    AND #3
    CMP L00A4
    BEQ C2228
    TAX
    LDA L00A0,X
    AND #2
    BEQ C2228
; &2F38 referenced 2 times by &21C5, &220D
.C2238
    STX L00A4
; &2F3A referenced 1 time by &2226
.C223A
    LDA L0098
    BNE C2253
    JSR get_random_number
    CMP incrementing_counter_during_level_starting_at_scenenumber_plus_2_zp
    BCS C2253
    LDA zp_96_current_status_1
    AND #&10
    LSR A
    LSR A
    LSR A
    LSR A
    EOR zp_96_current_status_1                    ; Sprite &19 to write (enemy left)
    ORA #&20 ; ' '
    STA zp_96_current_status_1
; &2F53 referenced 2 times by &223C, &2243
.C2253
    LDA zp_96_current_status_1
    AND #&FC
    ORA L00A4
    STA zp_96_current_status_1
; &2F5B referenced 1 time by &2166
.C225B
    LDA L0098
    CMP #4
    BNE C228F
    JSR sub_check_for_eaten_cherries
    LDY L00A5
    LDA zp_90_current_x_coord
    LSR A
    LDA zp_96_current_status_1
    AND #3
    BNE C2277
    BCC C2274
    JSR sub_C1863
; &2F74 referenced 1 time by &226F
.C2274
    JMP C228F

; &2F77 referenced 1 time by &226D
.C2277
    TAX
    DEX
    BNE C2283
    BCS C2280
    JSR sub_C17DC
; &2F80 referenced 1 time by &227B
.C2280
    JMP C228F

; &2F83 referenced 1 time by &2279
.C2283
    DEX
    BNE C228C
    JSR sub_C18F5
    JMP C228F

; &2F8C referenced 1 time by &2284
.C228C
    JSR C1999
; &2F8F referenced 4 times by &225F, &2274, &2280, &2289
.C228F
    LDX zp_90_current_x_coord
    LDY zp_93_current_y_coord
    LDA L0098
    AND #8
    PHA
    LDA zp_96_current_status_1
    AND #&EF
    STA zp_96_current_status_1
    AND #3
    BNE C22D0
    PLA
    BNE C22CC
    JSR sub_C1F45
    CPY #&82
    BEQ C2326
    CPY L0088
    BEQ C22CC
    CMP #8
    BCS C2326
    LDA L0087
    CMP mr_ee_y_coord
    BNE C22C3
    LDA mr_ee_x_coord
    SEC
    SBC L0086
    CMP #9
    BCC C2326
; &2FC3 referenced 1 time by &22B8
.C22C3
    LDA main_game_timer_counter_zp
    LSR A
    LSR A
    BCC C2326
    JSR C1F9F
; &2FCC referenced 2 times by &22A3, &22AE
.C22CC
    INC zp_90_current_x_coord
    BNE C232C
; &2FD0 referenced 1 time by &22A0
.C22D0
    CMP #1
    BNE C2302
    PLA
    BNE C22FE
    JSR sub_C1EAE
    CPY #&14
    BEQ C2326
    CPY L0088
    BEQ C22FE
    CMP #8
    BCS C2326
    LDA L0087
    CMP mr_ee_y_coord
    BNE C22F5
    LDA mr_ee_x_coord
    SEC
    SBC L0086
    CMP #&F8
    BCS C2326
; &2FF5 referenced 1 time by &22EA
.C22F5
    LDA main_game_timer_counter_zp
    LSR A
    LSR A
    BCC C2326
    JSR C1F08
; &2FFE referenced 2 times by &22D5, &22E0
.C22FE
    DEC zp_90_current_x_coord
    BNE C232C
; &3002 referenced 1 time by &22D2
.C2302
    CMP #2
    BNE C2314
    PLA
    BNE C230E
    JSR sub_C1E8A
    BCS C2326
; &300E referenced 1 time by &2307
.C230E
    DEC zp_93_current_y_coord
    DEC zp_93_current_y_coord
    BNE C232C
; &3014 referenced 1 time by &2304
.C2314
    PLA
    BNE C231C
    JSR sub_C1E66
    BCS C2326
; &301C referenced 1 time by &2315
.C231C
    INC zp_93_current_y_coord
    INC zp_93_current_y_coord
    LDA zp_93_current_y_coord
    CMP #&15
    BNE C232C
; &3026 referenced 10 times by &22AA, &22B2, &22C1, &22C7, &22DC, &22E4, &22F3, &22F9, &230C, &231A
.C2326
    LDA zp_96_current_status_1
    ORA #&10
    STA zp_96_current_status_1
; &302C referenced 4 times by &22CE, &2300, &2312, &2324
.C232C
    LDA L0098
    BNE possible_update_a_monster
    JSR get_random_number
    LSR A
    BNE possible_update_a_monster
    LDX #&40 ; '@'
    LDA zp_96_current_status_1
    AND #&10
    BEQ C233F
    INX
; &303F referenced 1 time by &233C
.C233F
    TXA
    EOR zp_96_current_status_1
    STA zp_96_current_status_1
; &3044 referenced 2 times by &232E, &2334
.possible_update_a_monster
    JSR sub_print_or_erase_monster_on_screen
; &3047 referenced 1 time by &2070
.C2347
    LDX number_of_apples_on_screen_zp
    BNE C234E
    JMP check_for_mr_ee_collision_x

; &304E referenced 2 times by &2349, &23E8
.C234E
    TXA
    PHA
    LDA zp_96_current_status_1
    AND #8
    BEQ C238D
    LDA apple_status_data_minus_1,X
    AND #&C0
    CMP #&C0
    BEQ C238D
    LDA apple_x_coordinate,X
    SEC
    SBC zp_90_current_x_coord
    CMP #4
    BCC C236D
    CMP #&FD
    BCC C238D
; &306D referenced 1 time by &2367
.C236D
    LDA game_pallet_data_4_or_apple_y_coord_minus_1,X
    SEC
    SBC zp_93_current_y_coord
    CMP #4
    BCC ghost_possible_chomping_apples_sprint_print
    CMP #&FD
    BCC C238D
; &307B referenced 1 time by &2375
.ghost_possible_chomping_apples_sprint_print
    LDA #&20 ; ' '
    STA apple_status_data_minus_1,X
    JSR sub_print_or_erase_monster_on_screen
    LDA #&2F ; '/'
    STA zp_99_current_status_2
    JSR sub_print_or_erase_monster_on_screen
    JMP C23E3

; &308D referenced 4 times by &2354, &235D, &236B, &2379
.C238D
    LDA zp_96_current_status_1
    AND #&0B
    CMP #&0A
    BEQ C23E3
    LDA apple_status_data_minus_1,X
    AND #&C0
    CMP #&80
    BNE C23E3
    LDA zp_93_current_y_coord
    SEC
    SBC game_pallet_data_4_or_apple_y_coord_minus_1,X
    CMP #7
    BCS C23E3
    LDA zp_90_current_x_coord
    SBC apple_x_coordinate,X
    CMP #&FA
    BCS enemy_squished_by_apple_detected_sprite_print
    CMP #8
    BCS C23E3
; &30B5 referenced 1 time by &23AF
.enemy_squished_by_apple_detected_sprite_print
    JSR sub_print_or_erase_monster_on_screen
    JSR C24BF
    LDA zp_96_current_status_1
    ORA #&80
    STA zp_96_current_status_1
    AND #8
    ASL A
    ASL A
    ORA #&50 ; 'P'
    STA source_spriteaddr_zp
    LDA #4
    STA source_spriteaddr_zp + 1
    ASL A
    STA y_sprite_length_zp
    LDA zp_90_current_x_coord
    LSR A
    TAX                                           ; X=X screen coordinate
    LDA zp_93_current_y_coord
    CLC
    ADC #8                                        ; A=(unused)
    TAY                                           ; Y=Y screen coordinate
    JSR write_pre_selected_sprite_to_screen_routine
    JSR restore_sprite_xy_length_offset_to_default_x18_x10
    PLA
    BNE check_for_mr_ee_collision_x
; &30E3 referenced 5 times by &238A, &2393, &239C, &23A6, &23B3
.C23E3
    PLA
    TAX
    DEX
    BEQ check_for_mr_ee_collision_x
    JMP C234E

; &30EB referenced 4 times by &20CE, &234B, &23E1, &23E6
.check_for_mr_ee_collision_x
    LDA mr_ee_x_coord
    SEC
    SBC zp_90_current_x_coord
    CMP #4
; &30F1 referenced 1 time by &1AD4
    BCC check_for_mr_ee_collision_y
    CMP #&FD
    BCC this_monster_processing_complete
; &30F8 referenced 1 time by &23F2
.check_for_mr_ee_collision_y
    LDA mr_ee_y_coord
    SEC
    SBC zp_93_current_y_coord
    CMP #&0C
    BCC monster_has_collided_with_mr_ee
    CMP #&F5
    BCC this_monster_processing_complete
; &3105 referenced 1 time by &23FF
.monster_has_collided_with_mr_ee
    INC mr_ee_status                              ; Mr EE status now = 1 (died)
; &3107 referenced 3 times by &205F, &23F6, &2403
.this_monster_processing_complete
    PLA
    TAX
    LDA zp_90_current_x_coord
    STA monster_stack_x_coord-1,X
    LDA zp_93_current_y_coord
    STA monster_stack_y_coord-1,X
    LDA zp_96_current_status_1
    STA unknown_monster_data_1-1,X
    LDA zp_99_current_status_2
    STA unknown_monster_data_2-1,X
; &311D referenced 1 time by &20AF
.C241D
    DEX
    BEQ all_monsters_processed
    JMP loop_process_next_monster_on_stack

; &3123 referenced 1 time by &241E
.all_monsters_processed
    RTS

; ***************************************************************************************
; Adds a new monster to the stack, increments the monster count
; 
; On Entry:
;     A: Monster status?
;     X: Monster X coord?
;     Y: Monster Y coord
; &3124 referenced 3 times by &2018, &2095, &2490
.sub_add_new_monster_to_stack
    STX zp_90_current_x_coord
    STY zp_93_current_y_coord
    STA zp_96_current_status_1
    LDX number_of_all_enemies_on_stack_zp
    INC number_of_all_enemies_on_stack_zp
    STA unknown_monster_data_1,X
    TYA
    STA monster_stack_y_coord,X
    LDA zp_90_current_x_coord
    STA monster_stack_x_coord,X
    LDA #0
    STA unknown_monster_data_2,X
    STA zp_99_current_status_2
; &3141 referenced 13 times by &11F0, &13E3, &13E8, &146E, &1473, &20C6, &20CB, &2153, &2344, &2380, &2387, &23B5, &24B3
.sub_print_or_erase_monster_on_screen
    LDA zp_90_current_x_coord
    LSR A
    TAX
    LDA zp_96_current_status_1
    AND #8
    BEQ C2458
    LDA zp_99_current_status_2
    BEQ C2458
    AND #8
    LSR A
    LSR A
    LSR A
    ORA #4
    BNE C2477
; &3158 referenced 2 times by &2449, &244D
.C2458
    LDA zp_96_current_status_1
    AND #3
    STA dest_screenaddr_zp
    LDA zp_96_current_status_1
    AND #&0C
    CMP #8
    BEQ C2496
    TAY
    LDA #&10
    CPY #&0C
    BEQ C2475
    LDA #&18
    CPY #4
    BNE C2475
    LDA #&14
; &3175 referenced 2 times by &246B, &2471
.C2475
    ORA dest_screenaddr_zp                     ; A=sprite number
; &3177 referenced 2 times by &2456, &24AE
.C2477
    LDY zp_93_current_y_coord                     ; Y=Y screen coordinate
    JMP write_sprite_to_screen_routine

; ***************************************************************************************
; Moves one of ther E X T R A monsters into the playscreen.  Not much else known about
; it yet
; 
; On Entry:
;     A: ???
;     X: ???
;     Y: ???
; &317C referenced 2 times by &129D, &202A
.introduce_extra_monster_to_playscreen
    LDA extra_monster_status_zp
    BMI skip_ghost_and_extra_checks_checks_complete
    ORA #&80
    STA extra_monster_status_zp
    AND #7
    ASL A
    ASL A
    ASL A
    ADC #&3C ; '<'
    TAX
    LDY #3
    LDA #&0B
    JSR sub_add_new_monster_to_stack
    DEY
    STY zp_93_current_y_coord
; &3196 referenced 1 time by &2464
.C2496
    LDA #&3C ; '<'
    BIT extra_monster_status_zp
    BVS C249E
    LDA #&3F ; '?'
; &319E referenced 1 time by &249A
.C249E
    STA L0097
    INX
    LDY zp_93_current_y_coord
    INY
    INY
    INY
    LDA extra_monster_status_zp
    JSR update_extra_letters_at_top_of_screen
    DEX
    LDA #3
    BNE C2477
; &31B0 referenced 2 times by &1783, &20AA
.sub_monster_hit_by_ball_sprite_print
    JSR sub_remove_monster_from_stack
    JSR sub_print_or_erase_monster_on_screen
    LDA zp_96_current_status_1
    AND #8
    BEQ C24BF
    JSR sub_C251A
; &31BF referenced 2 times by &23B8, &24BA
.C24BF
    LDA zp_96_current_status_1
    AND #&0C
    CMP #8
    BEQ C24ED
    BCC C24E2
    DEC number_of_active_ghosts
    BNE skip_ghost_and_extra_checks_checks_complete
; &31CD referenced 1 time by &2517
.restore_pallet_from_red
    LDA game_pallet_brick_color_background
    STA &FE21                                      ; BBC video ula palette
    LDA game_pallet_brick_color_foreground
    STA &FE21                                      ; BBC video ula palette
    LDA #&FD
    STA remaining_monsters_to_spawn_minus_1_zp
    INC incrementing_counter_during_level_starting_at_scenenumber_plus_2_zp
    JMP C259E

; &31E2 referenced 1 time by &24C7
.C24E2
    DEC number_of_normal_monsters_remaining_minus_1
    LDA number_of_normal_monsters_remaining_minus_1
    CMP #2
    BCS skip_ghost_and_extra_checks_checks_complete
    INC incrementing_counter_during_level_starting_at_scenenumber_plus_2_zp
; &31EC referenced 3 times by &247E, &24CB, &24E8
.skip_ghost_and_extra_checks_checks_complete
    RTS

; &31ED referenced 1 time by &24C5
.C24ED
    LDA extra_monster_status_zp
    AND #7
    STA extra_monster_status_zp
    TAX
    LDA #&20 ; ' '
; &31F6 referenced 1 time by &24F8
.loop_C24F6
    LSR A
    DEX
    BPL loop_C24F6
    ORA extra_bitmap
    STA extra_bitmap
    LDA extra_monster_status_zp
    ASL A
    ASL A
    ADC #&1F
    TAX
    LDY #5
    LDA #&0C
    STA L0097
    LDA extra_monster_status_zp
    JSR update_extra_letters_at_top_of_screen
    JSR sub_C26E8
    BIT remaining_monsters_to_spawn_minus_1_zp
    BVS C2519
    BMI restore_pallet_from_red
; &3219 referenced 1 time by &2515
.C2519
    RTS

; &321A referenced 1 time by &24BC
.sub_C251A
    JSR write_apple_to_screen_corrected
    STX dest_screenaddr_zp
    LDX number_of_apples_on_screen_zp
    LDA dest_screenaddr_zp
    ASL A
    STA L08B0,X
    TYA
    STA L0610,X
    LDA #0
    STA apple_status_data,X
    INC number_of_apples_on_screen_zp
    RTS

; ***************************************************************************************
; Removes monster from stack by copying the last monster on stack over the monster to
; be removed and decrementing monster count
; 
; On Entry:
;     X: Stack index of monster to remove
; &3233 referenced 2 times by &1D37, &24B0
.sub_remove_monster_from_stack
    LDY number_of_all_enemies_on_stack_zp
    LDA monster_stack_x_coord-1,Y
    STA monster_stack_x_coord-1,X
    LDA monster_stack_y_coord-1,Y
    STA monster_stack_y_coord-1,X
    LDA unknown_monster_data_1-1,Y
    STA unknown_monster_data_1-1,X
    LDA unknown_monster_data_2-1,Y
    STA unknown_monster_data_2-1,X
    DEC number_of_all_enemies_on_stack_zp
    RTS

; ***************************************************************************************
; Reads monster data from the stack and places in registers ready for printing
; 
; On Entry:
;     X: Stack index of monster data to copy
; &3250 referenced 2 times by &175D, &2565
.get_monster_data_off_stack
    LDA monster_stack_x_coord-1,X
    STA zp_90_current_x_coord
    LDA monster_stack_y_coord-1,X
    STA zp_93_current_y_coord
    LDA unknown_monster_data_1-1,X
    STA zp_96_current_status_1
    LDA unknown_monster_data_2-1,X
    STA zp_99_current_status_2
    RTS

; ***************************************************************************************
; Copies a monster's data off the stack, then finds the maze cell it is in.
;
; On Entry:
;     X: Stack index of monster data to copy
; On Exit:
;     As get_maze_cell_from_xy
; &3265 referenced 4 times by &11ED, &13D2, &145D, &2058
.fetch_monster_and_get_maze_cell
    JSR get_monster_data_off_stack
; ***************************************************************************************
; Finds the maze cell that a sprite position is in.  A cell is 10 X units wide and
; 18 (&12) Y units high.  The top left cell is at X = 20 (&14), Y = 21 (&15).
;
; On Entry:
;     zp_90_current_x_coord: X coordinate (as mr_ee_x_coord)
;     zp_93_current_y_coord: Y coordinate (as mr_ee_y_coord)
; On Exit:
;     Y: Cell index for realtime_maze_grid_offset_minus_16 (row counted from 1)
;     zp_cell_column, zp_cell_row_plus_1: The cell
;     zp_cell_x_offset, zp_cell_y_offset: Position within the cell, both 0 when the
;         sprite is exactly on the cell
;     A corrupted
; &3268 referenced 2 times by &12D1, &1C03
.get_maze_cell_from_xy
    LDA #&FF
    STA zp_cell_column
    STA zp_cell_row_plus_1
    LDA zp_90_current_x_coord
    SEC
    SBC #&14                                      ; X - 20
; &3273 referenced 1 time by &2577
.loop_local_monster_maths_1
    INC zp_cell_column                            ; Divide by 10: column = (X - 20) DIV 10
    SBC #&0A
    BCS loop_local_monster_maths_1
    ADC #&0A
    STA zp_cell_x_offset                          ; (X - 20) MOD 10
    LDA zp_93_current_y_coord
    SEC
    SBC #3                                        ; Y - 3
; &3282 referenced 1 time by &2586
.loop_local_monster_maths_2
    INC zp_cell_row_plus_1                        ; Divide by 18: row + 1 = (Y - 3) DIV 18
    SBC #&12
    BCS loop_local_monster_maths_2
    ADC #&12
    STA zp_cell_y_offset                          ; (Y - 3) MOD 18
    LDA zp_cell_row_plus_1
    ASL A
    ASL A
    ASL A
    ASL A
    ORA zp_cell_column
    TAY                                           ; Y = (row + 1)*16 + column
    RTS

; &3296 referenced 1 time by &1D76
.sub_C2596
    LDA L000C
    BEQ local_finished_rts
    CMP #&55 ; 'U'
    BCS local_finished_rts
; &329E referenced 1 time by &24DF
.C259E
    LDA #1
    STA L000B
    LDA number_of_normal_monsters_remaining_minus_1
    CMP #2
    BCC C25AE
    LDA number_of_all_enemies_on_stack_zp
    CMP #4
    BCC C25B0
; &32AE referenced 1 time by &25A6
.C25AE
    DEC L000B
; &32B0 referenced 1 time by &25AC
.C25B0
    LDA #&39 ; '9'
; ***************************************************************************************
; Plays a sound - not yet sure what it does but it does use accumulator
; 
; On Entry:
;     A: Used by something
; &32B2 referenced 4 times by &111B, &1131, &12A2, &1612
.flush_all_sound_channels
    STA L000C
    TXA
    PHA
; &32B6 referenced 1 time by &25C2
.loop_possible_flush_all_sound_channels
    INC zp_70_sound_channel
    LDA #0
    TAY
    JSR compile_sound_from_AXY_data
    LDA zp_70_sound_channel
    CMP #&13
    BNE loop_possible_flush_all_sound_channels
    LDA #&11
    STA zp_70_sound_channel
    PLA
    TAX
; &32CA referenced 2 times by &2598, &259C
.local_finished_rts
    RTS

; ***************************************************************************************
; EOR - Prints or erases squished mr ee sprite to screen
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Unused - Corrupted
;     Y: Unused - Corrupted
; &32CB referenced 4 times by &116E, &1BE8, &1BEF, &1CB4
.sub_print_squished_mr_ee
    LSR y_sprite_length_zp
    LDA #5
    STA source_spriteaddr_zp + 1
    LDA #&B0
    STA source_spriteaddr_zp
    LDA mr_ee_y_coord
    CLC
    ADC #6
    TAY                                           ; Y=Y screen coordinate
    LDA mr_ee_x_coord
    LSR A                                         ; A=(unused)
    TAX                                           ; X=X screen coordinate
    JSR write_pre_selected_sprite_to_screen_routine
    JMP restore_sprite_xy_length_offset_to_default_x18_x10

; ***************************************************************************************
; Returns a pseudo-random number.  zp_random_seed is a 40-bit shift register
; (&2A = lowest byte); each step shifts it left one bit, feeding in bit 19 EOR bit 32.
; Eight steps are done, so all 8 bits of the result are new.
;
; On Exit:
;     A: Random number (0-255)
;     X, Y preserved
; &32E5 referenced 9 times by &1031, &1050, &1681, &1FE4, &2031, &2202, &2228, &223E, &2330
.get_random_number
    TYA
    PHA
    LDY #8                                        ; 8 steps
; &32E9 referenced 1 time by &25FC
.loop_C25E9
    LDA zp_random_seed+2
    LSR A
    LSR A
    LSR A                                         ; Bit 3 of &2C (bit 19) ...
    EOR zp_random_seed+4                          ; ... EOR bit 0 of &2E (bit 32)
    ROR A                                         ; into carry
    ROL zp_random_seed                            ; Shift the 40 bits left, carry into bit 0
    ROL zp_random_seed+1
    ROL zp_random_seed+2
    ROL zp_random_seed+3
    ROL zp_random_seed+4
    DEY
    BNE loop_C25E9
    PLA
    TAY
    LDA zp_random_seed
    RTS

; &3303 referenced 4 times by &1290, &1316, &178E, &1D73
.C2603
    STA dest_screenaddr_zp
    STX dest_screenaddr_zp + 1
    TAX
    LDA #0
    JSR increment_score
    LDX #3
; &330F referenced 1 time by &2614
.loop_C260F
    LDA unknown_counter,X
    BEQ C2617
    DEX
    BPL loop_C260F
    RTS

; &3317 referenced 1 time by &2611
.C2617
    LDA dest_screenaddr_zp
    STA L0038,X
    TYA
    STA L0034,X
    LDA dest_screenaddr_zp + 1
    STA L0030,X
    LDA #&2D ; '-'
    STA unknown_counter,X
    LDX dest_screenaddr_zp + 1
    LDA dest_screenaddr_zp
; &332A referenced 1 time by &166B
.sub_C262A
    PHA
    INY
    INY
    INY
    INY
    LDA #8
    STA x_sprite_screen_offset_zp
    STA y_sprite_length_zp
    DEX
    PLA
    PHA
    LSR A
    LSR A
    LSR A
    LSR A
    BEQ C2642
    DEX
    JSR sub_C265B
; &3342 referenced 1 time by &263C
.C2642
    PLA
    AND #&0F
    JSR sub_C265B
    JSR sub_C2659
    LDA #0
    JSR sub_C2659
; &3350 referenced 8 times by &0B77, &0D94, &1BE1, &1D32, &1E2A, &1E4F, &23DD, &25E2
.restore_sprite_xy_length_offset_to_default_x18_x10
    LDA #&18                                      ; Stores &18 (24) to x_sprite_screen_offset_zp
    STA x_sprite_screen_offset_zp
    LDA #&10                                      ; Stores &10 (16) to y_sprite_length_zp
    STA y_sprite_length_zp
    RTS

; &3359 referenced 2 times by &2648, &264D
.sub_C2659
    LDA #0
; &335B referenced 2 times by &263F, &2645
.sub_C265B
    ASL A
    ASL A
    ASL A
    ASL A
    CLC
    ADC #&10
    STA source_spriteaddr_zp
    LDA #5                                        ; A=(unused)
    STA source_spriteaddr_zp + 1
    JSR write_pre_selected_sprite_to_screen_routine
    INX
    INX
    RTS

; ***************************************************************************************
; Routine that fires Mr.EEs ball
; 
; On Entry:
;     A: Unused - Returns non-zero garbage
;     X: Unused - Returns balls X coordinate
;     Y: Unused - Returns balls Y coordinate
; &336E referenced 3 times by &1569, &1B97, &2695
.calculate_ball_x_y_position_relative_to_mr_ee
    LDA mr_ee_x_coord
    LSR A
    TAX
    INX
    INX
    LDA mr_ee_y_coord
    CLC
    ADC #8
    LDY zp_mr_ee_direction
    BNE mr_ee_direction_right_up_or_down
    INX
    BNE skip_end_ball_pos_calculation
; &3380 referenced 1 time by &267B
.mr_ee_direction_right_up_or_down
    DEY
    BNE mr_ee_direction_up_or_down
    DEX
    DEX
    DEX
    BNE skip_end_ball_pos_calculation
; &3388 referenced 1 time by &2681
.mr_ee_direction_up_or_down
    DEY
    BNE mr_ee_direction_down
    SEC
    SBC #9
    BNE skip_end_ball_pos_calculation
; &3390 referenced 1 time by &2689
.mr_ee_direction_down
    CLC
    ADC #6
; &3393 referenced 3 times by &267E, &2686, &268E
.skip_end_ball_pos_calculation
    TAY
    RTS

; &3395 referenced 4 times by &0A60, &15D3, &16D8, &17B3
.sub_possible_fire_ball_then_in_motion_routine
    JSR calculate_ball_x_y_position_relative_to_mr_ee
; ***************************************************************************************
; Does something to do with the ball
; 
; On Entry:
;     A: Used for something
;     X: ball X coordinate
;     Y: ball Y coordinate
; &3398 referenced 5 times by &1513, &151F, &152E, &1756, &26DB
.sub_possible_ball_printing_or_in_motion_routine
    JSR calculate_screen_write_address_from_x_y_coords
    LDA dest_screenaddr_zp
    AND #7
    TAY
    LDA dest_screenaddr_zp
    AND #&F8
    STA dest_screenaddr_zp
    JSR sub_C26CA
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_eor_write_bit_of_ball_to_screen
    JSR sub_add_8_to_y_register
    JSR L26CD
    JSR sub_C1A66
    JSR sub_increment_y_pos_and_recalc_screen_addr
    JSR sub_eor_write_bit_of_ball_to_screen
    JSR sub_add_8_to_y_register
    JSR L26CD
    JSR sub_C1A66
    JSR sub_increment_y_pos_and_recalc_screen_addr
; &33CA referenced 1 time by &26A6
.sub_C26CA
    LDA #4
.sub_C26CC
L26CD = sub_C26CC+1
    BIT L08A9
; overlapping: LDA #8
; &33CD referenced 2 times by &26B2, &26C1
; overlapping: BIT L0CA9
    EQUB &2C

; ***************************************************************************************
; EOR and store at screen address stored in &80-&81
; 
; On Entry:
;     A: Unused
;     X: Unused
;     Y: screen memory offset index
; &33D0 referenced 2 times by &26AC, &26BB
.sub_eor_write_bit_of_ball_to_screen
    LDA #&0C
    EOR (dest_screenaddr_zp),Y
    STA (dest_screenaddr_zp),Y
    RTS

; &33D7 referenced 6 times by &11E4, &1570, &1586, &1592, &16E2, &17D9
.possible_update_ball_if_exists
    LDY possible_temp_ball_y_coordinate_zp
    LDX possible_temp_ball_x_coordinate_zp           ; if X=0 then ball does not exist on screen?
    BNE sub_possible_ball_printing_or_in_motion_routine

; &33DD referenced 4 times by &0907, &090C, &0911, &0916
.sub_check_P_key_pressed
    LDX #inkey_key_p                              ; INKEY value for key 'P' ready to detect if this key is being pressed.

; &33DF referenced 8 times by &1322, &132D, &1365, &136D, &1374, &137E, &1388, &163E
.execute_inkey
    LDY #&FF                                      ; Y=&FF - Do a keyboard scan.
    LDA #osbyte_inkey
    JSR osbyte                                    ; Call osbyte for keyboard scan
    TXA                                           ; X and Y contain &FF if the key is pressed
    RTS                                           ; On return, A = &FF if desired key is being pressed. A=&00 if not pressed.

; &33E8 referenced 4 times by &1028, &11FC, &204A, &2510
.sub_C26E8
    LDA extra_monster_status_zp
    AND #7
    STA extra_monster_status_zp
    TAX
    LDA extra_bitmap
    ASL A
    ASL A
    ASL A
; &33F4 referenced 1 time by &26F6
.loop_C26F4
    ASL A
    DEX
    BPL loop_C26F4
    LDA extra_monster_status_zp
    BCC C2700
    ORA #&40 ; '@'
    STA extra_monster_status_zp
; &3400 referenced 2 times by &2039, &26FA
.C2700
    AND #7
    ASL A
    ASL A
    CLC
    ADC #&1E
    TAX                                           ; X=X screen coordinate
    LDY #2                                        ; Y=Y screen coordinate
    LDA #3                                        ; Sprite 3 to write (extra_character_graphic); A=sprite number
    JSR write_sprite_to_screen_routine
    LDY #5
    INX
    LDA #&30 ; '0'
    STA L0097
    LDA extra_monster_status_zp
    JMP update_extra_letters_at_top_of_screen

; ***************************************************************************************
; Part of building the maze: draws a group of 8 cherries, one per maze cell, and
; marks each cell as holding a cherry by setting bit 1 of its realtime_maze_grid
; entry.  A cell is 5 sprite X units wide and 18 (&12) sprite Y units high.
;
; On Entry:
;     C: Set = vertical group (2 wide x 4 high), clear = horizontal (4 wide x 2 high)
;     X: Sprite X coordinate of the top left cherry
;     Y: Sprite Y coordinate of the top left cherry
;     zp_cherry_grid_index: realtime_maze_grid index of the top left cherry
; On Exit:
;     A, X, Y and zp_cherry_grid_index corrupted
; &341B referenced 1 time by &101C
.print_cherry_group
    BCC plot_cherry_group_horizontally
    LDA #4                                        ; 4 rows of 2 cherries
    STA zp_cherry_pairs_left
; &3421 referenced 1 time by &2750
.loop_plot_cherry_group_vertically
    JSR print_cherry                              ; Left cherry of this row
    TXA
    PHA
    LDX zp_cherry_grid_index
    LDA realtime_maze_grid,X                      ; Mark the left and right cells as holding a cherry
    ORA #2
    STA realtime_maze_grid,X
    LDA realtime_maze_grid+1,X
    ORA #2
    STA realtime_maze_grid+1,X
    TXA
    CLC
    ADC #&10                                      ; Grid index of the next row down
    STA zp_cherry_grid_index
    PLA
    PHA
    CLC
    ADC #5                                        ; One cell to the right
    TAX
    JSR print_cherry                              ; Right cherry of this row
    PLA
    TAX
    TYA
    CLC
    ADC #&12                                      ; One cell down
    TAY
    DEC zp_cherry_pairs_left
    BNE loop_plot_cherry_group_vertically
    RTS

; &3453 referenced 1 time by &271B
.plot_cherry_group_horizontally
    LDA #4                                        ; 4 columns of 2 cherries
    STA zp_cherry_pairs_left
; &3457 referenced 1 time by &2782
.loop_plot_cherry_group_horizontally
    JSR print_cherry                              ; Top cherry of this column
    TYA
    PHA
    LDY zp_cherry_grid_index
    LDA realtime_maze_grid,Y                      ; Mark the top and bottom cells as holding a cherry
    ORA #2
    STA realtime_maze_grid,Y
    LDA realtime_maze_grid+16,Y                   ; The cell below
    ORA #2
    STA realtime_maze_grid+16,Y
    INC zp_cherry_grid_index                      ; Grid index of the next column
    PLA
    PHA
    CLC
    ADC #&12                                      ; One cell down
    TAY
    JSR print_cherry                              ; Bottom cherry of this column
    PLA
    TAY
    TXA
    CLC
    ADC #5                                        ; One cell to the right
    TAX
    DEC zp_cherry_pairs_left
    BNE loop_plot_cherry_group_horizontally
    RTS

; ***************************************************************************************
; Adds &280 to screen address at &80-&81
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Unused - Not changed
;     Y: Unused - Not Changed
; &3485 referenced 2 times by &1A42, &1B11
.sub_move_80_81_screen_address_down_one_line
    LDA dest_screenaddr_zp
    CLC
    ADC # SCREEN_LINE_OFFSET MOD 256
    STA dest_screenaddr_zp
    LDA dest_screenaddr_zp+1
    ADC # SCREEN_LINE_OFFSET DIV 256
    STA dest_screenaddr_zp+1
    RTS

; &3493 referenced 1 time by &12B1
.base_eaten_ghosts_triggered_music
    EQUB &A8, &94, &C4, &A8
; &3497 referenced 1 time by &0929
.sound_pitch_data
    EQUB &B8
    EQUS "tPdDdDdDxXlHlHlH"
    EQUB &80
    EQUS "txltdl`dDl<Hl<Hl<xHtDl<d4"
    EQUB &94, &58, &90, &50, &88, &48, &80
    EQUS "Dx<t4l0d4D4Dl<xHtDl<"
    EQUB &80, &44, &50, &80, &44, &50, &80, &50
    EQUB &88
    EQUS "XtDxH"
    EQUB &1B, &50, &10
    EQUS "\ \"
    EQUB &10
    EQUS "P H,<\,\<UdXxd"
    EQUB &88, &78, &94, &88, &88, &78, &94, &88
    EQUB   0
    EQUS "t4PtDPt4xPD|P"
    EQUB &80
    EQUS "4PDP4"
    EQUB &80
    EQUS "P|D"
    EQUB &80, &50, &88, &48, &64, &88, &58, &64
    EQUB &88, &48, &90, &64, &58, &94, &64, &A4
    EQUS "4PDP4"
    EQUB &80, &50, &A8, &44, &A4, &50, &9C, &48
    EQUB &88, &A4, &9C, &94, &44, &80, &7C, &80
    EQUB &88, &48, &64, &88, &58, &64, &90, &50
    EQUB &88, &6C, &60, &80, &6C, &94
    EQUS "dPDP4"
; &3558 referenced 1 time by &092E
.L2858
    EQUB   0,   3, &83,   3, &83,   3, &83,   3
    EQUB &83,   3, &83,   3, &83,   3, &83,   3
    EQUB &83,   3, &83,   3, &83,   3, &83,   3
    EQUB &83,   5, &85,   3, &81, &81,   3, &81
    EQUB &81,   1, &81,   1, &81,   1, &81,   1
    EQUB &81,   1, &81,   1, &81,   1, &81,   1
    EQUB &81,   1, &81,   1, &81,   1, &81,   1
    EQUB &81,   7, &81, &81, &81, &81,   1, &81
    EQUB   1, &81,   1, &81,   1, &81,   3, &81
    EQUB &81,   3, &81, &81,   1, &81,   1, &81
    EQUB   1, &81,   1, &81,   0,   2, &82,   2
    EQUB &82,   2, &82,   2, &82,   5, &82, &82
    EQUB   2, &82,   2, &82,   0,   3, &83,   3
    EQUB &83,   3, &83,   6, &86,   3, &83,   9
    EQUB &89,   0,   6, &83, &83,   6, &83, &83
    EQUB   3, &83,   6, &83, &83,   3, &83, &0F
    EQUB &83, &83, &83, &83, &83,   3, &83,   3
    EQUB &83,   3, &83,   6, &83, &83,   6, &83
    EQUB &83,   3, &83,   6, &83, &83,   3, &83
    EQUB &0F, &83, &83, &83, &83, &83,   3, &83
    EQUB   3, &83,   3, &83, &0C, &98,   6,   3
    EQUB   3, &0C, &98,   6,   3,   3,   6, &83
    EQUB &83,   6, &83, &83,   3, &83,   6, &83
    EQUB &83,   3, &83, &0F, &83, &83, &83, &83
    EQUB &83,   0,   0,   0,   0,   0,   0,   0
    EQUB   0,   0,   0,   0,   0,   0,   0,   0
    EQUB   0,   0,   0,   0,   0,   0,   0,   0
    EQUB   0,   0,   0,   0,   0,   0,   0,   0
    EQUB   0,   0,   0,   0,   0,   0,   0,   0
; &35F2 referenced 1 time by &1AD7
; &35F3 referenced 1 time by &1ADC
; &35F4 referenced 1 time by &1ADF
; &35F5 referenced 1 time by &1AE2
; &35F6 referenced 1 time by &1AE5

; ***************************************************************************************
; Main sprites, numbered &01-&1B.  Sprite n is at &2900 + n*&40 (see
; write_sprite_to_screen_routine).  Each is 8x16 MODE 2 pixels in 64 bytes, stored
; as two blocks of 8 rows.  Each block is 4 columns of 8 bytes, left column first,
; the same layout as MODE 2 screen memory, and each byte holds 2 pixels.  Most
; sprites are drawn with EOR.  Run tools/sprites.py to see them.
.sprite_01_apple_graphic
    EQUW     0, &0101, &0303, &0303, &0505, &0D07
    EQUW &0306, &0303, &000A, &0603, &0309, &0606
    EQUW     0, &0202, &0903, &0909, &0303, &0B03
    EQUW &050B,     5, &0303, &0303, &0B0B, &0F0F
    EQUW &0306, &0606, &0B03, &0F0F, &0303, &0709
    EQUW &0A07, &000A
.sprite_02_bonus_base_graphic
    EQUW     0, &0100, &0501, &0505,     0, &0303
    EQUW &0303, &0F0F,     0, &0303, &0303, &0F0F
    EQUW     0, &0200, &0A02, &0F0A, &0F0F, &0F0F
    EQUW     5,     0, &0F0F, &0B0F, &0303,     1
    EQUW &1F1F, &2F2F, &0307,     1, &0F0F, &2A2F
    EQUW &0302, &0203
.sprite_03_extra_character_graphic
    EQUW &0500, &1A0F, &1A1A, &1A1A, &050D, &3030
    EQUW &3030, &3030, &0A0E, &3030, &3030, &3030
    EQUW &0A00, &250F, &2525, &2525, &1A1A, &1A1A
    EQUW &050F, &0C00, &3030, &3030, &0F30, &080F
    EQUW &3030, &3030, &0F30, &040F, &2525, &2525
    EQUW &0A0F, &0C00
.sprite_04_extra_character_chomp_1
    EQUW     5, &0C05, &0C0C, &0C0C, &0A0A, &0C0A
    EQUW &180C, &0020,     5, &0C05, &240C, &1010
    EQUW &0A0A, &0C0A, &0C0C, &0C0C, &0404, &0C04
    EQUW &0C0C, &040C,     0, &2000, &0C18, &080C
    EQUW &1010, &1010, &0C24, &040C, &0808, &0C08
    EQUW &0C0C, &080C
.sprite_05_extra_character_chomp_2
    EQUW &0505, &0C05, &040C, &0C04, &000A, &0C0A
    EQUW &0C0C, &0C0C, &0505, &0C05, &0C0C, &0C0C
    EQUW &000A, &0C0A, &080C, &0C08, &1818, &0C0C
    EQUW &0404, &0C0C, &2418, &0C0C, &0C0C, &040C
    EQUW &1824, &0C0C, &0C0C, &080C, &2424, &0C0C
    EQUW &0808, &0C0C
.sprite_06_cherry_graphic
; Drawn by plot_cherry_with_outline: colour bit 3 of each pixel is a mask (set =
; keep the brick behind, clear = blank it) and bits 0-2 are EORed on as the colour.
    EQUW &C0C0, &C0C0, &C0C0, &C0C0, &C0C0, &C0C0
    EQUW &8080, &1500, &C0C0, &1500, &2A15, &002A
    EQUW &C0C0, &4040, &2A00, &2A2A, &8080, &0080
    EQUW &0101, &8000, &2A15, &032A, &0202,     3
    EQUW &1500, &0115, &0303,     1, &002A, &0040
    EQUW &0202, &4000
.sprite_07_center_base_graphic
    EQUW &0301, &0202, &0202, &0103,     3,     0
    EQUW &0404, &3024, &0103, &0800, &0404, &1804
    EQUW &0200, &0302, &0101, &0301, &0101, &0301
    EQUW &0302, &0401, &3030,     0,     0, &0C03
    EQUW &3030,     0, &0101, &0403, &0202, &0202
    EQUW     2, &0C00
.sprite_08_mr_ee_right_1
    EQUW     0, &0100, &2A01, &0900, &0301, &1709
    EQUW &3F2E, &172E, &0902, &0C03, &0808, &090C
    EQUW     0,     0, &0808,     0,     9, &2B00
    EQUW &2A2B, &002A, &0109, &0304,     9,     0
    EQUW &0303, &0306, &0309, &1706,     0, &0606
    EQUW     0, &3F02
.sprite_09_mr_ee_left_1
    EQUW     0,     0, &0404,     0, &0601, &0C03
    EQUW &0404, &060C, &0302, &2B06, &3F1D, &2B1D
    EQUW     0, &0200, &1502, &0600,     0, &0909
    EQUW     0, &3F01, &0303, &0309, &0306, &2B09
    EQUW &0206, &0308,     6,     0,     6, &1700
    EQUW &1517, &0015
.sprite_0A_mr_ee_up_1
    EQUW     0,     0, &0606, &1706,     0, &0808
    EQUW &0404, &1D0C, &0104, &0101, &0601, &0303
    EQUW &1515, &0115, &0306, &0803, &031D, &0403
    EQUW     1,     0, &3F3F,     0, &1702, &0015
    EQUW &0309, &0802, &0202,     8, &0202, &0802
    EQUW &0202, &003F
.sprite_0B_mr_ee_down_1
    EQUW     0, &0100, &0304, &1D03, &1500, &0217
    EQUW     0, &3F3F, &0800, &0202, &0208, &0903
    EQUW &3F00, &0202, &0208, &0202, &0617, &0606
    EQUW     0,     0, &0C1D, &0404, &0808,     0
    EQUW &0303, &0106, &0101, &0401, &0308, &0603
    EQUW &1501, &1515
.sprite_0C_mr_ee_right_2
    EQUW     0, &0100, &2A01,     0, &0301, &1709
    EQUW &3F2E, &152E, &0902, &0C03, &0808, &020C
    EQUW     0,     0, &0808,     0,     0,     0
    EQUW     0,     0, &0303, &0309, &0106, &0101
    EQUW &0303, &0309, &0303, &3F09,     0, &0808
    EQUW     0, &2A00
.sprite_0D_mr_ee_left_2
    EQUW     0,     0, &0404,     0, &0601, &0C03
    EQUW &0404, &010C, &0302, &2B06, &3F1D, &2A1D
    EQUW     0, &0200, &1502,     0,     0, &0404
    EQUW     0, &1500, &0303, &0306, &0303, &3F06
    EQUW &0303, &0306, &0209, &0202,     0,     0
    EQUW     0,     0
.sprite_0E_mr_ee_up_2
    EQUW     0,     0, &0606, &1706,     0, &0808
    EQUW &0404, &1D0C,     0, &0404, &0601, &0303
    EQUW     0, &1515, &0317, &0906, &031D, &0403
    EQUW     1,     0, &3F3F,     0, &1702, &0015
    EQUW &0309,     0,     0,     0, &0203,     0
    EQUW     0,     0
.sprite_0F_mr_ee_down_2
    EQUW     0, &0100, &0304, &1D03, &1500, &0217
    EQUW     0, &3F3F,     0,     0,     0, &0903
    EQUW     0,     0,     0, &0302, &0617, &0606
    EQUW     0,     0, &0C1D, &0404, &0808,     0
    EQUW &0303, &0106, &0404,     0, &0609, &1703
    EQUW &1515,     0
.sprite_10_ghost_right
    EQUW     0, &2404, &3030, &3030, &1800, &080C
    EQUW &3018, &3030, &3000, &2424, &3030, &3030
    EQUW &0800, &080C, &3018, &3030, &3030, &3030 ; Sprite &18 to write (enemy right)
    EQUW &3030, &1010, &0221, &2102, &3030, &1010
    EQUW     3, &0300, &3030, &1010,     3, &0300
    EQUW &3030, &1010
.sprite_11_ghost_left
    EQUW &0400, &040C, &3024, &3030, &3000, &1818
    EQUW &3030, &3030, &2400, &040C, &3024, &3030
    EQUW     0, &1808, &3030, &3030,     3, &0300
    EQUW &3030, &2020,     3, &0300, &3030, &2020
    EQUW &0112, &1201, &3030, &2020, &3030, &3030
    EQUW &3030, &2020
.sprite_12_ghost_up
    EQUW &0800, &0C08, &100C, &0810, &2121, &2121
    EQUW &2121, &2121, &0101, &0101, &0101, &0101
    EQUW &3030, &2020, &3030, &2020, &0C08, &300C
    EQUW &1010,     0, &2121, &3021, &3030, &0030
    EQUW &0101, &1201, &3030, &0030, &3030, &2020
    EQUW &3030, &0020
.sprite_13_ghost_down
    EQUW     0, &1010, &0C30, &080C, &3000, &3030
    EQUW &2130, &2121, &3000, &3030, &0112, &0101
    EQUW &2000, &3030, &2020, &3030, &1008, &0C10
    EQUW &080C,     8, &2121, &2121, &2121, &2121
    EQUW &0101, &0101, &0101, &0101, &2020, &3030
    EQUW &2020, &3030
.sprite_14_enemy_angry_right
    EQUW     0, &0404, &0505, &0F05, &180C, &3018
    EQUW &0C24, &0E2C, &3020, &1C24, &0C08, &2430
    EQUW     0, &2C08, &0C2C, &0820,     0, &0F05
    EQUW &0500, &000F, &0E0E, &1A2C, &3838, &0F1E
    EQUW &3018, &300C, &2028, &0C28, &2020, &0C08
    EQUW &0404, &0800
.sprite_15_enemy_angry_left
    EQUW     0, &1C04, &0C1C, &0410, &3010, &2C18
    EQUW &0C04, &1830, &240C, &3024, &0C18, &0D1C
    EQUW     0, &0808, &0A0A, &0F0A, &1010, &0C04
    EQUW &0808, &0400, &3024, &300C, &1014, &0C14
    EQUW &0D0D, &251C, &3434, &0F2D,     0, &0F0A
    EQUW &0A00, &000F
.sprite_16_enemy_angry_up
    EQUW &0400, &181C, &1818, &3024,     0, &0808
    EQUW &383C, &3C38, &0C04, &080C, &0C0C, &1C0C
    EQUW     8, &0404, &2C24, &2C24, &1830, &050C
    EQUW     5,     0, &241C, &2525, &0A0F, &000A
    EQUW &1C1C, &2D2D, &1E1E, &000A, &2C2C, &2D25
    EQUW &0A0F, &0A0A
.sprite_17_enemy_angry_down
    EQUW     0, &0500, &0C05, &3018, &0A00, &0F0A
    EQUW &2525, &1C24, &0A00, &1E1E, &2D2D, &1C1C
    EQUW &0A0A, &0F0A, &252D, &2C2C, &2430, &1818
    EQUW &1C18,     4, &383C, &3C38, &0808,     0
    EQUW &0C1C, &0C0C, &0C08, &040C, &242C, &242C
    EQUW &0404, &0800
.sprite_18_enemy_right
    EQUW &0C04, &0909, &0909, &0409, &030C, &0606
    EQUW &0606, &0303, &060C, &000C,     0, &0303
    EQUW &0800, &0C08, &0606, &0C06, &0101, &0301
    EQUW &0303, &0401, &0309, &0303, &0303, &0C03
    EQUW &3006, &0330, &0303, &0403, &3008, &0230
    EQUW     2, &0C00
.sprite_19_enemy_left
    EQUW &0400, &0C04, &0909, &0C09, &090C, &000C
    EQUW     0, &0303, &030C, &0909, &0909, &0303
    EQUW &0C08, &0606, &0606, &0806, &3004, &0130
    EQUW     1, &0C00, &3009, &0330, &0303, &0803
    EQUW &0306, &0303, &0303, &0C03, &0202, &0302
    EQUW &0303, &0802
.sprite_1A_enemy_up
    EQUW &0400, &0C04, &0909, &0909, &090C, &0303
    EQUW &0808, &0C08, &1810, &1218, &1212, &1212
    EQUW &0404, &0606, &0206, &0202, &0909, &0909
    EQUW &0909, &0409, &0303, &0303, &0303, &0C06
    EQUW &0312, &0303, &0909,     9, &0602, &0606
    EQUW &0606,     2
.sprite_1B_enemy_down
    EQUW &0904, &0909, &0909, &0909, &060C, &0303
    EQUW &0303, &0303, &0900, &0909, &0303, &1203
    EQUW &0200, &0606, &0606, &0206, &0909, &0909
    EQUW &040C,     4, &080C, &0808, &0303, &0C09
    EQUW &1212, &1212, &1812, &1018, &0202, &0602
    EQUW &1FD7,     5
.main_code_end

    ORG &0400
.reloc_0400_begin
; &3D00 referenced 2 times by &4338, &433B
.relocated_data_400

; ***************************************************************************************
; Small sprites.  Same storage layout as the main sprites (blocks of 8 rows, each block
; made of columns of 8 bytes), but different sizes:
;   EXTRA letters        4x8 pixels (2 bytes x 8 rows), at &0400 + n*16, drawn by
;                        update_extra_letters_at_top_of_screen
;   Squished enemy/ghost 8x8 pixels (4 bytes x 8 rows), drawn by
;                        enemy_squished_by_apple_detected_sprite_print
;   Squashed apple half  8x8 pixels, drawn twice side by side by sub_C1E10
;   Breaking apple       12x16 pixels (6 bytes x 16 rows, 96 bytes), drawn by
;                        sub_C1E3F.  Its last 16 bytes are after relocated_data_500.
.sprite_EXTRA_E
    EQUW &AAFF, &FFAA, &AAAA, &FFAA, &00FF, &AA00
    EQUW     0, &FF00
.sprite_EXTRA_X
    EQUW &AAAA, &55AA, &AA55, &AAAA, &5555, &AA55
    EQUW &55AA, &5555
.sprite_EXTRA_T
    EQUW &55FF, &5555, &5555, &5555, &00AA,     0
    EQUW     0,     0
.sprite_EXTRA_R
    EQUW &AAFF, &AAAA, &AAFF, &AAAA, &55AA, &5555
    EQUW &AAAA, &5555
.sprite_EXTRA_A
    EQUW &AA55, &AAAA, &AAFF, &AAAA, &55AA, &5555
    EQUW &55FF, &5555
.sprite_squished_enemy
    EQUW &0400, &0909, &0609, &0403, &0C00, &0303
    EQUW &0303, &0C03, &0C00, &0C03, &3000, &0430
    EQUW &0800, &0606, &3006, &0C30
.sprite_squished_ghost
    EQUW     0, &3030, &3030, &1030,     0, &3024
    EQUW &0303, &1030,     0, &3018, &0303, &1030
    EQUW     0, &300C, &0303, &1030
.sprite_squashed_apple_half                       ; Looks like an apple squashed flat (bottom half only)
    EQUW &0600, &0606, &0103,     1, &0C00, &0C0C
    EQUW &0C0C, &0306, &0C00, &0C0C, &0909, &0203
    EQUW &0200, &0202,     2,     0
.sprite_breaking_apple
    EQUW     0, &0100, &0301, &0303,     0, &0903
    EQUW &0306, &0303,     0,     0,     0,     0
    EQUW     0, &0603, &0309, &0303,     0, &0200
    EQUW &0302, &0303,     0,     0,     0,     0
    EQUW &0303, &0B03, &050B,     5, &0303, &0303
    EQUW &0B0B, &0F0B
    EQUB   0,   0,   0,   0,   0,   0,   0,   0
    EQUB   3,   3,   3,   3,   7,   7,   7, &0F
; &3E00 referenced 2 times by &433E, &4341
.relocated_data_500
    EQUB   3,   3,   3,   7,   7, &0A, &0A,   0
    EQUB   0,   0,   0,   0,   0,   0,   0,   0
    EQUB   4,   8,   8,   8,   8,   8,   4,   0
    EQUB   0,   8,   8,   8,   8,   8,   0,   0
    EQUB   4, &0C,   4,   4,   4,   4, &0C,   0
    EQUB   0,   0,   0,   0,   0,   0,   8,   0
    EQUB   4,   8,   0,   0,   4,   8, &0C,   0
    EQUB   0,   8,   8,   8,   0,   0,   8,   0
    EQUB   4,   8,   0,   4,   0,   8,   4,   0
    EQUB   0,   8,   8,   0,   8,   8,   0,   0
    EQUB   8,   8,   8,   8, &0C,   0,   0,   0
    EQUB   0,   0,   8,   8,   8,   8,   8,   0
    EQUB &0C,   8, &0C,   0,   0,   8,   4,   0
    EQUB   8,   0,   0,   8,   8,   8,   0,   0
    EQUB   4,   8,   8, &0C,   8,   8,   4,   0
    EQUB   0,   8,   0,   0,   8,   8,   0,   0
    EQUB &0C,   0,   0,   4,   4,   4,   4,   0
    EQUB   8,   8,   8,   0,   0,   0,   0,   0
    EQUB   4,   8,   8,   4,   8,   8,   4,   0
    EQUB   0,   8,   8,   0,   8,   8,   0,   0
    EQUB   4,   8,   8,   4,   0,   8,   4,   0
    EQUB   0,   8,   8,   8,   8,   8,   0,   0
    EQUB   0,   0, &2B,   0,   9,   0, &2B, &2A
    EQUB   0,   3, &17, &15,   3,   1,   9,   1
    EQUB   0,   3,   4, &2E,   3,   9, &17, &17
    EQUB   0,   0,   8,   0,   0,   6,   0
    EQUS  "?"
; &3ECF referenced 2 times by &161C, &1627
.game_over_string_data
    EQUS "REVO EMAG"                                                                             ; read backwards 'GAME OVER'
    EQUB &03, &11, &01, &01, &1F, &0C             ; ?
    EQUB &0F, &0E, &11, &04
; &3EE3 referenced 1 time by &0DEC
.initial_screen_setup_vdus                        ; read backwards
    EQUB &1C,   5, &88,   0, &12, &0C,   0, &12   ; read backwards
    EQUB   3, &AC,   4, &58,   0,   0,   0, &90   ; 23,0,10,32,0,0,0,0,0,0 = CRTC register 10 = Cursor start line and blink type?
    EQUB &18,   0,   0,   0,   0,   0,   0, &20   ; 24,144,0,0,0,88,4,172,3= VDU 24, define a graphics window
    EQUB &0A, &00, &17                            ; 18,0,12 18,0,136 | = GCOL 0,12 (col 12) + GCOL 0,136 (background col 8) + VDU 5 (Write text at graphics cursor)
; &3EFF referenced 1 time by &10A9
    EQUB &02, &16                                 ; Command 1 (bytes backwards) - VDU 22,2 = MODE 2

; ***************************************************************************************
; Palette written to the video ULA (&FE21).  Each byte is the logical colour in the
; top nibble and the physical colour EOR 7 in the bottom nibble.  Bit 3 is clear in
; every entry, so logical colours 8-15 are steady colours, not flashing ones.
; Logical colours 8 and 12 are replaced for each level from level data byte 32.
.game_pallet_data
relocated_data_600 = game_pallet_data
    EQUB &07                                      ; Log.color 0 (black) -> Actual Color 0 (black)
    EQUB &16                                      ; Log.color 1 (red) -> Actual Color 1 (red)
    EQUB &20                                      ; Log.color 2 (green) -> Actual Color 7 (white)
    EQUB &34                                      ; Log.color 3 (yellow) -> Actual Color 3 (yellow)
    EQUB &43                                      ; Log.color 4 (blue) -> Actual Color 4 (blue)
    EQUB &52                                      ; Log.color 5 (magenta) -> Actual Color 5 (magenta)
    EQUB &61                                      ; Log.color 6 (cyan) -> Actual Color 6 (cyan)
    EQUB &75                                      ; Log.color 7 (white) -> Actual Color 2 (green)
; &3F00 referenced 2 times by &4344, &4347
; &3F08 referenced 2 times by &0E2E, &24CD
.game_pallet_brick_color_background
    EQUB &81                                      ; Log.color 8 (brick background, set per level) -> 1 EOR 7 = Actual Color 6 (cyan)
    EQUB &96                                      ; Log.color 9 -> 6 EOR 7 = Actual Color 1 (red)
    EQUB &A0                                      ; Log.color 10 -> 0 EOR 7 = Actual Color 7 (white)
    EQUB &B4                                      ; Log.color 11 -> 4 EOR 7 = Actual Color 3 (yellow)
; &3F0C referenced 2 times by &0E25, &24D3
.game_pallet_brick_color_foreground
    EQUB &C3                                      ; Log.color 12 (brick foreground, set per level) -> 3 EOR 7 = Actual Color 4 (blue)
    EQUB &D6                                      ; Log.color 13 -> 6 EOR 7 = Actual Color 1 (red)
    EQUB &E0                                      ; Log.color 14 -> 0 EOR 7 = Actual Color 7 (white)
; &3F0F referenced 13 times by &1081, &1BFE, &1C41, &1CCE, &1DF5, &1E6E, &1E92, &1EC1, &1F13, &1F58, &1FAA, &236D, &23A1
.game_pallet_data_4_or_apple_y_coord_minus_1
    EQUB &F4                                      ; Log.color 15 -> 4 EOR 7 = Actual Color 3 (yellow)
; &3F10 referenced 4 times by &09EB, &09F2, &2143, &2528
.L0610
    EQUS "jsrDCH:pla:tay:"
; &3F1F referenced 20 times by &0A01, &0A08, &104D, &125D, &1266, &1C06, &1C46, &1CC4, &1CCB, &1DFA, &1EB8, &1F0C, &1F26, &1F4F, &1FA3, &1FBD, &213C, &2356, &237D, &2395
.apple_status_data_minus_1
    EQUB &74
; &3F20 referenced 5 times by &09BA, &20D9, &2110, &21EA, &252D
.apple_status_data
    EQUB &78
; &3F21 referenced 4 times by &0A16, &0A1D, &2117, &2135
.L0621
    EQUS "a:clc:adc#5:ta"
; &3F2F referenced 1 time by &0994
.L062F
    EQUB &78
; &3F30 referenced 7 times by &09D5, &09DC, &0B86, &0E99, &0F73, &2128, &214A
.possible_current_tunnel_brick_map
    EQUB &3A
; &3F31 referenced 1 time by &0B89
.L0631
    EQUB &64
; &3F32 referenced 1 time by &0B8C
.L0632
    EQUB &65
; &3F33 referenced 1 time by &0B8F
.L0633
    EQUS "c&8"
; &3F36 referenced 1 time by &0F4F
.L0636
    EQUS "8:bne"
; &3F3B referenced 1 time by &0F23
.L063B
    EQUB &43, &48
; &3F3D referenced 1 time by &0EAB
.L063D
    EQUS "H1:"
; &3F40 referenced 1 time by &0EAE
.L0640
    EQUS "rts"
; &3F43 referenced 1 time by &0EB9
.L0643
    EQUB &0D, &27,   6
; &3F46 referenced 1 time by &0EC0
.L0646
    EQUS ":.DFD lda&80:clc:adc#128:sta&80:lda&"
    EQUS "81:adc#2:sta&81:rts"
    EQUB &0D, &27,   8
    EQUS "1.GFst EQUB168:EQ"
; &3F91 referenced 1 time by &0EBC
.L0691
    EQUS "UB1"
; &3F94 referenced 1 time by &0EC3
.L0694
    EQUS "48:"
; &3F97 referenced 1 time by &0EB1
.L0697
    EQUS "EQU"
; &3F9A referenced 1 time by &0EB4
.L069A
    EQUB &42, &31
; &3F9C referenced 1 time by &0F49
.L069C
    EQUS "96:EQ"
; &3FA1 referenced 1 time by &0F1D
.L06A1
    EQUS "UB168:EQUB184"
    EQUB &0D, &27, &0B, &CF
    EQUS ".CANP EQUB116:EQUB80:EQUB100:EQUB68:"
    EQUS "EQUB100:EQUB68:EQUB100:EQUB68:EQUB12"
    EQUS "0:EQUB"
.L0700
.reloc_0400_end

    ORG &0900
.reloc_0900_begin

; &4000 referenced 9 times by &0A46, &10E4, &113E, &1560, &1589, &15B2, &15C1, &4326, &4329
.run_music_and_pause_waiting_for_timer_interrupt_900
    LDA escape_key_pressed_flag
    BPL escape_key_not_pressed
    JMP game_over_routine

; &4007 referenced 1 time by &0902
.escape_key_not_pressed
    JSR sub_check_P_key_pressed
    BEQ play_sounds_if_configured
; &400C referenced 1 time by &090F
.loop_until_P_key_no_longer_pressed
    JSR sub_check_P_key_pressed
    BNE loop_until_P_key_no_longer_pressed
; &4011 referenced 1 time by &0914
.loop_paused_game_wait_for_P_key_press
    JSR sub_check_P_key_pressed
    BEQ loop_paused_game_wait_for_P_key_press
; &4016 referenced 1 time by &0919
.loop_until_P_key_no_longer_pressed_to_resume_game
    JSR sub_check_P_key_pressed
    BNE loop_until_P_key_no_longer_pressed_to_resume_game
; &401B referenced 3 times by &090A, &0937, &0985
.play_sounds_if_configured
    LDA sound_on_off_flag_zp
    BEQ loop_until_timer_interrupt_fires
    LDA #&F6
    STA zp_7A_sound_amplitude
    LDY #2
    LDX L000C
    BEQ loop_until_timer_interrupt_fires
    LDA sound_pitch_data,X
    STA zp_7C_sound_pitch
    LDA L2858,X
    BNE C093A
    LDA zp_7C_sound_pitch
    STA L000C
    JMP play_sounds_if_configured

; &403A referenced 1 time by &0931
.C093A
    BPL C0941
    INY
    AND #&7F
    INC zp_7A_sound_amplitude
; &4041 referenced 1 time by &093A
.C0941
    STY zp_78_sound_channel
    STA zp_7E_sound_duration
    LDA #0
    STA dest_screenaddr_zp
    CPX #&65 ; 'e'
    BCS C0965
    INC dest_screenaddr_zp
    CPX #&1B
    BCC C0965
    CPX #&55 ; 'U'
    BCS C0965
    LDX L000B
    BEQ C0965
    LDA zp_7E_sound_duration
    LSR A
    CLC
    ADC zp_7E_sound_duration
    STA zp_7E_sound_duration
    ASL dest_screenaddr_zp
; &4065 referenced 4 times by &094B, &0951, &0955, &0959
.C0965
    LDX #&F9
    CPY #2
    BEQ C096C
    DEX
; &406C referenced 1 time by &0969
.C096C
    LDA #osbyte_read_adc_or_get_buffer_status
    JSR osbyte                                    ; Read buffer status or ADC channel
    CPX #8
    BCC loop_until_timer_interrupt_fires
    JSR play_precompile_sound_block_at_zp_78
    LDX #0
    STX zp_7A_sound_amplitude
    LDA dest_screenaddr_zp
    STA zp_7E_sound_duration
    JSR play_precompile_sound_block_at_zp_78
    INC L000C
    BNE play_sounds_if_configured
; &4087 referenced 4 times by &091D, &0927, &0973, &098A
.loop_until_timer_interrupt_fires
    BIT user_via_ifr
    BVC loop_until_timer_interrupt_fires
    LDA user_via_t1c_l
    RTS

; &4090 referenced 1 time by &12D9
.sub_C0990
    LDA #0
    LDY #&D0
; &4094 referenced 1 time by &0998
.loop_C0994
    STA L062F,Y
    DEY
    BNE loop_C0994
    STY L00A0
    STY L00A2
    LDA #7
    STA L00A1
    LDY zp_mr_ee_cell_index
    LDA realtime_maze_grid_offset_minus_16,Y
    LSR A
.sub_C09A8
L09A9 = sub_C09A8+1
    BCS C09B8
    LDX zp_mr_ee_direction
    CPX #2
    BCS C09B3
    INY
    BNE C09B8
; &40B3 referenced 1 time by &09AE
.C09B3
    TYA
    CLC
    ADC #&10
    TAY
; &40B8 referenced 2 times by &09A8, &09B1
.C09B8
    LDA #1
    STA apple_status_data,Y
    ASL A
    STA L00A3
    LDX #&0F
    BNE C09C9
; &40C4 referenced 2 times by &0A28, &0A3D
.C09C4
    LDY L00A2
    LDA (L00A0),Y
    TAY
; &40C9 referenced 1 time by &09C2
.C09C9
    LDA realtime_maze_grid_offset_minus_16,Y
    LSR A
    BCC C0A26
    LSR A
    LSR A
    STA dest_screenaddr_zp
    BCC C09E7
    LDA possible_current_tunnel_brick_map,Y
    BNE C09E7
    LDA L00A3
    STA possible_current_tunnel_brick_map,Y
    INX
    TYA
    CLC
    ADC #&10
    STA L0700,X
; &40E7 referenced 2 times by &09D3, &09D8
.C09E7
    LSR dest_screenaddr_zp
    BCC C09FD
    LDA L0610,Y
    BNE C09FD
    LDA L00A3
    STA L0610,Y
    INX
    TYA
    SEC
    SBC #&10
    STA L0700,X
; &40FD referenced 2 times by &09E9, &09EE
.C09FD
    LSR dest_screenaddr_zp
.sub_C09FF
relocated_data_A00 = sub_C09FF+1
    BCC C0A12
; &4100 referenced 2 times by &432C, &432F
    LDA apple_status_data_minus_1,Y
    BNE C0A12
    LDA L00A3
    STA apple_status_data_minus_1,Y
    INX
    DEY
    TYA
    INY
    STA L0700,X
; &4112 referenced 2 times by &09FF, &0A04
.C0A12
    LSR dest_screenaddr_zp
    BCC C0A26
    LDA L0621,Y
    BNE C0A26
    LDA L00A3
    STA L0621,Y
    INX
    INY
    TYA
    STA L0700,X
; &4126 referenced 3 times by &09CD, &0A14, &0A19
.C0A26
    DEC L00A2
    BPL C09C4
    TXA
    AND #&0F
    STA L00A2
    LDA L00A0
    TAX
    DEX
    EOR #&10
    STA L00A0
    INC L00A3
    LDA L00A2
    CMP #&0F
    BNE C09C4
    RTS

; ***************************************************************************************
; So game sound and then wait perform delay routine based on via chip timer
; 
; On Entry:
;     A: Amount of time to wait (not sure about tick size yet)
; &4140 referenced 7 times by &10C8, &114F, &11BF, &11D8, &1245, &15DA, &162F
.delay_routine
    STA L00A0
    TXA
    PHA
    TYA
    PHA
; &4146 referenced 1 time by &0A4B
.delay_loop
    JSR run_music_and_pause_waiting_for_timer_interrupt_900
    DEC L00A0
    BNE delay_loop
    PLA
    TAY
    PLA
    TAX
    RTS

; ***************************************************************************************
; Writes sprite, whose number is passed in to the accumulator as the current central
; base character on screen.  It does this by setting up the X and Y addresses, then 
; directly jumping into the main write sprite to screen routine which will complete
; the subroutine call.
; 
; On Entry:
;     A: Sprite number
;     X: X coordinate on screen (in pixels?) to plot the sprite at
;     Y: Y coordinate on screen (in pixels?) to plot the sprite at
;

.write_sprite_at_central_base
    LDX #&23 ; '#'                                ; X=X screen coordinate
    LDY #&81                                      ; Y=Y screen coordinate
    BNE write_sprite_to_screen_routine

; ***************************************************************************************
; Writes (or erases) the Mr.Ee right sprite at the coordinates specified
; 
; On Entry:
;     A: Unused - Corrupted
;     X: Mr Ee X position
;     Y: Mr Ee Y position

.write_mr_ee_right
    LDA #8                                        ; Select sprite 8 to write (mr ee right frame one); A=sprite number
    BNE write_sprite_to_screen_routine

.sub_plot_mr_ee_on_screen
    LDA ball_state_zp                                ;
    BNE skip_mree_not_holding_the_ball            ; Branch if Mr Ee is not holding the ball
    JSR sub_possible_fire_ball_then_in_motion_routine

.skip_mree_not_holding_the_ball
    LDA mr_ee_x_coord                             ; Use x and y coordinates to work out
    LSR A                                         ; Offset of which mree sprite to use
    TAX                                           ; X=X screen coordinate
    LDY mr_ee_y_coord                             ; Y=Y screen coordinate
    TYA
    LSR A
    EOR mr_ee_x_coord
    AND #4
    ORA zp_mr_ee_direction
    ORA #8                                        ; A=sprite number (with appled animation offset)

; ***************************************************************************************
; Writes a sprite to the screen
; 
; On Entry:
;     A: sprite number
;     X: X screen coordinate
;     Y: Y screen coordinate

.write_sprite_to_screen_routine
    LSR A                                         ; Calculate address for sprite in memory (&2900 + A*&40)
    STA zp_source_sprite_address+1
    LDA #0
    ROR A
    LSR zp_source_sprite_address+1
    ROR A
    STA zp_source_sprite_address
    LDA zp_source_sprite_address+1
    ADC #&29 ; ')'                                ; A=(unused)
    STA zp_source_sprite_address+1

; ***************************************************************************************
; Writes a sprite to the screen with sprite addr already loaded in &84-85
; 
; On Entry:
;     A: (unused)
;     X: X screen coordinate
;     Y: Y screen coordinate

.write_pre_selected_sprite_to_screen_routine
    JSR calculate_screen_write_address_from_x_y_coords
    STX zp_89_possible_ball_x_coordinate
    STY zp_8A_possible_ball_y_coordinate
    LDX y_sprite_length_zp

.loop_begin_write_next_line
    LDY x_sprite_screen_offset_zp

.loop_write_next_two_pixels_until_end_of_line
    LDA (zp_source_sprite_address),Y

.self_modified_code_patch_1
; NOTE This section the code can be changes by running code. And can have the
; following variations.
; Variation 1: (default as compiled)
    EOR (dest_screenaddr_zp),Y
    STA (dest_screenaddr_zp),Y                   ; zp 80 writes to screen memory (print sprite)
;

; Variation 2?
; 
;     NOP                                            ; 0A91 EA         Q
;     JMP &0B91
;     STA (dest_screenaddr_zp),Y                 ; zp 80 writes to screen memory (print sprite)

; Variation 3
;    ???

    TYA
    SEC
    SBC #8
    TAY
    BPL loop_write_next_two_pixels_until_end_of_line
    DEX
    BEQ sprite_write_complete
    INC zp_source_sprite_address
    BNE skip_inc_1
    INC zp_source_sprite_address+1

.skip_inc_1
    LDA zp_source_sprite_address
    AND #7
    BNE possible_increment_screen_address
    LDA zp_source_sprite_address
    CLC
    ADC x_sprite_screen_offset_zp
    STA zp_source_sprite_address
    BCC possible_increment_screen_address
    INC zp_source_sprite_address+1

.possible_increment_screen_address
    INC dest_screenaddr_zp
    LDY dest_screenaddr_zp
    TYA
    AND #7
    BNE loop_begin_write_next_line
    DEY
    TYA
    CLC                                           ; increment screen address by one whole line (finished printing top line, now print bottom
    ADC #&79 ; 'y'
    STA dest_screenaddr_zp
    LDA dest_screenaddr_zp + 1
    ADC #2
    STA dest_screenaddr_zp + 1
    BCC loop_begin_write_next_line

.sprite_write_complete
    LDX zp_89_possible_ball_x_coordinate
    LDY zp_8A_possible_ball_y_coordinate
    RTS

; ***************************************************************************************
; Screen coords for X=0..127, Y=0..???, returns screen address calculated &80-81
; 
; On Entry:
;     A: Not used
;     X: X screen coordinate
;     Y: Y screen coordinate

.calculate_screen_write_address_from_x_y_coords
    TXA                                           ; X Screen offset calulation begins (Only values 127-0 are used, each value represents two pixels wide)
    ASL A                                         ; X coord * 4 (Only values 127-0 are used)
    ASL A
    STA zp_82
    LDA #0
    ROL A                                         ; Shift overflowed bits into MSB
    ASL zp_82
    ROL A
    STA zp_83
    TYA                                           ; Y Screen offset calulatiom begins Y=lllllnnn, where lllll = line number, nnn = offset within that line (0-7)
    AND #7
    ASL A
    STA dest_screenaddr_zp
    TYA
    AND #&F8
    LSR A
    LSR A
    STA zp_8f_screencalc_temp_store
    LSR A
    LSR A
    ROR dest_screenaddr_zp
    CLC
    ADC zp_8f_screencalc_temp_store
    ADC zp_83
    ADC #&30 ; '0'                                ; We have memory offset address for printing spite. Add &3000 (start address of mode 2 to make it point to correct screen memory location
    STA dest_screenaddr_zp+1
    LDA dest_screenaddr_zp
    ADC zp_82
    STA dest_screenaddr_zp

.relocated_data_B00
    BCC skip_screenaddr_msb_increment
    INC dest_screenaddr_zp + 1

.skip_screenaddr_msb_increment
    RTS


.print_cherry
    LDA # plot_cherry_with_outline MOD 256
    STA self_modified_code_patch_1+2
    LDA # plot_cherry_with_outline DIV 256

.plot_sprite_with_modified_routine
    STA self_modified_code_patch_1+3
    LDA #&EA
    STA self_modified_code_patch_1
    LDA #&20 ; ' '
    STA self_modified_code_patch_1+1
    LDA #6                                        ; Select sprite 6 to write (cherry); A=sprite number
    JSR write_sprite_to_screen_routine
; &421E referenced 1 time by &0B7A
.restore_sprite_routine_code_to_default
    LDA #&51 ; 'Q'
    STA self_modified_code_patch_1
    LDA #&80
    STA self_modified_code_patch_1+1
    STA self_modified_code_patch_1+3
    LDA #&91
    STA self_modified_code_patch_1+2
    RTS

.plot_cherry_with_outline
    PHA
    AND #&C0
    STA L0087
    LSR A
    LSR A
    ORA L0087
    AND (dest_screenaddr_zp),Y
    STA (dest_screenaddr_zp),Y                 ; zp 80 writes to screen memory (print sprite)
    PLA
.unknown_mod_2
    AND #&3F ; '?'
    EOR (dest_screenaddr_zp),Y
    STA (dest_screenaddr_zp),Y                 ; zp 80 writes to screen memory (print sprite)
    RTS

; &4246 referenced 1 time by &1B47
.set_self_modified_code_NOP_JSR_0B3F_unknown_mod_2
    LDA # unknown_mod_2 MOD 256
    STA self_modified_code_patch_1+2
    LDA # unknown_mod_2 DIV 256
    BNE plot_sprite_with_modified_routine

; ***************************************************************************************
; Prints 'E X T R A' in correct colours at the top of the screen (not sure how colours
; are chosen yet)
; 
; On Entry:
;     A: EXTRA bitmap showing which letters have been collected
;     X: ??
;     Y: ??
; &424F referenced 5 times by &120B, &1AC2, &24A8, &250D, &2718

.update_extra_letters_at_top_of_screen
    AND #7
    ASL A
    ASL A
    ASL A
    ASL A
    STA source_spriteaddr_zp
    LDA #4
    STA source_spriteaddr_zp + 1
    ASL A
    STA x_sprite_screen_offset_zp                 ; Stores 8 to x_sprite_screen_offset_zp
    STA y_sprite_length_zp                        ; Stores 8 to y_sprite_length_zp
    ; Following modifies the sprite code to extra routine.
    LDA #&EA
    STA self_modified_code_patch_1
    LDA #&20 ; ' '
    STA self_modified_code_patch_1+1
    LDA # extra_plot_for_top_screen_letter_sprite MOD 256 ; '}'
    STA self_modified_code_patch_1+2
    LDA # extra_plot_for_top_screen_letter_sprite DIV 256 ; A=(unused)
    STA self_modified_code_patch_1+3
    JSR write_pre_selected_sprite_to_screen_routine
    JSR restore_sprite_xy_length_offset_to_default_x18_x10
    JMP restore_sprite_routine_code_to_default

.extra_plot_for_top_screen_letter_sprite
    AND &97
    EOR (&80),Y
    STA (&80),Y
    RTS

; &4284 referenced 5 times by &0EA4, &0EDC, &0EF5, &0F0B, &0F37
.sub_C0B84
    LDA #0
    STA possible_current_tunnel_brick_map,X
    STA L0631,X
    STA L0632,X
    STA L0633,X
    TXA
    CLC
    ADC #6
    TAX

.finish_subroutine
    RTS

; ***************************************************************************************
; Plays a pre-compiled OSWORD sound block at &78-&7F if sound is enabled.
; 
; On Entry:
;     A: (Unused)

.play_precompile_sound_block_at_zp_78
    LDX #&78
    BNE skip_other_sound_routine

; ***************************************************************************************
; Creates a OSWORD sound block at &70-&77 and makes the OSWORD sound call if enabled.
; Note Channel is already preselected in &70-&71 prior to the subroutine call
; 
; On Entry:
;     A: Sound Amplitude
;     X: Sound Pitch
;     Y: Sound Duration

.compile_sound_from_AXY_data
                                        ; &70 = Channel.
    STA zp_72_sound_amplitude           ; &72 = sound amplitude
    STX zp_74_sound_pitch               ; &74 = sound pitch
    STY zp_76_sound_duration            ; &76 = sound duration
    LDX #&70

.skip_other_sound_routine
    LDY #0

.play_sound_if_enabled
    LDA sound_on_off_flag_zp            ; flag either containes 7 = Sound on and OSWORD 7, or 0 = skip osword command
    BEQ finish_subroutine               ; Essentially the RTS
    JMP osword                          ; JMP not JSR = Call osword and then RTS

; ***************************************************************************************
; Increments the player score value.
;
; This routine can increment the score value by 0-9999.  The score is stored as binary
; coded decimal (BCD).  The increment value is also in BCD but it's value is split into
; the X and A registers. X stored the most significant BCD value (hundred units), A is 
; the least significant value (0-100).
;
; There is also a mystery 'strange_unused_score' value that is increments but I have
; not understood what this does yet (possibly used to add an element of apparent 
; randomness to monster behaviour).
; 
; On Entry:
;     A: LSB BCD value to increment store by (1-100)
;     X: MSB BCD value to increment score by (multiples of 100 from 100 to 9000)
;     Y: Not used

.increment_score
    SED                                           ; Set BCD flag.
    PHA                                           ; Push accumulator value to stack
    CLC                                           ; Clear carry, ready for below addition.
    ADC score_zp
    STA score_zp
    TXA
    ADC score_zp+1
    STA score_zp+1
    LDA score_zp+2
    ADC #0
    STA score_zp+2
    PLA                                           ; Pop accumulator value off of stack (orig value when entering)
    CLC                                           ; Carry clear, ready for  below addition.
    ADC strange_unused_score                      ; Perform addition again on strange unused score
    STA strange_unused_score
    TXA
    ADC strange_unused_score+1                    ; But only for first four digits
    STA strange_unused_score+1
    CLD                                           ; Clear BCD flags, back to normal 8-bit calculations.

; ***************************************************************************************
; Subroutine : print_score_to_screen
; 
; Does what it says, positions the test cursor and prints the score to the screen using
; a number of OSWRCH calls.
;
; On Entry:
;     A: Not used?
;     X: Not used?
;     Y: Not used?

.print_score_to_screen
    LDA #&1E                                      ; Move text cursor to top left of screen
    JSR oswrch                                    ; Write character 30
    JSR osnewl                                    ; Write newline, text cursor now on line one and in position to output the score.
    LDA #0                                        ; &82 contains 0?
    STA zp_82
    LDA score_zp+2                                ; Print first two digits of score
    JSR byte_to_2_digit_score
    LDA score_zp+1                                ; Print second two digits of score
    JSR byte_to_2_digit_score
    LDA score_zp                                  ; Print final two digits of score

; ***************************************************************************************
; Subroutine : byte_to_2_digit_score
;
; Outputs two 2 BCD digits to the screen in number form.
; a number of OSWRCH calls.
;
; On Entry:
;     A: 2 digit score to print
;     X: Not used
;     Y: Not used


.byte_to_2_digit_score
    PHA                                           ; Push accumulator value to stack 
    LSR A                                         ; Get the most significant digit value by shifting it from high nibble to low nibble
    LSR A
    LSR A
    LSR A
    JSR print_digit_or_move_cursor                ; Call digit printing routine
    PLA                                           ; Get original accumulator value off of the stack
    AND #&0F                                      ; Now remove most significant digit value, leaving least significant digit in low nibble

.print_digit_or_move_cursor
    BNE print_digit                               ; If A != 0 then we can print the print_digit
    LDX zp_82                                     ; Load &82 value
    BNE print_digit                               ; If &82 is not 0 then we can print the digit
    LDA #9                                        ; If we get here them this means we haven't begun to show a score value
    BNE move_cursor_right                         ; so just move cursor right instead (effectively printing a space)
; &42F8 referenced 2 times by &0BEE, &0BF2
.print_digit
    INC zp_82                                     ; We have a digit to print.  Add ASCII '0' to it so that it will
    ORA #&30 ; '0'                                ; have the correct ASCII value and print it.
; &42FC referenced 1 time by &0BF6
.move_cursor_right
    JMP oswrch                                    ; Write character (either the score digit, or move cursor right depending on the code path)

    EQUB &3A                                      ; This byte appears to be unused.

.reloc_0900_end

ORG &4300

; Main entry point that relocates the file so...
.relocation_code_begin
.entry_point_4300
    LDA #osbyte_read_write_escape_break_effect
    STA L801B
    LDX #2
    JSR osbyte                                    ; *FX200,2 - disable escape and clear memory on break; Read/Write ESCAPE+BREAK effects
    LDA #osbyte_disable_event
    LDX #event_start_of_vertical_sync
    JSR osbyte                                    ; Disable 'Start of vertical sync' event (X=4)
    LDA #osbyte_tape
    JSR osbyte                                    ; Select TAPE filing system

    ; Set up &80-&81 with main code relocation destination address &C00
    ; And &82-&83 with main code relocation source address &1900
    ; This is used further down to relocate the main game code after some other code
    ; relocation takes place first 

    LDX #&24 ; '$'
    LDY #0
    STY dest_screenaddr_zp
    STY zp_82
    LDA #&0C                                      ; loads address &0C00 into &80-81
    STA dest_screenaddr_zp + 1
    LDA #&19
    STA zp_83                                     ; loads address &1900 into &82-83


; This loop relocates data from...
; &3D00-&3FFF to &400-&6FF
; &4000-&42FF to &900-&BFF

.loop_relocate_data
    LDA data_to_relocate_4000,Y
    STA run_music_and_pause_waiting_for_timer_interrupt_900,Y;
    LDA data_to_relocate_4100,Y
    STA relocated_data_A00,Y
    LDA data_to_relocate_4200,Y
    STA relocated_data_B00,Y
    LDA data_to_relocate_3D00,Y
    STA relocated_data_400,Y
    LDA data_to_relocate_3E00,Y
    STA relocated_data_500,Y
    LDA data_to_relocate_3F00,Y
    STA relocated_data_600,Y
    DEY
    BNE loop_relocate_data


; This loop relocates data from...
; &1900-&3CFF to &C00-&2FFF

; &434D referenced 2 times by &4352, &4359
.loop_relocate_more_data
    LDA (zp_82),Y
    STA (dest_screenaddr_zp),Y
    DEY
    BNE loop_relocate_more_data
    INC dest_screenaddr_zp + 1
    INC zp_83
    DEX
    BNE loop_relocate_more_data
    LDX #7                                        ; Sound on by default.
    STX sound_on_off_flag_zp

; Initialisation for game zero values in &70 to &7F

    LDX #&0F  

.loop_initialize_70_7F_to_zero
    LDA #0
    STA &70,X
    DEX
    BPL loop_initialize_70_7F_to_zero
    LDA #&11
    STA zp_70_sound_channel
    LDX #&21

.loop_relocate_zp_data
    LDA data_to_relocate_to_zp_40,X
    STA &40,X
    DEX
    BPL loop_relocate_zp_data

    LDX #&17

.loop_print_press_space_or_fire
    LDA press_space_or_fire_string_data,X
    JSR oswrch                                    ; Write character
    DEX
    BNE loop_print_press_space_or_fire
    JMP wait_for_input_space_or_fire

.data_to_relocate_to_zp_40

; Following 8 bytes are the pitch in the chrry pitch sound, which raises the pitch for each one 
; eaten in a continguous manor (player does not pause)

; &4384 referenced 3 times by &12EC, &436E, &4371
    EQUB &94             ; 0040: 94
    EQUB &9C             ; 0041: 9C
    EQUB &A4             ; 0042: A4
    EQUB &A8             ; 0043: A8
    EQUB &B0             ; 0044: B0
    EQUB &B8             ; 0045: B8
; &438A referenced 1 time by &1192
    EQUB &C0             ; 0046: C0
; &438B referenced 1 time by &1D6E
    EQUB &C4             ; 0047: C4
    EQUB &10, &20
; &438E referenced 1 time by &118F
    EQUB &40, &60, &80, &99
; &4392 referenced 1 time by &118C
    EQUB &10, &B0, &7C, &D0
; &4396 referenced 1 time by &1186
    EQUB &10, &90, &5C, &B0
; &439A referenced 1 time by &1189
    EQUB   4, &B4, &80, &D4,   4, &94, &60, &B4
    EQUB &10,   4,   4

.press_space_or_fire_string_data
    EQUB 4
    EQUS "ERIF ro ECAPS sserP"
    EQUB   4,   0, &1F,   0

.relocation_code_end

; Build code section for beebasm

main_code_length = main_code_end - main_code_begin
reloc_400_length = reloc_0400_end - reloc_0400_begin
reloc_900_length = reloc_0900_end - reloc_0900_begin
relocation_code_length = relocation_code_end - relocation_code_begin

PRINT "MR.EE code sections have been assembled!"
PRINT "========================================"
PRINT ""
PRINT "Main Code : ( ", ~main_code_begin, " -", ~main_code_end, "), length ", ~main_code_length 
PRINT "reloc 400: ( ", ~reloc_0400_begin, " -", ~reloc_0400_end, "), length ", ~reloc_400_length 
PRINT "reloc 900: ( ", ~reloc_0900_begin, " -", ~reloc_0900_end, "), length ", ~reloc_900_length 
PRINT "reloc 900: ( ", ~relocation_code_begin, " -", ~relocation_code_end, "), length ", ~relocation_code_length 

; Current save routine (build_vdfs.sh will assemble this into main MREE binary)
SAVE "R-1-0C00", main_code_begin, main_code_end
SAVE "R-2-0400", reloc_0400_begin, reloc_0400_end
SAVE "R-3-0900", reloc_0900_begin, reloc_0900_end
SAVE "R-4-4300", relocation_code_begin, relocation_code_end

; Better code, save in one block, but at the moment this doesn't work and is WIP.

;COPYBLOCK main_code_begin, main_code_end, &1900
;COPYBLOCK reloc_0400_begin, reloc_0400_end-1, &3D00
;COPYBLOCK reloc_0900_begin, reloc_0900_begin-1, &4000
;SAVE "build_vdfs/R-4-4000", &3D00, relocation_code_end