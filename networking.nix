{config,pkgs,...}:

{
  #DO A HOTSPOT WITH THIS COMMAND
  #nmcli device wifi hotspot ifname wlan0 ssid MyHotspot password MyStrongPassword
  networking.hostName = "omranpc";
  
  networking.networkmanager.enable = true;
  
networking.wireless.networks = {
  "Naser" = {
    psk = "naser123";  # WiFi password
  };
};
networking.firewall.allowedTCPPorts = [ 22 80 443 ];  # allow SSH, HTTP, HTTPS
networking.firewall.allowedUDPPorts = [ 123 ];  # allow NTP

  
  #BLUETOOTH
  hardware.bluetooth = {
  enable = false;
  powerOnBoot = false;
  };
}
