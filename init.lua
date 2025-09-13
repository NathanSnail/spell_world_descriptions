---@type nxml
local nxml = dofile_once("mods/spell_world_descriptions/lib/nxml/nxml.lua")

local paths = { "data/entities/misc/custom_cards/action.xml", "data/entities/base_custom_card.xml" }

-- TODO: we need to generate translations for spells without existing translations
for _, path in ipairs(paths) do
	for content in nxml.edit_file(path) do
		content:add_child(nxml.new_element("LuaComponent", {
			_tags = "enabled_in_world",
			execute_every_n_frame = true,
			remove_after_executed = true,
			script_source_file = "mods/spell_world_descriptions/files/scripts/add_description.lua",
		}))
	end
end
