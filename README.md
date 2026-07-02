# Adobe Illustrator on Docker (via Wine)

Docker container to run Adobe Illustrator CC (2017, 64-bit) on Linux
using Wine, forwarding graphical output to the host's X server.

> ⚠️ This repo **does not include** the Illustrator installation files.
> You need to have your own copy with a valid license.

## Structure

```
adobe/
├── adobeIcon.png
├── adobe.desktop.template # desktop shortcut template
├── install-launcher.sh   # installs the desktop shortcut
├── build.sh              # builds the Docker image
├── run.sh                # starts the container
├── IllustratorCC17/      # (empty in the repo) put your installation here
│   ├── App/
│   ├── Data/
│   ├── IllustratorCC64.exe
│   └── IllustratorPortable.ini
├── Projects/             # mounted as a volume inside the container
└── src/
    ├── Dockerfile
    └── start.sh
```

## Requirements

- Docker
- An X11 server running on the host (standard Linux desktop)
- Your own portable/unpacked installation of Illustrator CC17 (64-bit)

## Usage

1. Clone the repo.
2. Copy your Illustrator installation into `IllustratorCC17/`
   (it should end up as `IllustratorCC17/IllustratorCC64.exe` at the root of that folder).
3. Build the image:
   ```bash
   ./build.sh
   ```
4. Run the container:
   ```bash
   ./run.sh
   ```

Your work files persist in `./Projects`, which is mounted inside the
container at `/home/user/Proyectos`.

## Desktop shortcut

To get a desktop icon that launches Illustrator with a double-click:

```bash
./install-launcher.sh
```

This generates a `.desktop` file with the correct absolute path (based on
wherever you cloned the repo) and copies it to your Desktop folder and to
the applications menu. No need to edit any paths by hand.

If the icon shows as "untrusted" or doesn't open on double-click (common
on GNOME/Nautilus), right-click it and choose *Allow Launching*.

## Technical notes

- `--ipc=host` in `run.sh` is required to avoid `BadValue` errors from
  MIT-SHM (`X_ShmPutImage`) when forwarding X11 graphics from the container.
- `LIBGL_ALWAYS_SOFTWARE=1` forces software rendering, useful if you
  don't have GPU pass-through configured.

Security Note: Running X11 applications via Docker requires allowing local
connections to the X server (e.g., xhost +local:docker). Ensure your system
firewall or security policies allow this, and be aware that granting this
access allows the container to potentially intercept or inject events
into your host's X server.

## License

The scripts in this repo are free to use. The Adobe Illustrator software
is **not** covered by this license; its use is subject to Adobe's own
license terms.
