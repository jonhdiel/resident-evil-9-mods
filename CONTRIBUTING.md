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

`.pak` files are too big for git, so they are ignored. Get them from the mod's zip in the latest release and put them back in `package/` before you build.

## Add a mod

1. Create `mods/<mod-name>/` with the layout above. Use lowercase words and hyphens.
2. Put `modinfo.ini` and the mod files in `package/`. For several options in one zip, give each its own subfolder and `modinfo.ini`.
3. Credit the original author, link to the original mod.
4. Add a row to the table in the main `README.md`.

## Release

Every release holds the zips of all the mods, including the ones that didn't change.

1. For each mod you changed, update `version` in `mod.json` and in each `modinfo.ini`.
2. Run `python tools/build.py <mod-name>` for every mod. The zips are saved in `dist/`.
3. Test the changed zips in the game.
4. Update the download links in the main `README.md` and in each mod's `README.md`.
5. Publish one release with the current zip of each mod:

```
gh release create v1.1 <zip of each mod> --title "Resident Evil 9 Mods v1.1"
```
