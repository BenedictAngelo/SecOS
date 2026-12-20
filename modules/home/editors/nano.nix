{pkgs, ...}: {
  home.packages = [pkgs.nano];

  home.file.".nanorc".text = ''
    include ${pkgs.nano}/share/nano/*.nanorc

    # Navigation
    set linenumbers
    unset jumpyscrolling
    set mouse
    set constantshow

    # Editing
    set softwrap
    set tabsize 4
    set tabstospaces
    set autoindent
    set backup
    set whitespace "»·"
    set matchbrackets "(<[{)>]}"

    # Search
    unset casesensitive

    # File management
    set locking
    set multibuffer

    # Colors
    set titlecolor white,brightblack
    set statuscolor white,brightblack
    set errorcolor white,brightblack
    set selectedcolor white,brightblack
    set numbercolor brightblack
    set keycolor blue
    set functioncolor magenta
    set promptcolor white,brightblack

    # Keybindings
    bind ^S savefile main
  '';
}
