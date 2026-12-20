{variablePath, ...}: let
  var = import variablePath;
  inherit
    (var)
    keyboardLayout
    keyboardVariant
    ;

  selectedKeyboardLayout = var.keyboardLayout or "us";
  selectedKeyboardVariant = var.keyboardVariant or "";

  # Treat only known US-based variants as implying layout = "us".
  usVariants = [
    "dvorak"
    "colemak"
    "workman"
    "intl"
    "us-intl"
    "altgr-intl"
  ];

  normalizeUSVariant = v:
    if v == "us-intl"
    then "intl"
    else v;

  # If layout itself is a US variant (e.g., "dvorak", "us-intl"),
  # normalize layout to "us".
  layoutFromLayout =
    if builtins.elem selectedKeyboardLayout usVariants
    then "us"
    else selectedKeyboardLayout;

  variantFromLayout =
    if builtins.elem selectedKeyboardLayout usVariants
    then normalizeUSVariant selectedKeyboardLayout
    else "";

  # If the provided variant is a US variant, force layout to "us".
  layoutFromVariant =
    if builtins.elem selectedKeyboardVariant usVariants
    then "us"
    else layoutFromLayout;

  variantFinal =
    if builtins.elem selectedKeyboardVariant usVariants
    then normalizeUSVariant selectedKeyboardVariant
    else if variantFromLayout != ""
    then variantFromLayout
    else selectedKeyboardVariant;

  xkbLayout = layoutFromVariant;
  xkbVariant = variantFinal;
in {
  services.xserver = {
    enable = false;

    xkb = {
      layout = xkbLayout;
      variant = xkbVariant;
    };
  };
}
