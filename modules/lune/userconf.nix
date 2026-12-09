{ pkgs, ... }:
{
  users.users."lune" = {
    isNormalUser = true;
    description = "lune";
    extraGroups = [ "networkmanager" "wheel" "input" ];
    shell = pkgs.fish;
  };
  
  users.users.lune.packages = with pkgs; [
    (pkgs.discord.override {
      unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.jq ];
        postInstall = (old.postInstall or "") + ''
          for dir in $out/opt/*; do
            if [ -f "$dir/resources/build_info.json" ]; then
              jq '. + {
                "disableUpdater": true,
                "localModulesRoot": "${placeholder "out"}/opt/Discord/modules"
              }' "$dir/resources/build_info.json" > "$dir/resources/build_info.json.tmp"
              mv "$dir/resources/build_info.json.tmp" "$dir/resources/build_info.json"
            fi
          done
        '';
      });
    })
    firefox
    protonmail-desktop
    gimp
    adw-gtk3
    gruvbox-gtk-theme
    adwaita-icon-theme
    morewaita-icon-theme
    bitwarden-cli
    bitwarden-desktop
    bat
    qimgv
    mako
    waybar
    swaybg
    nsxiv
    foot
    fuzzel
    wl-clipboard
    grim
    slurp
    libnotify
    nwg-look
    swaylock
    microfetch
    fastfetch
    lavat
    cowsay
    cbonsai
    astroterm
    pipes
    asciiquarium
    peaclock
    cmatrix
    terminal-rain-lightning
    cava
    btop
    ghc
    cabal-install
    khal
    rmpc
    mpd-mpris
    yt-dlp
    nicotine-plus
    audacity
    yazi
    dwt1-shell-color-scripts
    pastel
    eza
  ];
}
