{ config , pkgs, ...}:

{  programs.zsh = {
    enable = true;
    ohMyZsh = {
      enable = true;
      theme = "simple"; 
      plugins = [ "colored-man-pages" "sudo"];
    };
  };
environment.variables = {
XCURSOR_THEME = "Bibata-Modern-Ice";
XCURSOR_SIZE = "24";
};

nixpkgs.config.allowUnfree = true;
environment.systemPackages = with pkgs; [
  	#kde packages
		#dolphin kate okular gwenview kdenlive ark kcalc catppuccin-kde krita
		#kdePackages.breeze kdePackages.breeze-icons
		#kdePackages.kio-extras libsForQt5.qt5ct qt6ct breeze-gtk papirus-icon-theme

	#gnome packages
		gnome.nautilus	gnome-disk-utility
		gnome.gnome-calculator gnome-usage
		gnome.gnome-system-monitor totem
		gnome-builder lollypop gnome-calendar
		eog evince file-roller
		shotwell

	#apps
 		vscode blueman networkmanagerapplet gparted rpcs3
 		steam virtualbox spotify flatpak blueberry parted
 		microsoft-edge ghostty ags gimp
 		kitty obs-studio chromium nemo vlc eww feh
	
	#CLI utils
  		wget fzf vim fish btop zellij zsh neovim tmux git playerctl
  	#CLI art 
 		neofetch cbonsai dotacat oh-my-zsh fortune
		tor-browser-bundle-bin onboard unzip
 		pfetch nitch htop  fastfetch cowsay peaclock hollywood 
		lolcat cava nerdfetch cmatrix
  	#langs
  		python3 #python
  		python3Packages.dbus-python
  		python3Packages.pygobject3
  		nim nimble #nim
  	#for hyprland
 		wofi waybar
		brightnessctl hyprpaper pavucontrol bibata-cursors 
		hyprshot grim slurp   wl-clipboard hyprlock jq nwg-look rofi
];
fonts.packages = with pkgs; [
font-awesome nerdfonts
];


services.dbus.enable = true;
services.udisks2.enable = true;

services.xserver = {
  enable = false;
  desktopManager.budgie.enable = false;

};
#services
#programs.sway.enable = false;
#services.desktopManager.plasma6.enable = false;
	services.upower.enable = true;
	programs.hyprland.enable = true;
	programs.waybar.enable = true;
	services.displayManager.sddm.wayland.enable = true;

#LOGNIN MANAGERS
services.displayManager.sddm.enable = true;
#services.xserver.displayManager.gdm.enable = false;

# Configure keymap in X11
#services.xserver.xkb = {
#  layout = "us";
#  variant = "";
#};
}
