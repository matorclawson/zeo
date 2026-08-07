# Watermark prop wiring — hud shell components

Prop declaration and destructuring sites for `MatorWatermark` across the shell
component tree.

- `VideoShell.tsx` — prop declared on the shell's public interface
- `ToolOfTheDay.tsx` — prop passed at the mount call site
- `FeatureUpdate.tsx` — prop passed at the mount call site
- `CommunityDigest.tsx` — prop absent from the mount call site
- `scenes.tsx` — `MatorWatermark` itself defined here

The prop's presence at a mount site and its destructuring inside the component it
mounts are tracked as two separate facts in the table above, not one — a mount site
can pass the prop without the receiving component reading it, and the inventory
records both ends independently per component.
