# RiftWii saves

The catalogue of saves behind **Get a save** on a game's Saves page in
RiftWii, published at `https://riftwii.github.io/saves/saves.json`.

**No save is hosted here.** Each record points at a save its maker uploaded
to [GameBanana](https://gamebanana.com), downloaded from GameBanana's own
servers and pinned by its SHA-256, so the Wii installs exactly the file that
was checked. The record links to the save's GameBanana page, where its maker
is credited.

A save is listed when the Wii can install it safely (an extracted Wii save
with its banner, or a GameCube GCI, matched to an exact game ID) and is
shown as "Get it on a PC" when it is an encrypted `data.bin`. What is left
out, and why, is in each nightly run's `gamebanana-evidence` artifact. The
rules: RiftWii's
[docs/SAVES.md](https://github.com/KakarottoCake/Riftwii/blob/main/docs/SAVES.md).

`manifests/` is for reviewed saves from other sources (see docs/SAVES.md,
"The catalogue repository to create"); it is empty for now.

## Leaving a save out

If you made a save and don't want it in RiftWii's catalogue, open an issue
with its GameBanana link. Its id goes in `excluded.txt` and the next night's
catalogue leaves it out.
