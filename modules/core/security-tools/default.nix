{
  pkgs,
  lib,
  host,
  username,
  variablePath,
  ...
}: let
  inherit (import variablePath) securityToolsEnable;
  securityEnable = securityToolsEnable or false;

  # Remove or comment out whole lists you don't want.
  recon = with pkgs; [
    nmap
    masscan
    rustscan
    whois
    dnsutils
    amass
    subfinder
    theharvester
    arp-scan
    nbtscan
    whatweb
    enum4linux-ng
    smbmap
    netexec
  ];

  web = with pkgs; [
    burpsuite # unfree (you already allow unfree)
    zaproxy
    sqlmap
    nikto
    gobuster
    ffuf
    feroxbuster
    wfuzz
    dirb
    mitmproxy
    nuclei
  ];

  passwords = with pkgs; [
    john
    hashcat
    thc-hydra
    name-that-hash
    crunch
    cewl
    seclists
    rockyou
  ];

  network = with pkgs; [
    tcpdump
    termshark
    bettercap
    ettercap
    netcat-gnu
    iperf3
    traceroute
    chisel
    sshuttle
  ];

  wireless = with pkgs; [
    aircrack-ng
    hcxtools
    hcxdumptool
    macchanger
    iw
  ];

  reversing = with pkgs; [
    ghidra-bin
    radare2
    rizin
    cutter
    imhex
    gdb
    pwndbg
    ltrace
    strace
    binwalk
    checksec
    patchelf
    nasm
    upx
    metasploit
    exploitdb
  ];

  forensics = with pkgs; [
    sleuthkit
    foremost
    testdisk
    volatility3
    yara
    exiftool
    steghide
  ];

  defense = with pkgs; [
    lynis
    clamav
    chkrootkit
    trivy
  ];

  privacy = with pkgs; [
    tor
    torsocks
    wireguard-tools
    openvpn
  ];

  # Python libs used by many security scripts. This replaces plain `python3`.
  pythonSec = pkgs.python3.withPackages (
    ps:
      with ps; [
        pwntools
        scapy
        impacket
        requests
        pycryptodome
      ]
  );
in {
  config = lib.mkIf securityEnable {
    environment.systemPackages =
      recon
      ++ web
      ++ passwords
      ++ network
      ++ wireless
      ++ reversing
      ++ forensics
      ++ defense
      ++ privacy
      ++ [pythonSec];

    # Wireshark: GUI package plus the group that allows capturing without root.
    programs.wireshark = {
      enable = true;
      package = pkgs.wireshark; # default is wireshark-cli (no GUI)
    };
    users.users.${username}.extraGroups = ["wireshark"];

    # Handy path for wordlists, e.g. gobuster -w $SECLISTS/Discovery/Web-Content/common.txt
    environment.variables.SECLISTS = "${pkgs.seclists}/share/wordlists/seclists";
  };
}
