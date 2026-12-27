{
  lib,
  pkgs,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage rec {
  pname = "hangar";
  version = "0.8.2";

  src = fetchFromGitHub {
    owner = "sethcottle";
    repo = "hangar";
    rev = "v${version}";
    hash = "sha256-Ce/YOPabzerLI1LqGQfoDsRy7ZZKc5kPlj/QIGo16z4=";
  };

  cargoHash = "sha256-rX374YFUEn/EsIcg+30Idyxy8Og5QxfO5KiT6vmNwAg=";

  # Mirrors upstream flake.nix: native deps, desktop/schema install, GStreamer
  # plugin path. See https://github.com/sethcottle/hangar/blob/v0.8.2/flake.nix
  buildInputs = with pkgs; [
    gtk4
    libadwaita
    libsoup_3
    libsecret
    openssl
    sqlite
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    libGL
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-libav
    glib-networking
  ];

  nativeBuildInputs = with pkgs; [
    glib
    pkg-config
    wrapGAppsHook4
  ];

  strictDeps = true;
  buildType = "release";

  HANGAR_VERSION = version;
  HANGAR_DISTRIBUTION = "nix";

  postInstall = ''
    install -Dm644 data/io.github.sethcottle.Hangar.desktop \
      -t $out/share/applications
    install -Dm644 data/io.github.sethcottle.Hangar.metainfo.xml \
      -t $out/share/metainfo
    install -Dm644 assets/icons/io.github.sethcottle.Hangar.svg \
      -t $out/share/icons/hicolor/scalable/apps

    for size in 16 32 48 64 128 256; do
      install -Dm644 "assets/icons/png/$size/io.github.sethcottle.Hangar.png" \
        -t "$out/share/icons/hicolor/''${size}x''${size}/apps"
    done

    install -Dm644 data/io.github.sethcottle.Hangar.gschema.xml \
      -t $out/share/glib-2.0/schemas
    glib-compile-schemas $out/share/glib-2.0/schemas
  '';

  preFixup = ''
    gappsWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
    gappsWrapperArgs+=(--prefix GIO_EXTRA_MODULES : "${pkgs.glib-networking}/lib/gio/modules")
  '';

  meta = {
    description = "A native Bluesky client for Linux";
    mainProgram = "hangar";
    platforms = lib.platforms.linux;
    license = lib.licenses.mpl20;
  };
}
