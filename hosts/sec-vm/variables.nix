{
  # Set Kernel Type
  # Hardened kernel is more secure but may have compatibility issues with some software.
  # Normal kernel is more compatible but less secure.
  # Fast kernel is optimized for performance but may have stability issues.
  kernelType = "hardened"; # "normal" | "hardened" | "fast"

  # Git Configuration ( For Pulling Software Repos )
  gitUsername = "";
  gitEmail = "";

  # Time zone
  timeZone = "Asia/Dubai";

  # Greeter tuigreet, ly. Default is ly
  greeterChoice = "ly";

  # Enable security tools
  securityToolsEnable = true;

  # Enable gaming tools
  gamingToolsEnable = false;

  #fish, zsh
  shellChoice = "zsh";

  # Choose between noctalia-niri, noctalia-hyprland, or hyprland default noctalia-niri
  desktopChoice = "noctalia-hyprland";

  # Emable/disable bundled applications
  vscodeEnable = true;

  # kitty, ghostty, wezterm, alacritty, foot
  terminalChoice = "kitty";

  # AI
  aiEnable = false;

  # Note: This is evil-helix with VIM keybindings by default
  helixEnable = false;

  # SOPS and secret
  secretsEnable = false;

  # Virtual hosting setup
  # NOT RECOMMENDED IF PROFILE IS 'vm'
  virtualEnable = true;

  # Ports allowed
  networkingAllowedTCPPorts = [
    # To receive SSH connections, from Host machine
    22
    80
    443
    # For SPICE protocol, from Host machine
    5900

    59010
    59011
    8080
  ];
  networkingAllowedUDPPorts = [
    59010
    59011
  ];

  # Hyprland Settings
  hyprlandMonitorSettings = [
    {
      output = "";
      mode = "preferred";
      position = "auto";
      scale = 1;
    }
  ];

  # Niri Settings
  niriMonitorSettings = [];

  clock24h = false;

  # Program Options
  # Set Default Browser (google-chrome-stable for google-chrome)
  # This does NOT install your browser
  # You need to install it by adding it to the `packages.nix`
  # or as a flatpak
  browser = "zen-beta";

  # flatpak true or false
  flatpakEnable = false;

  # Host-level default applications (picked up by Home Manager xdg.mimeApps)
  # Uncomment and adjust the .desktop IDs to set per-host defaults.
  mimeDefaultApps = {
    #   # PDFs
    #   "application/pdf" = ["okular.desktop"];
    #   "application/x-pdf" = ["okular.desktop"];
    #   # Web browser
    #   "x-scheme-handler/http"  = ["google-chrome.desktop"];  # or brave-browser.desktop, firefox.desktop
    #   "x-scheme-handler/https" = ["google-chrome.desktop"];
    #   "text/html"              = ["google-chrome.desktop"];
    #   # Files
    #   "inode/directory" = ["thunar.desktop"];      # file manager
    #   "text/plain"      = ["nvim.desktop"];        # or code.desktop
    "image/*" = ["gimp.desktop"];
    "image/png" = ["gimp.desktop"];
    "image/jpeg" = ["gimp.desktop"];
    "image/jpg" = ["gimp.desktop"];
    "image/webp" = ["gimp.desktop"];
    "image/gif" = ["gimp.desktop"];
    "image/bmp" = ["gimp.desktop"];
    "image/tiff" = ["gimp.desktop"];

    "video/*" = ["mpv.desktop"];
    "text/plain" = ["nvim.desktop"]; # or code.desktop, org.gnome.TextEditor.desktop
    "application/zip" = ["org.gnome.FileRoller.desktop"]; # or xarchiver.desktop, peazip.desktop
  };

  keyboardLayout = "us";
  keyboardVariant = "";
  consoleKeyMap = "us";

  # For hybrid support (Intel/NVIDIA Prime or AMD/NVIDIA)
  amdgpuID = "PCI:5:0:0";
  intelID = "PCI:0:2:0";
  nvidiaID = "PCI:1:0:0";

  # Enable NFS
  enableNFS = true;

  # Enable Printing Support
  printEnable = false;

  # Enable Thunar GUI File Manager
  # Yazi is alternate File Manager
  thunarEnable = true;

  # Set network hostId if required (needed for zfs)
  # Otherwise leave as-is
  hostId = "8a09e50c";
}
