{
  hjem.users.lune.files.".config/fish/config.fish".text = ''
    set -U fish_greeting ""
    set -gx NH_FLAKE     "$HOME/.config/nixos"
      
    function fish_prompt
      set -l last_status $status
      set -l stat
      
      if test $last_status -ne 0
      	set stat (set_color brred)" $last_status  "(set_color --reset)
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
