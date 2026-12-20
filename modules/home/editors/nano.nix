{ pkgs, ... }: {
  programs.nano = {
    enable = true;
    package = pkgs.nano;

    settings = {
      linenumbers = true;
      jumpyscrolling = false;
      mouse = true;
      constantshow = true;

      softwrap = true;
      tabsize = 4;
      tabstospaces = true;
      autoindent = true;
      backup = true;
      locking = true;
      multibuffer = true;

      casesensitive = false;

      whitespace = "\"»·\"";
      matchbrackets = "\"(<[{)>]}\"";

      titlecolor = "white,brightblack";
      statuscolor = "white,brightblack";
      errorcolor = "white,brightblack";
      selectedcolor = "white,brightblack";
      numbercolor = "brightblack";
      keycolor = "blue";
      functioncolor = "magenta";
      promptcolor = "white,brightblack";
    };

    nanorc = ''
      include /run/current-system/sw/share/nano/*.nanorc
    '';
  };
}
