local cheat = false
local mutex = false
local speed = 1

local function before_battle()
    if not mutex then
        mutex = true
        cheat = game.op.options_get_cheat_mode()
    end
    game.options_set_cheat_mode(1)
end

local function toggle_speed()
    if game.key_clicked(game.const.triggers.key_y) then
        speed = speed % 3 * 2 + 1
        game.set_fixed_point_multiplier(1)
        game.mission_set_time_speed(speed)
        return false
    end
end

local function after_battle()
    mutex = false
    speed = 1
    game.set_fixed_point_multiplier(1)
    game.mission_set_time_speed(speed)
    if not cheat then
        game.options_set_cheat_mode(0)
    end
end

for i = 0, game.getNumTemplates() - 1 do
    game.addTrigger(i, -20, 0, 0, before_battle)
    game.addTrigger(i, -75, 0, 0, after_battle)
    game.addTrigger(i, 0, 0, 0, toggle_speed)
end
