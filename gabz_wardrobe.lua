--[[
-                                  _________________
-                                 /                /|
-    O__________________O        /________________/ |
-    |                  |        |_______________|  |
-    |  Gabz-Wardrobe   |        |       |  __--'|  |
-    |      v 1.0       |        |       | |     |  |
-    |       :3         |        |       |×|     |  |
-    |                  |        |      O| |     |  |
-    O------------------O        |       | |O    |  |
-                                |       | |     |  |
-                                |_______| |     |  |
-          |manage|              |_________|__--'|  |
-   Easily |create| outfits      |      <=>      |  /
-          | swap |              |_______________| /
-                                |_______________|/
]]


-- CLOTHING SETS
--
-- Name, Icon, Color (R, G, B), Type, Texture File (if Type is "Custom")
--
-- This script returns the table, used for requiring on something else (for the re-ping for example.)



local main_action_wheel_page_name = "mainPage"

local use_secondary_texture = false


local clothingsets = {
    --{"Example Outfit", "minecraft:redstone", 1, 1, 0.5, "Custom", "folder1/fileName"},
}

local bodyTexturable = {
    --models.model.root
}


-- IMPORTANT!!!! (please read this ! ! !)

-- if other script uses this, make sure to make it an API and require it here instead

local resources_textures = {}
for _, path in ipairs(resources:getPaths()) do
  if path:match("%.png$") then
    local buffer = data:createBuffer()
    local stream = resources:get(path)
    buffer:readFromStream(stream)
    buffer:setPosition(0)
    local name = path:match("(.+)%.png$"):gsub('/','.')
    resources_textures[name] = textures:read(name,buffer:readBase64(buffer:available()))
    buffer:close()
    stream:close()
  end
end


function events.entity_init()

local mainPage = action_wheel:getPage(main_action_wheel_page_name)


-- Wardrobe Page


local wardrobe = action_wheel:newPage()


-- Enter wardrobe


local action = mainPage:newAction()
    :title(toJson({
		text = "Wardrobe",
		color = "#fff34c",
		bold = true,
		}))
    --:item("minecraft:note_block")
    :setTexture(textures:fromVanilla("up", "figura:textures/font/emojis/minecraft_blocks.png"), 16, 208, 8, 8, 1.5)
    :hoverColor(1, 0, 1)

    :onLeftClick(function()
        action_wheel:setPage(wardrobe)
    end)

    :onRightClick(function()
        pings.setSkin("skin", "none")
        config:save("clothingSet", nil)
end)


-- Wardrobe clothing change module




local partCount = 150

function Sparkle()

    if not player:isLoaded() then return end
    
    if avatar:getPermissionLevel() == "DEFAULT" then
        partCount = 30

    elseif avatar:getPermissionLevel() == "HIGH" then
        partCount = 100

    end

    for i = 1, partCount do
        
        local vx = (math.random() * 2 - 1) * 0.05
        local vy = (math.random() * 2 - 1) * 0.2
        local vz = (math.random() * 2 - 1) * 0.05
        

        local randomPosX = (math.random() * 2 - 1) * 0.45
        local randomPosY = (math.random() * 2 - 1) * 0.66 + 1
        local randomPosZ = (math.random() * 2 - 1) * 0.45

        local spawned = particles:newParticle(
        "end_rod",
        player:getPos() + vec(

            randomPosX,
            randomPosY, 
            randomPosZ),

        vec(vx, vy, vz))

        local particlePos = spawned:getPos()
        spawned:setLifetime(15)
        :setColor(0.5 + randomPosX, 0.5 + randomPosY / 3.5, 0.5 + randomPosZ)
        :setScale(math.clamp(math.random() * 1.5, 0.25, 1))
        
    end
end


function pings.setSkin(skin, texture, sparkles)

    for _, part in pairs(bodyTexturable) do
        if use_secondary_texture then
            part:setSecondaryTexture(skin, resources_textures[texture])
        else
            part:setPrimaryTexture(skin, resources_textures[texture])
        end
    end
    

    if not sparkles then
        Sparkle()
    end
end






function NewClothing(title, item, r, g, b, texture, file, index)
    local action = wardrobe:newAction()
    :title(title)
    :item(item)
    :setHoverColor(r, g, b)

    :onLeftClick(function()
        pings.setSkin(texture, file)
        config:save("clothingSet", index)
    end)

    :onRightClick(function()
        action_wheel:setPage(mainPage)
    end)
end

for i, list in ipairs(clothingsets) do
    NewClothing(list[1], list[2], list[3], list[4], list[5], list[6], list[7], i)
end




	-- Set Minecraft Skin for everyone

	for _, part in pairs(bodyTexturable) do
        part:setSecondaryTexture("SKIN")
    end

end


return clothingsets
