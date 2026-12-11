# Tickrate Enabler

A server plugin that lets you set the tickrate of a Counter-Strike: Source dedicated server.

This fork finds the `ServerGameDLL` interface version in the server binary when the plugin loads. A hardcoded version is no longer necessary.

## Install

1. Download the archive for your OS from the [latest release](https://github.com/Ballganda/css-tickrate_enabler/releases/latest).
2. Extract it into the `cstrike` folder of your server. This adds the plugin and its `.vdf` file to `cstrike/addons`.
3. Add `-tickrate <number>` to the server launch parameters, for example `-tickrate 100`.
4. Start the server. The console shows `SV_ActivateServer: setting tickrate to 100.0`.

The releases are 32-bit only. The Linux build needs glibc 2.29 or later.

## Build

Clone the `css` branch of the HL2SDK into the repository folder:

```
git clone -b css https://github.com/alliedmodders/hl2sdk hl2sdk-css
```

To use an SDK in a different location, set `HL2SDKCSS` to its path.

### Linux

You need `g++` with 32-bit support (`g++-multilib` on Debian and Ubuntu).

```
./build-linux.sh
```

The output is in `build-linux/`.

### Windows

You need the Visual Studio C++ build tools. Set `VCVARS` to the full path of `vcvarsall.bat`, then run:

```
build-win32.bat
```

The output is in `build/`.

## License

The license for `serverplugin_empty.cpp` is in [LICENSE.txt](LICENSE.txt). The license for SourceHook is in [SOURCEHOOK_LICENSE.txt](SOURCEHOOK_LICENSE.txt).

Forked from [hitchcock9307/tickrate_enabler](https://github.com/hitchcock9307/tickrate_enabler), which is a fork of [daemon32/tickrate_enabler](https://github.com/daemon32/tickrate_enabler).
