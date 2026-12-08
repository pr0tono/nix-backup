{ pkgs, ... }: {
  catppuccin.rofi.enable = true;
  programs.rofi = {
    enable = true;
    package = pkgs.rofi;
    settings = {
      font = "Maple Mono NF CN";
      modes = [
       "drun"
       "ssh"
       "keys"
      ];
    };
  };
}
