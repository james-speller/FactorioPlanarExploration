local FEY_SURFACE_NAME = "Fey"

local function create_fey_surface()
  if game.surfaces[FEY_SURFACE_NAME] then
    return game.surfaces[FEY_SURFACE_NAME]
  end

  -- Basic map-gen settings; tweak however you like
  local map_gen_settings = {
    terrain_segmentation = "normal",
    water = "low",
    default_enable_all_autoplace_controls = true,

    -- Make sure silver-ore is enabled on this surface
    autoplace_controls = {
      ["silver-ore"] = { frequency = "normal", size = "normal", richness = "normal" }
    }
  }

  local surface = game.create_surface(FEY_SURFACE_NAME, map_gen_settings)

  -- Optional: set a default spawn point
  surface.request_to_generate_chunks({0, 0}, 4)
  surface.force_generate_chunk_requests()

  return surface
end

script.on_init(function()
  create_fey_surface()
end)

-- If the mod is added to an existing save, ensure the surface exists
script.on_configuration_changed(function(cfg)
  create_fey_surface()
end)

-- Command to teleport player to the Fey surface for testing:
commands.add_command(
  "goto-fey",
  "Teleport your character to the Fey surface (0,0).",
  function(command)
    if not command.player_index then return end

    local player = game.get_player(command.player_index)
    if not player or not player.valid then return end

    local surface = create_fey_surface()

    -- Find a safe spot near the origin
    local position = surface.find_non_colliding_position("character", {0, 0}, 32, 1) or {0, 0}
    player.teleport(position, surface)
    player.print("Welcome to the Fey!")
  end
)
