{
  config,
  lib,
  pkgs,
  ...
}:

let
  # App-owned notification sounds that should be muted while DND is on. Match
  # against application.name / process binary / media.name, case-insensitively.
  dndMuteApps = [
    "thunderbird"
    "signal"
    "whatsapp"
    "discord"
    "vesktop"
    "telegram"
    "slack"
    "element"
    "libcanberra"
  ];

  dndAudioMute = pkgs.writeShellApplication {
    name = "dms-dnd-audio-mute";
    runtimeInputs = with pkgs; [
      coreutils
      dbus
      jq
      pulseaudio
    ];
    text = builtins.readFile ./dms-dnd-audio-mute.sh;
  };
in
{
  programs.dank-material-shell = {
    enable = true;
    systemd.enable = true;

    # Dynamic theming (wallpaper/matugen) is left at its default (enabled),
    # so DMS owns the theme for the shell and the apps it knows how to style.
    # Anything it does not cover can be re-styled later by re-adding Stylix.

    # settings.json is owned by DMS itself at runtime (dynamic theming).
    # Setting `settings = { ... }` here makes home-manager clobber that live
    # file on every activation, so leave it empty.
  };

  # DND blocks DMS popups and DMS's own sound; strict mode also blocks
  # notifications marked critical. DMS does not play a notification sound so
  # apps can keep using their own sound when DND is off.
  #
  # DMS watches settings.json, so this applies without restarting the shell.
  home.activation.dmsNotificationSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    settingsFile="$HOME/.config/DankMaterialShell/settings.json"
    if [ -f "$settingsFile" ]; then
      tmp="$(mktemp "$settingsFile.XXXXXX")"
      ${pkgs.jq}/bin/jq --indent 2 '
        .notificationDndAllowCritical = false |
        .soundNewNotification = false
      ' "$settingsFile" > "$tmp"
      mv "$tmp" "$settingsFile"
    fi
  '';

  # Apps play their own notification sounds directly through PipeWire, so the
  # notification daemon cannot mute them. While DND is on, watch incoming
  # notifications and mute matching app streams for a short window. They are
  # unmuted afterwards, so calls/voice messages are only briefly affected.
  systemd.user.services.dms-dnd-audio-mute = {
    Unit = {
      Description = "Mute app notification sounds while DMS Do Not Disturb is enabled";
      After = [ "dms.service" ];
    };

    Service = {
      Type = "simple";
      ExecStart = lib.getExe dndAudioMute;
      Environment = [
        "DMS_BIN=${lib.getExe config.programs.dank-material-shell.package}"
        "DND_MUTE_APPS=${lib.concatStringsSep " " dndMuteApps}"
        "DND_MUTE_WINDOW_MS=2500"
      ];
      Restart = "always";
      RestartSec = 2;
    };

    Install.WantedBy = [ config.wayland.systemd.target ];
  };
}
