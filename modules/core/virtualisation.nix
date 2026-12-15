{ pkgs, ... }:

{
  virtualisation = {
    # Enable only one container engine
    docker.enable = true;
    podman.enable = false;

    libvirtd = {
      enable = true;
      # onBoot = "start";
      # onShutdown = "shutdown";

      qemu = {
        package = pkgs.qemu_kvm;
        runAsRoot = false;
        swtpm.enable = true;
      };
    };

    virtualbox.host = {
      enable = false;
      enableExtensionPack = true;
    };

    spiceUSBRedirection.enable = true;
  };

  programs.virt-manager.enable = true;

  # VM-specific firewall access
  networking.firewall = {
    # Allow SSH only through the libvirt bridge
    interfaces.virbr0.allowedTCPPorts = [ 22 ];
  };

  # SSH listens only on the libvirt bridge address
  services.openssh.listenAddresses = [
    {
      addr = "192.168.122.1";
      port = 22;
    }
  ];

  environment.systemPackages = with pkgs; [
    virt-viewer
    virtiofsd
    spice
    spice-gtk
    swtpm
    lazydocker
    docker-compose

    # Network emulation
    ubridge
    dynamips
    vpcs

    gns3-gui
    gns3-server

    # Useful utilities
    inetutils
  ];
}
