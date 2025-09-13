dofile_once("data/scripts/gun/gun.lua")
ACTION_MAP = ACTION_MAP or {}
if #ACTION_MAP == 0 then
	for _, v in ipairs(actions) do
		ACTION_MAP[v.id] = v.description
	end
end

local me = GetUpdatedEntityID()
local item_action = EntityGetFirstComponentIncludingDisabled(me, "ItemActionComponent")
if not item_action then return end
local action_id = ComponentGetValue2(item_action, "action_id")
local description = ACTION_MAP[action_id]
local item = EntityGetFirstComponentIncludingDisabled(me, "ItemComponent")
if not item then return end
ComponentSetValue2(item, "ui_display_description_on_pick_up_hint", true)
ComponentSetValue2(item, "ui_description", description)
