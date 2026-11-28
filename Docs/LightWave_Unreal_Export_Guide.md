# LightWave 3D Modeling Checklist + Unreal Engine 5 Export Settings
## Haiti Urban Tactical – Character & Environment Assets

### 1. Modeling Guidelines (LightWave)
- **Polycount target**
  - Characters (UDMO / CIMO / SWAT): 8k–15k triangles each (game-ready)
  - Props (walls, cars, rubble): 1k–5k triangles
  - Buildings: modular pieces, 2k–8k each
- Keep clean topology (quads preferred, avoid n-gons on deforming areas)
- Separate head, body, and weapon for easier rigging later
- Use real reference photos (UDMO desert camo + POLICE vest, CIMO, black SWAT with PNH/Haitian flag)
- Scale: 1 unit = 1 meter (character height ≈ 1.8 m)

### 2. UV Mapping
- One UV set per material (or Atlas if preferred)
- 0–1 UV space, minimal stretching
- 2048×2048 or 4096×4096 texture resolution recommended
- Pack islands efficiently

### 3. Texturing
- Base Color, Normal, Roughness, Metallic (PBR)
- Match real uniforms: desert camo, black tactical gear, yellow “POLICE”, Haitian flag patches
- Use LightWave’s texture nodes or export to Substance / Photoshop

### 4. Rigging (optional in LightWave or do in Unreal)
- Simple biped skeleton if animating in LightWave
- Or export as static mesh and rig in Unreal / Cascadeur later

### 5. Export Settings (LightWave → FBX for Unreal)
1. File → Export → FBX
2. Settings:
   - Scale: 1.0 (or adjust so character is ~1.8 m tall in Unreal)
   - Up Axis: Y-Up (Unreal standard) or test both
   - Include: Geometry + UVs + Materials (textures as separate files)
   - Embed Media: Off (export textures separately)
   - Smoothing Groups: On
   - Triangulate: Optional (Unreal can triangulate)
3. Export characters and modular environment pieces separately
4. Name files clearly: `UDMO_Operator.fbx`, `CIMO_Operator.fbx`, `SWAT_Operator.fbx`, `ConcreteWall_01.fbx`, etc.

### 6. Import into Unreal Engine 5
1. Drag FBX into Content Browser
2. Import settings:
   - Import Mesh: On
   - Import Materials / Textures: On
   - Generate Lightmap UVs: On (if not done)
   - Transform: Check scale (character should be ~180 units tall if using cm)
   - Collision: Auto-generate simple for cover objects
3. Place in level and test with the existing CoverComponent logic

### 7. Quick Workflow Tips
- Model one full character first (recommend starting with UDMO)
- Test export/import early with a simple cube to confirm scale
- Use the concept sheets as direct reference while modeling
- Keep modular pieces so you can build different Port-au-Prince streets quickly

### Concept References
- Character turnarounds: UDMO, CIMO, SWAT
- Isometric street layout concept
- Original police reference photos

Save this file in your project `Docs/` folder and keep updating it as you progress.
