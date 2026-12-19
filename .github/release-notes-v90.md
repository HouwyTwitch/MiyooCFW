## 👉 PowKiddy V90 owners: download `MiyooCFW-PowKiddy-V90-2.0.0-eba612c.zip`

This image is **already set up for the PowKiddy V90**. The bootloader loads the V90 button driver (L2/R2 work) and screen driver from the very first power-on. You don't have to find your console in the device list.

### What you need
- A microSD card of **4 GB or more**. **Everything on it will be erased.**
- A computer with an SD card reader.
- **balenaEtcher** (free): https://etcher.balena.io

### Put it on the SD card
1. Download **`MiyooCFW-PowKiddy-V90-2.0.0-eba612c.zip`** from the *Assets* list below. You don't need to unzip it.
2. Open balenaEtcher → **Flash from file** → choose the zip you downloaded.
3. **Select target** → choose your SD card. Double-check that it really is the SD card!
4. Click **Flash!** and wait until it says *Flash Complete*.

### First start on the V90
Charge the console first. Put the SD card in and turn it on. The screens below appear only once. Use the **D-pad** to move and **START** to confirm.

| Screen | What to do |
|---|---|
| *Your device: Powkiddy V90*, then *Does this device match yours?* | **YES** is already highlighted → press **START** (you have 15 s) |
| *License agreement* | press **RIGHT** to highlight **YES** → press **START** (you have 30 s) |
| *Change FileSystem* (can show up twice) | just press **START** (keeps the default) |
| *AUTO-RESIZE: Expand partition?* | **YES** is highlighted → press **START** |

Then wait. When you see the main menu, you're done.

**Adding games:** with the V90 turned on, connect it to your computer with a USB cable. It shows up like a phone or media device, and you can copy your ROMs to it. The [wiki](https://github.com/TriForceX/MiyooCFW/wiki) has more guides.

**If you were too slow** on a screen: the console restarts or turns off. Turn it back on. It then shows the normal setup with a device list. When it asks *Can you see this message?*, choose **YES**. In *Select your device*, choose **3 – Powkiddy V90**.

---

### Files
| File | For |
|---|---|
| `MiyooCFW-PowKiddy-V90-2.0.0-eba612c.zip` | **PowKiddy V90 (recommended)** |
| `MiyooCFW-AllConsoles-2.0.0-eba612c.zip` | Unchanged image for every supported console (BittBoy, PocketGo, Q90, Q20, V90, …). Use it if the V90 image gives you trouble: it shows the normal device menu on first boot. |
| `SHA256SUMS.txt` | Checksums |

### What's inside
- **MiyooCFW 2.0.0 (Beta, development build)**, uClibc variant (the standard one), from commit `eba612c` (*CI build n178, 21 Nov 2026*). The images come from the official MiyooCFW CI build of that commit.
  The only later change in this fork (`c4b94ec`) is a new download address for the *boost* library, which doesn't change the firmware.
- The V90 image differs from the all-consoles image only on the small boot partition (45 bytes). These are the same two changes the first-boot menu makes when you choose *Powkiddy V90*:
  - `console.cfg` → `CONSOLE_VARIANT=v90`
  - `suniv-f1c100s-miyoo.dtb` ← `suniv-f1c100s-miyoo-4bit.dtb` (4-bit SD card bus)

  The script that does this is [`tools/make-v90-image.sh`](https://github.com/HouwyTwitch/MiyooCFW/blob/claude/busy-tesla-7v83gc/tools/make-v90-image.sh).

Firmware source code: commit `eba612c` of this repository, with its submodules. Licensed as described in [LICENSE.txt](https://github.com/HouwyTwitch/MiyooCFW/blob/master/LICENSE.txt). More help: the [MiyooCFW wiki](https://github.com/TriForceX/MiyooCFW/wiki).
