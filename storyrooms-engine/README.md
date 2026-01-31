# StoryRooms Engine

**Core 3D scene creation engine for StoryRooms**

Transform data into living 3D experiences.

## Overview

StoryRooms Engine is the foundation layer that powers all StoryRooms templates. It provides a unified API for creating 3D scenes, rooms, corridors, and animations - independent of the rendering backend.

## Architecture

```
LAYER 2: SCENE ENGINE (this repo)
  ├── Rooms
  ├── Corridors  
  ├── Animation
  └── Camera control
       ↓
LAYER 1: RENDERING BACKEND
  └── Rayrender (current), Three.js (future), Blender (future)
```

## Features

- **Scene Management** - Create and organize 3D scenes
- **Room System** - Modular room creation with flexible layouts
- **Corridor System** - Connect rooms with navigable corridors
- **Camera Control** - Automated camera paths and transitions
- **Animation** - Timeline-based animation system
- **Backend Agnostic** - Switch rendering backends without changing code

## Installation

```r
# Install from GitHub (when ready)
# remotes::install_github("storyrooms/storyrooms-engine")

# For now, clone and source:
source("R/core/scene.R")
source("R/core/room.R")
source("R/core/corridor.R")
```

## Quick Start

```r
library(storyrooms)

# Create a simple scene
scene <- create_scene(
  title = "My First Story",
  theme = "modern"
)

# Add a room
room1 <- create_room(
  scene = scene,
  type = "presentation",
  content = list(
    image = "slide1.png",
    title = "Welcome"
  )
)

# Render
render_scene(scene, backend = "rayrender")
```

## Project Structure

```
storyrooms-engine/
├── R/
│   ├── core/           # Core scene components
│   ├── objects/        # 3D objects library
│   ├── animation/      # Animation system
│   └── export/         # Export utilities
├── backends/
│   └── rayrender/      # Rayrender implementation
├── examples/
│   └── basic_scene.R
└── tests/
```

## Documentation

- [API Reference](docs/api.md) - Coming soon
- [Architecture Guide](docs/architecture.md) - Coming soon
- [Adding Backends](docs/backends.md) - Coming soon

## Status

🚧 **Under Development** - Week 1-2 of 30-day roadmap

Current focus:
- Extracting core functionality from templates
- Defining stable API
- Backend abstraction layer

## Roadmap

- **Week 1-2**: Extract core from templates
- **Week 3-4**: Stable API for templates
- **Month 2**: Documentation + examples
- **Month 3**: Package release

## Contributing

This is currently a solo project by Henrik Söderholm. Contributions welcome once API stabilizes.

## License

MIT License - See LICENSE file

---

**Part of the StoryRooms ecosystem:**
- [storyrooms-templates](https://github.com/storyrooms/storyrooms-templates) - Ready-to-use templates
- [storyrooms-showcase](https://github.com/storyrooms/storyrooms-showcase) - Portfolio & marketplace

**Created by:** Henrik Söderholm  
**Website:** Coming soon at storyrooms.se
