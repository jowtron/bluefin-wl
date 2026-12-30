# bluefin-wl

[Bluefin](https://projectbluefin.io) `stable` plus the Broadcom `wl` Wi-Fi driver, for a
MacBookPro11,1 (BCM4360). Also adds gparted, gsmartcontrol and ibus-speech-to-text.

The driver is Universal Blue's prebuilt `kmod-wl` for the exact kernel in the image, so
nothing is compiled here or on the laptop. The workflow checks daily and builds only when
`bluefin:stable` has changed. If there is no driver for a new kernel yet, the build fails
and the previous image stays published.

Image: `ghcr.io/jowtron/bluefin-wl:latest`

The base image and driver signatures are verified during the build. The published image
itself is not signed.
