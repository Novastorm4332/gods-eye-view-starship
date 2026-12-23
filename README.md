# Live Starship flights for God's Eye View

An add-on for [God's Eye View](https://github.com/bilawalsidhu/gods-eye-view) that shows a live SpaceX Starship flight on the globe:

- the ship and Super Heavy as detailed Block 3 models, the full stack until the real hot staging, with an estimated booster return to the tower;
- the flown track, ground track and predicted path;
- a card with the mission clock, altitude, speed, position, phase, next planned event, the booster's broadcast reading, all 33 + 6 engines lit or dark, and Go to / Follow / Hide;
- the app's own follow camera, as smooth as the ISS up close, which eases in as the ship comes down to land;
- real MECO, hot staging, boostback, landing-burn, engine-cutoff and relight times, read from the engine log of SpaceX's webcast.

It shows itself only while a flight is on. It is the same code as the upstream pull request [bilawalsidhu/gods-eye-view#2635](https://github.com/bilawalsidhu/gods-eye-view/pull/2635), for anyone who wants it before (or instead of) a merge.

## Install

```bash
git clone https://github.com/Novastorm4332/gods-eye-view-starship.git
./gods-eye-view-starship/install.sh /path/to/gods-eye-view
```

Then turn the feeds on in God's Eye View's `.env` and restart it:

```
STARSHIP_FEED_URL=default
STARSHIP_WEBCAST_URL=default
```

Tested against God's Eye View `main` at `b31eb695f` (2026-12-22): `npm run build` and the add-on's tests pass after installing. A later God's Eye View may need the patch refreshed; `install.sh` stops and says so rather than half-applying.

Remove it with `./gods-eye-view-starship/uninstall.sh /path/to/gods-eye-view`.

## Where the data comes from

[stardash.live](https://stardash.live/), an unofficial Starship tracker run by one person (@stardashlive on X). It has two feeds: `/api/feed` (positions, tracks and the predicted path) and `clouds.stardash.live/webcast/v1/live.json` (speeds, altitudes and engine states read off SpaceX's webcast). It publishes no terms of use, so the feeds are off until you set the variables above. The server relay polls only while a browser is open (every 5 s during a flight, else every minute) and serves every browser from that one poll. Please keep it that way.

When a flight has no position in the feed, the layer can fly a simulated ship instead. That only exists for Flight 16: an orbit fitted to stardash.live's own simulation. It is labelled "simulated from flight plan" on the globe and the card.

## Credits and licences

- **Code:** MIT, as God's Eye View.
- **3D models** (`models/`): "[SpaceX Starship Block 3](https://sketchfab.com/3d-models/spacex-starship-block-3-6f6c6f88a3eb4b4d822fdca66733fbb2)" by **Clarence365**, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Reduced (engines decimated), turned into God's Eye's fleet frame, scaled to the published lengths (52.1 / 72.3 / 124.4 m) and recompressed (meshopt + WebP). They are credited on the card and in God's Eye's Data attribution.
- **Data:** stardash.live, credited on the card.
