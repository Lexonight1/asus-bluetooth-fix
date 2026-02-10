# asus-bluetooth-fix

Fix common Bluetooth issues on ASUS motherboards running Fedora Linux (43+).

## Install from RPM

```bash
sudo dnf install asus-bluetooth-fix
```

Then run:

```bash
sudo asus-bluetooth-fix
```

## What It Does

1. Installs `bluez`, `bluez-tools`, `pipewire-codec-aptx`
2. Unblocks Bluetooth if soft-blocked by rfkill
3. Loads the `btusb` kernel module
4. Enables and restarts the Bluetooth service
5. Powers on the Bluetooth adapter
6. Restarts PipeWire (for Bluetooth audio)

## Scanning for Devices

```bash
asus-bluetooth-scan        # scan for 10 seconds (default)
asus-bluetooth-scan 20     # scan for 20 seconds
```

## Building the RPM

```bash
make rpm
```

The RPM will be at `~/rpmbuild/RPMS/noarch/asus-bluetooth-fix-1.0.0-1.fc43.noarch.rpm`.

## Troubleshooting

If Bluetooth still doesn't work after running the fix:

- Check your hardware: `rfkill list`
- Check kernel modules: `lsmod | grep bt`
- Check service logs: `journalctl -u bluetooth -b --no-pager`
- Reboot — some adapter firmware only loads at boot

---

If this helped you get your Bluetooth working, consider [\![Buy Me A Coffee](https://img.shields.io/badge/buying%20me%20a%20coffee-support-yellow?style=flat&logo=buy-me-a-coffee)](https://buymeacoffee.com/Lexonight1)

## License

MIT