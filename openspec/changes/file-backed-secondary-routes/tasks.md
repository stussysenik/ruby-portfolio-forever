## 1. Content Layer

- [x] 1.1 Add YAML-backed content files for terminal, academia, likes, and gifts derived from the legacy portfolio source material
- [x] 1.2 Add content models and repository loaders for the new secondary route entities

## 2. Routes And Rendering

- [x] 2.1 Add Rails routes and controller actions for `/terminal`, `/academia`, `/likes`, and `/gifts`
- [x] 2.2 Build ERB views for the secondary editorial routes using the existing shell patterns
- [x] 2.3 Add purposeful discovery links for the new secondary routes without expanding the primary rail navigation

## 3. Terminal Interaction

- [x] 3.1 Implement a Stimulus controller for local terminal command history, command parsing, and safe command output
- [x] 3.2 Wire the terminal view to the local command registry and route navigation behavior

## 4. Verification

- [x] 4.1 Validate Zeitwerk and asset/runtime boot after the new content models and controller are added
- [x] 4.2 Verify `200` responses for `/terminal`, `/academia`, `/likes`, and `/gifts`
