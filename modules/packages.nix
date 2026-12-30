{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    libva-utils
    vim
    wget
    git
    stow
    fish
    zip
    unzip
    nix-search-cli
    pavucontrol
    playerctl
  	ffmpeg
  	imagemagick
  	nh
  	tree-sitter
    fzf
    (pkgs.python3.withPackages (python-pkgs: with python-pkgs; [
      requests
      ephem
    ]))
    gpu-screen-recorder
    killall
    gnome-keyring
    jq
    vlc
    foot
    tree
    ripgrep
    wob
    glib
    gsettings-desktop-schemas
    pulseaudio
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
    cabal-install
    tidal-cycles-full
    (ghc.withPackages (hs: with hs; [
      network
      HTTP
      http-client
      http-client-tls
    ]))
    pipewire.jack
    khal
    rmpc
    mpd-mpris
    yt-dlp
    nicotine-plus
    audacity
    yazi
    dwt1-shell-color-scripts
    pastel
    factor-lang
    libsecret
    azahar
    gopher64
    rmg-wayland
    snes9x-gtk
    hyfetch
    racket
    flatpak
    babashka
    melonds
  ];

  programs.tack.enable = true;
  programs.steam.enable = true;
  programs.steam.extraPackages = [ pkgs.adwaita-icon-theme ];

  programs.fish.enable = true;

  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
  };

  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        settings."org/gnome/desktop/interface" = {
          font-name = "Cantarell 12";
        };
      }
    ];
  };
}
