{ config, ... }:
let
  c = config.colors;
in
{
  hjem.users.lune.files.".config/fish/config.fish".text = ''
    set -U fish_greeting ""
    set -g fish_color_normal normal
    set -g fish_color_command green 
    set -g fish_color_quote cyan 
    set -g fish_color_redirection yellow
    set -g fish_color_end yellow
    set -g fish_color_error red
    set -g fish_color_param normal
    set -g fish_color_valid_path blue
    set -g fish_color_comment ${c.grey}
    set -g fish_color_option magenta
    set -g fish_color_selection --background=${c.grey}
    set -g fish_color_operator yellow
    set -g fish_color_escape brblue
    set -g fish_color_autosuggestion ${c.grey} 

    set -gx NH_FLAKE     "$HOME/.config/nixos"
      
    function fish_prompt
      set -l last_status $status
      set -l stat
      
      if test $last_status -ne 0
      	set stat (set_color red)" $last_status  "(set_color --reset)
      else
      	set stat " " 
      end
      
      string join "" -- \n (set_color blue) (set_color --background brwhite) '  ' (set_color black) ' '  (whoami) '  ' (prompt_pwd) ' ' (set_color brwhite) (set_color --background normal) '' $stat
    end
      
    function mkcd -a name
      command mkdir $name && cd $name
    end

    function y
      set tmp (mktemp -t "yazi-cwd.XXXXXX")
      command yazi $argv --cwd-file="$tmp"
      if read -z cwd < "$tmp"; and [ "$cwd" != "$PWD" ]; and test -d "$cwd"
        builtin cd -- "$cwd"
      end
      command rm -f -- "$tmp"
    end

    alias ll="ls -la"
    alias search="nix-search"
    alias cal="khal calendar"
  '';
}
