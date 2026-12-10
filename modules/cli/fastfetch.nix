{ lib, ...}: 
{
  hjem.users.lune.files.".config/fastfetch/config.jsonc" = {
    generator = lib.generators.toJSON {};
    value = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
      logo = {
        source = "~/.config/fastfetch/nix_alt.txt";
        color = { "1" = "blue"; "2" = "cyan"; };
        padding = { "top" = 1; "left" = 2; };
    };
    display = {
      brightColor = false;
      separator = " ";
      key = {
        width = 13;
        type = "both";
      };
      bar = {
        char = {
          elapsed = "#";
          total = ".";
        };
        width = 13;
      };
      percent = {
        type = 2;
      };
    };
    modules = [
      "break"
      "title"
      "os"
      "kernel"
      "host"
      "shell"
      "cpu"
      "gpu"
      "memory"
      {
        type = "disk";
        folders = "/";
      }
      "break"
      {
        type = "colors";
        symbol = "block";
        block = {
          range = [1 6];
        };
      }
    ];
  };
};

hjem.users.lune.files.".config/fastfetch/nix_alt.txt".text = ''
     $1/\  $2\‾\  /\    
     $1\ \  $2\ \/ /    
  $1/‾‾‾  ‾‾‾$2\  / $1/\  
   $1‾‾$2/$1‾$2/$1‾‾‾‾$2\ \$1/ /  
 $2___/ /      \$1/  ‾‾⟩
$2⟨__  /$1\      $1/ /‾‾‾ 
  $2/ /$1\ \$2____$1/$2_$1/$2__   
  $2\/ $1/  \$2___  ___/  
    $1/ /\ \  $2\ \     
    $1\/  \_\  $2\/     
'';
  }
