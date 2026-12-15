# Contributing

## Layout

```
mods/
  <mod-name>/
    README.md     what it does, how to install it, credits
    mod.json      name and version
    images/       header and screenshots
    package/      exactly what goes inside the zip
tools/
  build.py        makes the zip
```

`.pak` files are too big for git, so they are ignored. Get them from the mod's release zip and put them back in `package/` before you build.

## Add a mod

1. Create `mods/<mod-name>/` with the layout above. Use lowercase words and hyphens.
2. Put `modinfo.ini` and the mod files in `package/`. For several options in one zip, give each its own subfolder and `modinfo.ini`.
3. Credit the original author, link to the original mod, and say where they allow it to be shared. Mods without permission can't be released here.
4. Add a row to the table in the main `README.md`.

## Release

1. Update `version` in `mod.json` and in each `modinfo.ini`.
2. Run `python tools/build.py <mod-name>`. The zip is saved in `dist/`.
3. Test the zip in the game.
4. Publish it with its own tag, so every mod keeps separate versions:

```
gh release create <mod-name>-v1.1 dist/<mod-name>-v1.1.zip --title "<Mod Name> v1.1"
```
