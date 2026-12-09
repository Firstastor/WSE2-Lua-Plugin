local SPEED_3X = 1
local SPEED_6X = 1

local function toggle_speed()
    if game.key_is_down(game.const.triggers.key_left_shift) and game.key_clicked(game.const.triggers.key_y) then
        game.options_set_cheat_mode(1)
        SPEED_6X = SPEED_6X % 6 * 5 + 1
        game.set_fixed_point_multiplier(1)
        game.mission_set_time_speed(SPEED_6X)
        game.options_set_cheat_mode(0)
        return false
    elseif game.key_clicked(game.const.triggers.key_y) then
        game.options_set_cheat_mode(1)
        SPEED_3X = SPEED_3X % 3 * 2 + 1
        game.set_fixed_point_multiplier(1)
        game.mission_set_time_speed(SPEED_3X)
        game.options_set_cheat_mode(0)
        return false
    end
end

for i = 0, game.getNumTemplates() - 1 do
    game.addTrigger(i, 0, 0, 0, toggle_speed)
end
