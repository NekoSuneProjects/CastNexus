# CastNexus

<p align="center"><img src="assets/brand/castnexus-logo.png" alt="CastNexus logo" width="220"></p>

**CastNexus** is a self-hosted broadcast control studio for restreaming sources to multiple destinations, adding browser/HTML overlays, switching broadcast profiles, running an always-on music station, and rerunning authorized Twitch/YouTube/video content.

It is designed around three main profile workflows:

1. **PC Streaming** — OBS, Streamlabs or another RTMP encoder publishes to CastNexus, or the profile can use CastNexus's Twitch HLS / VOD rerun engine as its program source.
2. **Console Streaming** — a supported console Twitch broadcast is intercepted on the network and routed through CastNexus.
3. **Music 24/7** — Docker renders a full music scene with a live spectrum and continuously publishes the active profile's uploaded music without needing OBS open.

CastNexus uses **MediaMTX** for ingest/playback, **FFmpeg** for destination fan-out and audio/video processing, **yt-dlp nightly + Deno** for supported Twitch/YouTube URL resolving, and an optional **headless Chromium compositor** for server-side overlays.

Public installations can use the CastNexus hosted OAuth broker so users do
not need to create Twitch or Google developer applications. Provider client
secrets remain on the broker, while one-time PKCE transactions connect Docker,
Desktop and CLI installations. See [`docs/HOSTED-OAUTH.md`](docs/HOSTED-OAUTH.md).

---

## Screenshots

Click any tile to open the full-size image.

<table>
  <tr>
    <td width="33%" align="center"><a href="Screenshots/chrome_VWIe4CaoUu.png"><img src="Screenshots/chrome_VWIe4CaoUu.png" alt="Overview"></a><br><sub><b>Overview</b> — live program status, at-a-glance tiles and the program preview</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_arviMF4h91.png"><img src="Screenshots/chrome_arviMF4h91.png" alt="Watch this feed"></a><br><sub><b>Watch this feed</b> — the VRChat-ready HLS url plus browser player, WHEP, RTSP and SRT</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_fzikzGNOn6.png"><img src="Screenshots/chrome_fzikzGNOn6.png" alt="Settings"></a><br><sub><b>Settings</b> — account, public playback links and the public base URL override</sub></td>
  </tr>
  <tr>
    <td width="33%" align="center"><a href="Screenshots/chrome_7yYMql2Jbh.png"><img src="Screenshots/chrome_7yYMql2Jbh.png" alt="Other clients"></a><br><sub><b>Other clients</b> — WHEP for OBS 30+, RTSP for VLC/ffmpeg, SRT contribution, security notes</sub></td>
    <td width="33%" align="center"><a href="Screenshots/firefox_U88NyzeNKM.png"><img src="Screenshots/firefox_U88NyzeNKM.png" alt="Sources · PC"></a><br><sub><b>Sources · PC</b> — per-profile RTMP ingest and profile isolation, so a second OBS can idle</sub></td>
    <td width="33%" align="center"><a href="Screenshots/firefox_grBQoVotf0.png"><img src="Screenshots/firefox_grBQoVotf0.png" alt="Sources · Console"></a><br><sub><b>Sources · Console</b> — DNS capture host, masked Twitch key and the overlay compositor toggle</sub></td>
  </tr>
  <tr>
    <td width="33%" align="center"><a href="Screenshots/chrome_2HjFfVV5by.png"><img src="Screenshots/chrome_2HjFfVV5by.png" alt="Sources · 24/7 Music"></a><br><sub><b>Sources · 24/7 Music</b> — the Docker music publisher on air with its own path and readiness</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_OOq1NtXrmf.png"><img src="Screenshots/chrome_OOq1NtXrmf.png" alt="Destinations"></a><br><sub><b>Destinations</b> — multi-destination fan-out with per-output layout</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_8IfvSPlesW.png"><img src="Screenshots/chrome_8IfvSPlesW.png" alt="Add destination"></a><br><sub><b>Add destination</b> — 20 platforms, with verified ingest servers auto-filled</sub></td>
  </tr>
  <tr>
    <td width="33%" align="center"><a href="Screenshots/chrome_tsETaLRkSz.png"><img src="Screenshots/chrome_tsETaLRkSz.png" alt="Output route"></a><br><sub><b>Output route</b> — auto-filled RTMPS server and source / 16:9 / 9:16 output layout</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_9XMn2cb8ee.png"><img src="Screenshots/chrome_9XMn2cb8ee.png" alt="Overlay Studio"></a><br><sub><b>Overlay Studio</b> — one master OBS url, live scene switching and sandboxed browser overlays</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_NSx2MEblTW.png"><img src="Screenshots/chrome_NSx2MEblTW.png" alt="Music 24/7"></a><br><sub><b>Music 24/7</b> — program monitor, now playing, spectrum and profile scene design</sub></td>
  </tr>
  <tr>
    <td width="33%" align="center"><a href="Screenshots/chrome_bBJfkc6sGA.png"><img src="Screenshots/chrome_bBJfkc6sGA.png" alt="Music library"></a><br><sub><b>Music library</b> — per-profile tracks in MP3, FLAC, OGG, WAV or M4A</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_cc10ELafXA.png"><img src="Screenshots/chrome_cc10ELafXA.png" alt="Reruns · engine"></a><br><sub><b>Reruns · engine</b> — Twitch live status, safe live routing and the detected video encoder</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_7tJCP6ixXv.png"><img src="Screenshots/chrome_7tJCP6ixXv.png" alt="Reruns · library"></a><br><sub><b>Reruns · library</b> — MediaMTX recordings, rerun sources and YouTube upload jobs</sub></td>
  </tr>
  <tr>
    <td width="33%" align="center"><a href="Screenshots/chrome_3D16JcrFlp.png"><img src="Screenshots/chrome_3D16JcrFlp.png" alt="Profiles"></a><br><sub><b>Profiles</b> — separate workspaces for PC, console and music, switched live</sub></td>
    <td width="33%" align="center"><a href="Screenshots/chrome_uqS9Tgolmq.png"><img src="Screenshots/chrome_uqS9Tgolmq.png" alt="New profile"></a><br><sub><b>New profile</b> — mode, colour and 16:9 / 9:16 default canvas</sub></td>
  </tr>
</table>

---

## Features

### Broadcast sources

- PC / OBS RTMP ingest using a CastNexus-generated key
- Console Twitch capture using the DNS + ARP/DNAT interception system
- **Twitch live HLS/m3u8 relay** for broadcasts you own/are authorized to relay
- **Twitch VOD / past-broadcast reruns**
- **YouTube video / past-livestream reruns**
- **profile-scoped uploaded video reruns**
- independent PC, console and internal rerun source detection
- automatic source failover
- configurable reconnect grace period
- Docker Music 24/7 source

The internal rerun engine publishes to `relay/<pc-key>`, while OBS remains on `live/<pc-key>`. They never publish to the same MediaMTX path.

### Restream destinations

Add as many per-account outputs as needed:

- RTMP
- RTMPS
- SRT
- Twitch
- YouTube
- Kick
- custom streaming servers

Destinations can be enabled/disabled live from the Studio UI and can independently use Source/passthrough, 16:9 Landscape, or 9:16 Vertical output.

### Reruns / VOD

Each profile gets a separate VOD/rerun library.

Supported inputs:

- Twitch live channel name or URL → resolved HLS/m3u8 relay
- Twitch VOD URL
- YouTube video / past livestream URL
- uploaded video file

Uploaded rerun videos live under:

```text
data/vod/<account-id>/<profile-id>/
```

They are **rerun assets only**. They are not exposed as Overlay Studio backgrounds or scene-media choices.

Remote Twitch/YouTube features require confirmation that you own the content or have permission to relay/rerun it.

#### YouTube URL resolving

CastNexus uses current **yt-dlp nightly** with **Deno**. The Docker dashboard image includes both, and Windows/Linux GitHub Release bundles include both beside the CastNexus executable.

YouTube can apply additional challenges to VPS/datacenter/hosting-provider IP ranges. A normal home/residential connection is generally more reliable for URL resolving, although it cannot guarantee every URL will work.

CastNexus intentionally does **not** request/import browser cookies. If YouTube returns a sign-in, cookie, anti-bot or related 403 challenge, CastNexus reports that condition and asks you to upload the video manually to the VOD library.

See [`docs/VOD-RERUNS.md`](docs/VOD-RERUNS.md).

### Overlay Studio

CastNexus provides one master Browser Source plus individual scene URLs.

Built-in scenes:

- Starting Soon
- BRB / Intermission
- Ending
- Offline
- Music / Radio
- Live badge
- Now Playing widget

Starting Soon supports both:

- a fixed date/time target
- **relative countdown from activation**, e.g. `10` minutes

With a 10-minute relative timer, every time Starting Soon is activated CastNexus creates a fresh target ten minutes from that moment.

Custom overlays:

- **Browser / iframe** — ideal for StreamElements, Streamlabs alerts, chat boxes and trusted browser widgets
- **HTML / CSS** — raw trusted custom overlay code
- **Text** — configurable text overlays
- **Music** — full spectrum/music visual scene

Browser overlays use a sandbox that allows the JavaScript commonly required by alert widgets without granting popup/forms/top-navigation permissions.

### Music / Radio

Music is isolated by profile. A PC Gaming profile can keep a creator-safe/NCS-style BRB library while a separate Radio profile contains an entirely different library.

Each profile has its own:

- track list and files
- shuffle / loop / volume settings
- playback timeline
- visual settings

PC/Console profiles can optionally play their own profile music only on Starting Soon / BRB / Ending scenes.

The music scene includes:

- 48 spectrum bars
- Web Audio `AnalyserNode`
- FFT size 256
- smooth 30 FPS visualizer
- procedural fallback spectrum
- animated vinyl
- title / artist metadata
- progress bar
- elapsed + total time
- clock
- station name
- custom accent/background/cover
- dedicated 16:9 and 9:16 compositions

### Profiles

Profiles work like separate broadcast workspaces. Examples:

- `PC Gaming`
- `Console Gaming`
- `CastNexus Radio`
- `Nekoryza 24/7`

A profile remembers its:

- mode: PC / Console / Music
- default canvas: 16:9 / 9:16
- enabled destination IDs
- current scene
- compositor preference
- isolated music library/settings
- isolated VOD/rerun library
- music visual settings

Switch profiles from the top bar in CastNexus Studio.

---

# CastNexus Studio UI

The web dashboard is a responsive dark/glass broadcast control interface with:

- Overview
- Sources
- Destinations
- Overlay Studio
- Music / 24/7
- **Reruns / VOD**
- Profiles
- Settings
- live/reconnecting status
- program preview
- Twitch account avatar
- profile switcher
- update notifications

Open it at:

```text
Homepage: http://<CASTNEXUS_HOST>:8090/
Login:    http://<CASTNEXUS_HOST>:8090/login
Studio:   http://<CASTNEXUS_HOST>:8090/dashboard
```

---

# Docker install

See [`INSTALL.md`](INSTALL.md) for the full walkthrough. The short version:

```bash
cp .env.example .env
nano .env
```

Configure at minimum:

```dotenv
PI_IP=192.168.1.50
```

Signing in with Twitch (and optionally connecting YouTube) goes through the
official CastNexus oauth-broker service by default - there are no developer
credentials to configure. See [`docs/HOSTED-OAUTH.md`](docs/HOSTED-OAUTH.md).

For console capture also configure:

```dotenv
TARGET_IPS=192.168.1.100
GATEWAY_IP=192.168.1.1
```

Then start CastNexus.

For PC/Music only:

```bash
docker compose up -d
```

For console capture helpers as well:

```bash
docker compose --profile console up -d
```

The dashboard Docker image contains FFmpeg, Chromium, yt-dlp nightly and Deno, so Twitch/YouTube VOD resolving does not need separate helper containers.

---

# Stable and Beta channels

CastNexus deliberately separates test builds from production releases.

## Stable

```dotenv
CASTNEXUS_IMAGE_TAG=latest
CASTNEXUS_CHANNEL=stable
```

Images:

```text
ghcr.io/nekosuneprojects/castnexus-dashboard:latest
ghcr.io/nekosuneprojects/castnexus-dns:latest
ghcr.io/nekosuneprojects/castnexus-intercept:latest
```

Stable releases use normal semantic-version tags such as `v1.2.0` and are marked as the latest GitHub Release.

## Beta

```dotenv
CASTNEXUS_IMAGE_TAG=beta
CASTNEXUS_CHANNEL=beta
```

Images:

```text
ghcr.io/nekosuneprojects/castnexus-dashboard:beta
ghcr.io/nekosuneprojects/castnexus-dns:beta
ghcr.io/nekosuneprojects/castnexus-intercept:beta
```

Beta versions use prerelease tags such as `v1.3.0-beta.1`. GitHub marks them as **Pre-release**, so they can be tested without replacing stable/latest.

---

# Creating a release

Each service lives in its own branch and already publishes its own Docker
image (or, for `desktopapp`/`cli`, build artifacts) automatically on every
push to that branch. This `main` branch's release workflow ties a version
number to all of them at once:

```text
.github/workflows/release.yml
```

Open **GitHub → Actions → CastNexus Release → Run workflow** on `main`, then choose a target.

| Target | Result |
| --- | --- |
| `docker` (default) | Publishes the selected CastNexus Docker image or all six images to GHCR. |
| `cli` | Builds the Windows and Linux CLI binaries and uploads them as workflow artifacts. |
| `desktop` | Builds the Windows and Linux desktop installers and uploads them as workflow artifacts. |
| `all` | Builds every target and publishes a GitHub Release or Pre-release. |

Standalone CLI and Desktop artifacts can be downloaded from the workflow run for 14 days.

For a Docker-only run, choose **auto**, an individual image, or **all**.
**Auto** compares build inputs with the published tags for the selected channel
and architecture. Images without build metadata are rebuilt once. Explicit
image selection rebuilds that image even if its source matches. BuildKit
reuses cached layers across runs. Enable **no_cache** for a clean rebuild.
Then pick **both**, **amd64**, or **arm64**. Each architecture
publishes independently as `:beta-amd64`, `:beta-arm64`, `:latest-amd64`, or
`:latest-arm64`, with matching version-specific tags. For example, set
`CASTNEXUS_IMAGE_TAG=beta-amd64` in your Docker environment to use the AMD64
beta even if the ARM64 build fails. The shared `:beta`, `:latest`, and
unsuffixed version tags are updated after both architecture builds succeed.
Full releases always build every image for both architectures.

## Make a beta

Choose:

```text
Target: all
Channel: beta
Version: 1.3.0
```

If there is no prerelease suffix the workflow creates one similar to:

```text
1.3.0-beta.<workflow run number>
```

The workflow then:

1. checks out the `dashboard`, `dns`, `intercept`, `oauth-broker` and `vrchat-relay` branches and builds/publishes `linux/amd64` + `linux/arm64` Docker images for each, tagged with the version and the channel (`:latest` or `:beta`)
2. checks out the `desktopapp` branch (fetching `dashboard/` from the `dashboard` branch) and builds the Windows and Linux desktop installers
3. checks out the `cli` branch (fetching `dashboard/` the same way) and builds the Windows/Linux CLI binaries
4. creates a GitHub **Pre-release** (or a normal Release for a stable dispatch)
5. attaches the Windows/Linux desktop and CLI downloads
6. generates release notes

## Promote a stable release

Run the same workflow **from `main`** with:

```text
Target: all
Channel: stable
Version: 1.3.0
```

Stable release dispatches are intentionally blocked from non-`main` branches. Stable builds update Docker `:latest`, create a normal GitHub Release and mark it as latest.

---

# Updating Docker

## Stable

```bash
CASTNEXUS_IMAGE_TAG=latest CASTNEXUS_CHANNEL=stable docker compose pull
docker compose up -d
```

## Beta

```bash
CASTNEXUS_IMAGE_TAG=beta CASTNEXUS_CHANNEL=beta docker compose pull
docker compose up -d
```

CastNexus embeds its version/channel into each release build. Studio checks GitHub Releases and displays an update notification when a newer release exists for the installed channel. Stable installations ignore beta/prerelease versions.

---

# Desktop — Windows and Linux

Prebuilt installers are attached to each [GitHub Release](https://github.com/NekoSuneProjects/CastNexus/releases), and beta artifacts are available from every run of the `desktopapp` branch's own CI:

```text
CastNexus Studio-<version>.exe / portable (Windows)
CastNexus Studio-<version>.AppImage / .deb (Linux)
```

The desktop app lives entirely in the [`desktopapp` branch](https://github.com/NekoSuneProjects/CastNexus/tree/desktopapp) - see that branch's README for building it from source.

Desktop application data is stored in:

```text
~/.castnexus
```

For upgrade compatibility, CastNexus continues using the older `.nekosune-ps5-streamer` directory when it already exists and the new directory has not yet been created.

> Desktop does not bundle the privileged console DNS/ARP interception containers. Use Docker/Linux for full console interception and the guaranteed Docker Music 24/7 worker.

---

# PC / OBS setup

1. Sign in to CastNexus with Twitch.
2. Create or choose a **PC Streaming** profile.
3. Open **Sources**.
4. Copy the CastNexus RTMP server and generated PC key.
5. In OBS choose a Custom streaming service.
6. Paste the server + CastNexus key.
7. Configure Destinations.
8. Start OBS.

The generated PC ingest key is separate from the real Twitch stream key and can be rotated from CastNexus.

## PC Twitch relay / VOD rerun

Instead of OBS, a PC profile can open **Reruns / VOD** and start:

- an authorized Twitch live HLS relay
- a Twitch VOD
- a YouTube VOD/past livestream
- an uploaded video

The internal source appears as **Rerun** and uses the same destination fan-out as a normal PC source.

If OBS is already active, the rerun/relay remains standby rather than stealing the currently active program source.

---

# Console setup

Console Twitch capture requires the Docker/Linux network helpers.

1. Configure `TARGET_IPS` and `GATEWAY_IP`.
2. Start Compose using the `console` profile.
3. Point the console DNS at the CastNexus host.
4. Sign in to CastNexus.
5. Create or choose a **Console Streaming** profile.
6. Paste the Twitch stream key when requested.
7. Start the console Twitch broadcast.
8. CastNexus captures the stream and fans it out to enabled destinations.

The Twitch stream key is masked after it is saved.

---

# Music 24/7 setup

1. Start the normal Docker stack.
2. Sign in to CastNexus.
3. Create a **24/7 Music** profile.
4. Open **Music / 24/7**.
5. Upload tracks.
6. Configure shuffle / loop / volume.
7. Configure music scene appearance.
8. Enable the destinations you want.

The `music24` service watches the active profile. When a Music profile is active and has tracks it renders and publishes that profile's isolated station.

---

# Browser overlay examples

## StreamElements / Streamlabs

Open **Overlay Studio → New overlay → Browser / iframe** and paste the widget/browser-source URL.

Choose full-screen or fixed width/height/X/Y positioning, then either activate it through the master scene switcher or copy its individual Browser Source URL into OBS.

## Custom HTML

Use **HTML / CSS** for trusted code you own. For unknown third-party scripts use the sandboxed Browser / iframe option instead.

---

# Playback

While an account is live CastNexus provides:

- WebRTC / WHEP
- HLS
- RTSP
- SRT

The public playback path uses the Twitch login instead of exposing the raw stream-key path.

---

# CI vs Release builds

Each branch's own `.github/workflows/test.yml` is **CI only** - it validates that branch's code/tests and does a non-publishing Docker/build smoke test on every push and pull request.

Each branch's own `.github/workflows/publish.yml` publishes a `:latest` Docker image (or build artifact) automatically on every push to that branch - this is continuous, not versioned.

Only this `main` branch's `.github/workflows/release.yml` ties a version number to all of them at once and creates a GitHub Release - see "Creating a release" above.

---

## Project layout

Each service lives in its own branch of this repository - `main` only holds
orchestration, docs and the versioned release workflow:

| Branch | What it holds |
|---|---|
| [`dashboard`](https://github.com/NekoSuneProjects/CastNexus/tree/dashboard) | The Studio/API app - profiles, music, VOD, overlays, destinations, oauth-broker client |
| [`oauth-broker`](https://github.com/NekoSuneProjects/CastNexus/tree/oauth-broker) | The standalone Twitch/YouTube OAuth2 broker service |
| [`dns`](https://github.com/NekoSuneProjects/CastNexus/tree/dns) | Console DNS-capture helper |
| [`intercept`](https://github.com/NekoSuneProjects/CastNexus/tree/intercept) | Console LAN/VPS ARP+DNAT capture helper |
| [`vrchat-relay`](https://github.com/NekoSuneProjects/CastNexus/tree/vrchat-relay) | Optional VRChat/AVPro HLS-compatibility relay |
| [`desktopapp`](https://github.com/NekoSuneProjects/CastNexus/tree/desktopapp) | The Electron desktop wrapper (Windows/Linux) |
| [`cli`](https://github.com/NekoSuneProjects/CastNexus/tree/cli) | The headless install/launch CLI |

This branch (`main`) holds:

```text
CastNexus/
├── assets/brand/              # logo
├── Screenshots/                # product screenshots (this README)
├── config/                    # MediaMTX configuration for the base + optional add-ons
├── docs/                      # full documentation set
├── docker-compose.yml          # required: dashboard, dns, intercept, mediamtx
├── docker-compose.vrchat-relay.yml   # optional add-on
├── docker-compose.oauth-broker.yml   # optional: self-hosting your own broker
├── docker-compose.gpu-nvidia.yml    # optional GPU overlay
├── docker-compose.gpu-vaapi.yml     # optional GPU overlay
├── docker-compose.vps.yml          # optional VPS console-gateway overlay
├── fetch-sources.sh            # pulls service source from their branches, for local builds
├── install.sh                  # Docker install helper
├── INSTALL.md
├── TODO.md
└── .github/workflows/
    └── release.yml            # versioned, cross-branch release builds
```

---

## Credits

CastNexus includes scene/compositor ideas adapted from the `docker` branch of the NekoStreamAPP/CacheStream work while keeping CastNexus on its own lightweight Express + MediaMTX architecture.
