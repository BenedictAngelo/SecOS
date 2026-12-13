# Bootloader, kernel selection, and boot-time settings.
#
# The kernel is chosen by `kernelType` in hosts/<host>/variables.nix:
#
#   "normal"   stable default kernel from nixpkgs (also the fallback)
#   "hardened" stable kernel + hardening parameters/sysctls (see note below)
#   "fast"     Zen kernel, tuned for desktop responsiveness and gaming
#
# Any other value prints a warning and falls back to "normal".
{
  pkgs,
  lib,
  config,
  host,
  ...
}:
let
  vars = import ../../hosts/${host}/variables.nix;

  validTypes = [
    "normal"
    "hardened"
    "fast"
  ];
  requested = lib.toLower (vars.kernelType or "normal");

  kernelType =
    if builtins.elem requested validTypes then
      requested
    else
      lib.warn ''kernelType "${requested}" is not one of: ${lib.concatStringsSep ", " validTypes}. Falling back to "normal".'' "normal";

  # Attributes are lazy, so only the selected kernel is ever evaluated.
  kernels = {
    normal = pkgs.linuxPackages;

    # nixpkgs no longer ships linux_hardened, so "hardened" runs the stable
    # kernel and gets its hardening from the settings further down.
    hardened = pkgs.linuxPackages;

    fast = pkgs.linuxPackages_zen;
  };
in
{
  config = lib.mkMerge [
    # -----------------------------------------------------------------------
    # Always applied
    # -----------------------------------------------------------------------
    {
      boot = {
        kernelPackages = kernels.${kernelType};
        kernelModules = [ "v4l2loopback" ];
        extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
        kernel.sysctl = {
          "vm.max_map_count" = 2147483642;
        };
        loader = {
          systemd-boot = {
            enable = true;
            configurationLimit = 10;
            graceful = true;
          };
          efi.canTouchEfiVariables = true;
        };

        # Appimage Support
        binfmt.registrations.appimage = {
          wrapInterpreterInShell = false;
          interpreter = "${pkgs.appimage-run}/bin/appimage-run";
          recognitionType = "magic";
          offset = 0;
          mask = ''\xff\xff\xff\xff\x00\x00\x00\x00\xff\xff\xff'';
          magicOrExtension = ''\x7fELF....AI\x02'';
        };
        plymouth.enable = false;
      };
    }

    # -----------------------------------------------------------------------
    # Only applied when kernelType = "hardened"
    #
    # Deliberately NOT enabled, because they break NVIDIA, Steam, Flatpak,
    # Docker or debugging tools: kernel lockdown, forced module signing,
    # locked kernel modules, disabling user namespaces, ptrace_scope >= 2.
    # -----------------------------------------------------------------------
    (lib.mkIf (kernelType == "hardened") {
      boot.kernelParams = [
        "slab_nomerge" # keep slab caches separate (harder heap exploitation)
        "init_on_alloc=1" # zero memory on allocation
        "page_alloc.shuffle=1" # randomise the page allocator freelists
        "randomize_kstack_offset=on" # randomise kernel stack offset per syscall
        "vsyscall=none" # remove the legacy fixed-address vsyscall page
      ];

      boot.kernel.sysctl = {
        "kernel.kptr_restrict" = 2; # hide kernel pointers
        "kernel.dmesg_restrict" = 1; # dmesg needs root
        "kernel.unprivileged_bpf_disabled" = 1;
        "net.core.bpf_jit_harden" = 2;
        "kernel.kexec_load_disabled" = 1;

        "fs.protected_fifos" = 2;
        "fs.protected_regular" = 2;

        # Don't accept or send ICMP redirects
        "net.ipv4.conf.all.accept_redirects" = 0;
        "net.ipv4.conf.default.accept_redirects" = 0;
        "net.ipv4.conf.all.send_redirects" = 0;
        "net.ipv6.conf.all.accept_redirects" = 0;
        "net.ipv6.conf.default.accept_redirects" = 0;
      };

      # Rarely needed network protocols with a history of kernel bugs
      boot.blacklistedKernelModules = [
        "dccp"
        "sctp"
        "rds"
        "tipc"
      ];
    })
  ];
}
