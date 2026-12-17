local cheat = 0
local mutex = 0
local speed = 1

local function before_battle()
    if mutex == 0 then
        mutex = 1
        cheat = game.op.options_get_cheat_mode()
    end
    game.options_set_cheat_mode(1)
end

local function toggle_speed()
    if game.key_clicked(game.const.triggers.key_y) then
        if mutex == 0 then
            mutex = 1
            cheat = game.op.options_get_cheat_mode()
            game.options_set_cheat_mode(1)
        end
        speed = speed % 3 * 2 + 1
        game.set_fixed_point_multiplier(1)
        game.mission_set_time_speed(speed)
        return false
    end
end

local function after_battle()
    mutex = 0
    speed = 1
    game.set_fixed_point_multiplier(1)
    game.mission_set_time_speed(speed)
    if cheat == 0 then
        game.options_set_cheat_mode(0)
    end
    return true
end

for i = 0, game.getNumTemplates() - 1 do
    if game.getTemplateId(i) ~= "mst_conversation_encounter" then
        game.addTrigger(i, -20, 0, 0, before_battle)
        game.addTrigger(i, -21, 0, 0, after_battle)
        game.addTrigger(i, 0, 0, 0, toggle_speed)
    end
end

game.hookScript("finish_mission", after_battle)
