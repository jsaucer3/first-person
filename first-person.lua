-- name: First Person
-- description: Changes all player's POV to first person. Very trippy!
-- category: Misc
-- author: jsaucer3

local set_fp, v_copy, v_set = set_first_person_enabled, vec3f_copy, vec3s_set

local function on_mario_update(m)
    if m.playerIndex ~= 0 then return end

    local flying = (m.action == ACT_FLYING)
    local swimming = (m.action & ACT_GROUP_MASK) == ACT_GROUP_SUBMERGED

    if SM64COOPDX_VERSION ~= nil then
        set_fp(not flying)
    end

    if flying and _G.gCamera ~= nil then
        local cam = _G.gCamera
        local yaw = m.faceAngle.y
        local pitch = -m.faceAngle.x

        cam.pos.x = m.pos.x + 30 * coss(yaw)
        cam.pos.y = m.pos.y + 120
        cam.pos.z = m.pos.z + 30 * sins(yaw)
        cam.focus.x = m.pos.x + 500 * coss(yaw)
        cam.focus.y = m.pos.y + 120 + (500 * sins(pitch))
        cam.focus.z = m.pos.z + 500 * sins(yaw)
    end

    if swimming and _G.gCamera ~= nil then
        local cam = _G.gCamera
        local mObj = m.marioObj
        cam.focus.y = cam.pos.y - (500 * sins(mObj.oMarioSwimPitch))
    end

    if m.action ~= ACT_FIRST_PERSON then
        v_copy(m.marioObj.header.gfx.pos, m.pos)
        v_set(m.marioObj.header.gfx.angle, 0, m.faceAngle.y, 0)
    end
end

hook_event(HOOK_MARIO_UPDATE, on_mario_update)
