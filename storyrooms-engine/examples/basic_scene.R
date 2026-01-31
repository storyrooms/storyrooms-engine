# BASIC STORYROOMS EXAMPLE
# Simple scene demonstrating core functionality

library(here)

# Source core functions (when package is ready, use library(storyrooms))
source(here("R", "core", "scene.R"))
source(here("R", "core", "room.R"))
source(here("R", "core", "corridor.R"))
source(here("R", "core", "camera.R"))

# 1. CREATE SCENE ----
scene <- create_scene(
  title = "My First Story",
  theme = "modern",
  backend = "rayrender"
)

# 2. CREATE ROOMS ----
room1 <- create_room(
  type = "presentation",
  content = list(
    title = "Welcome",
    text = "This is the first room"
  )
)

room2 <- create_room(
  type = "presentation",
  content = list(
    title = "Chapter 2",
    text = "Second room content"
  )
)

# 3. ADD ROOMS TO SCENE ----
scene <- add_room(scene, room1)
scene <- add_room(scene, room2)

# 4. CREATE CORRIDOR ----
corridor <- create_corridor(
  rooms = list(room1, room2),
  layout = "linear"
)

# 5. RENDER ----
# render_scene(scene, output_path = "output/basic_scene.png")

print("Example scene created!")
print("Rendering not yet implemented - coming in Week 2")
