`bash build.sh /absolute/path/libsurface_plugin_network.dylib` builds the v1
ABI on macOS 11+; optionally set `SURFACE_MACOS_ARCH`.

`status` uses SystemConfiguration zero-address IPv4 reachability as a route
availability snapshot for `connected` and `internet`. macOS does not provide
Android-equivalent Internet validation in this synchronous query; `validated`
is false, `metered` is null and `transports` is empty. No endpoint is contacted.
