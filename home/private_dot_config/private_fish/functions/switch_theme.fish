function switch_theme --description "Switch system themes between dark and light"
    argparse force -- $argv; or return
    set theme $argv[1]

    if not contains -- "$theme" dark light
        echo "Usage: switch_theme [--force] dark|light"
        return 1
    end

    # Every new shell calls this; --force rewrites the generated files after their sources change.
    if not set -q _flag_force; and test "$theme" = "$_switch_theme_active"
        return 0
    end

    # Base configs and dark/light fragments, installed from the dotfiles repo.
    set -l _themes "$HOME/.local/share/switch_theme"

    # set -f, not set -l: block-scoped variables vanish when the if/else ends.
    if test "$theme" = dark
        set -f p_normal ebdbb2
        set -f p_command 8ec07c
        set -f p_keyword d3869b
        set -f p_quote fabd2f
        set -f p_redirect ebdbb2
        set -f p_end fe8019
        set -f p_error fb4934
        set -f p_param 83a598
        set -f p_comment 928374
        set -f p_match_bg 3c3836
        set -f p_sel_bg 504945
        set -f p_search_fg ebdbb2
        set -f p_operator fe8019
        set -f p_escape d3869b
        set -f p_cwd 83a598
        set -f p_cwd_root fb4934
        set -f p_autosugg 928374
        set -f p_user b8bb26
        set -f p_host ebdbb2
        set -f p_pager_desc 928374
        set -f p_pager_prog_fg ebdbb2
        set -f p_pager_prog_bg 3c3836
        set -f p_pager_compl ebdbb2
        set -f p_pager_sel_bg 504945
        set -f fzf_opts "--color=fg:#ebdbb2,bg:#1d2021,hl:#8ec07c --color=fg+:#ebdbb2,bg+:#3c3836,hl+:#8ec07c --color=info:#fe8019,prompt:#8ec07c,pointer:#fb4934 --color=marker:#fb4934,spinner:#fb4934,header:#b8bb26"
        set -f h_pwd 83a598
        set -f h_git b8bb26
        set -f h_error fb4934
        set -f h_prompt d3869b
        set -f h_duration fabd2f
        set -f bat_theme gruvbox-dark
        set -f delta_feature gruvbox-material-dark
        set -f lazydocker_theme "$_themes/lazydocker/theme-dark.yml"
        set -f zellij_theme gruvbox-dark
        set -f yazi_theme "$_themes/yazi/theme-dark.toml"
        set -f btop_theme gruvbox_material_dark
        set -f pgcli_theme "$_themes/pgcli/theme-dark"
        set -f tealdeer_theme "$_themes/tealdeer/theme-dark.toml"
        set -f glamour_style "$HOME/.config/glamour/gruvbox-material-dark.json"
    else
        set -f p_normal 3c3836
        set -f p_command 427b58
        set -f p_keyword 8f3f71
        set -f p_quote b57614
        set -f p_redirect 3c3836
        set -f p_end af3a03
        set -f p_error 9d0006
        set -f p_param 076678
        set -f p_comment 7c6f64
        set -f p_match_bg f2e5bc
        set -f p_sel_bg ebdbb2
        set -f p_search_fg 3c3836
        set -f p_operator af3a03
        set -f p_escape 8f3f71
        set -f p_cwd 076678
        set -f p_cwd_root 9d0006
        set -f p_autosugg 7c6f64
        set -f p_user 79740e
        set -f p_host 3c3836
        set -f p_pager_desc 7c6f64
        set -f p_pager_prog_fg 3c3836
        set -f p_pager_prog_bg f2e5bc
        set -f p_pager_compl 3c3836
        set -f p_pager_sel_bg ebdbb2
        set -f fzf_opts "--color=fg:#3c3836,bg:#f9f5d7,hl:#076678 --color=fg+:#3c3836,bg+:#ebdbb2,hl+:#076678 --color=info:#af3a03,prompt:#427b58,pointer:#9d0006 --color=marker:#9d0006,spinner:#9d0006,header:#79740e"
        set -f h_pwd 076678
        set -f h_git 79740e
        set -f h_error 9d0006
        set -f h_prompt 8f3f71
        set -f h_duration b57614
        set -f bat_theme gruvbox-light
        set -f delta_feature gruvbox-material-light
        set -f lazydocker_theme "$_themes/lazydocker/theme-light.yml"
        set -f zellij_theme gruvbox-light
        set -f yazi_theme "$_themes/yazi/theme-light.toml"
        set -f btop_theme gruvbox_light
        set -f pgcli_theme "$_themes/pgcli/theme-light"
        set -f tealdeer_theme "$_themes/tealdeer/theme-light.toml"
        set -f glamour_style "$HOME/.config/glamour/gruvbox-material-light.json"
    end

    # Universal variables reach already open shells; a global of the same name would shadow them.
    function _set_u
        set -e -g $argv[1] 2>/dev/null
        set -U $argv[1] $argv[2..-1]
    end

    function _set_ux
        set -e -g $argv[1] 2>/dev/null
        set -Ux $argv[1] $argv[2..-1]
    end

    _set_ux BAT_THEME "$bat_theme"
    _set_ux GLAMOUR_STYLE "$glamour_style"
    _set_ux DELTA_FEATURES "$delta_feature"

    _set_u fish_color_normal $p_normal
    _set_u fish_color_command $p_command
    _set_u fish_color_keyword $p_keyword
    _set_u fish_color_quote $p_quote
    _set_u fish_color_redirection $p_redirect
    _set_u fish_color_end $p_end
    _set_u fish_color_error $p_error
    _set_u fish_color_param $p_param
    _set_u fish_color_comment $p_comment
    _set_u fish_color_match --background=$p_match_bg
    _set_u fish_color_selection $p_normal --bold --background=$p_sel_bg
    _set_u fish_color_search_match $p_search_fg --background=$p_sel_bg
    _set_u fish_color_history_current --bold
    _set_u fish_color_operator $p_operator
    _set_u fish_color_escape $p_escape
    _set_u fish_color_cwd $p_cwd
    _set_u fish_color_cwd_root $p_cwd_root
    _set_u fish_color_valid_path --underline
    _set_u fish_color_autosuggestion $p_autosugg
    _set_u fish_color_user $p_user
    _set_u fish_color_host $p_host
    _set_u fish_color_cancel --reverse
    _set_u fish_pager_color_prefix $p_normal --bold --underline
    _set_u fish_pager_color_progress $p_pager_prog_fg --background=$p_pager_prog_bg
    _set_u fish_pager_color_completion $p_pager_compl
    _set_u fish_pager_color_description $p_pager_desc --style=italic
    _set_u fish_pager_color_selected_background --background=$p_pager_sel_bg

    _set_ux FZF_DEFAULT_OPTS "$fzf_opts"
    _set_u hydro_color_pwd $h_pwd
    _set_u hydro_color_git $h_git
    _set_u hydro_color_error $h_error
    _set_u hydro_color_prompt $h_prompt
    _set_u hydro_color_duration $h_duration

    set -l lazydocker_dir "$HOME/Library/Application Support/lazydocker"
    test (uname) = Linux; and set lazydocker_dir "$HOME/.config/lazydocker"
    mkdir -p "$lazydocker_dir"
    cp "$lazydocker_theme" "$lazydocker_dir/config.yml"

    if test -f "$yazi_theme"
        mkdir -p "$HOME/.config/yazi"
        cp "$yazi_theme" "$HOME/.config/yazi/theme.toml"
    end

    mkdir -p "$HOME/.config/btop"
    if test -f "$_themes/btop/btop-base.conf"
        set -l _btop_tmp (mktemp)
        if grep -q "^color_theme =" "$_themes/btop/btop-base.conf"
            string replace -r -- '^color_theme = .*' "color_theme = \"$btop_theme\"" <"$_themes/btop/btop-base.conf" >"$_btop_tmp"
        else
            cat "$_themes/btop/btop-base.conf" >"$_btop_tmp"
            echo "color_theme = \"$btop_theme\"" >>"$_btop_tmp"
        end
        mv "$_btop_tmp" "$HOME/.config/btop/btop.conf"
    end

    if test -f "$_themes/pgcli/config-base"
        mkdir -p "$HOME/.config/pgcli"
        cat "$_themes/pgcli/config-base" "$pgcli_theme" >"$HOME/.config/pgcli/config"
    end

    mkdir -p "$HOME/.config/tealdeer"
    cp "$tealdeer_theme" "$HOME/.config/tealdeer/config.toml"

    # Replace config.kdl atomically: truncating it in place can crash zellij's file watcher.
    # Running sessions switch through the set-*-theme action below.
    if test -f "$_themes/zellij/config-base.kdl"
        mkdir -p "$HOME/.config/zellij"
        set -l _zj_cfg "$HOME/.config/zellij/config.kdl"
        set -l _zj_tmp (mktemp)
        string replace -r -- '^theme .*' "theme \"$zellij_theme\"" <"$_themes/zellij/config-base.kdl" >"$_zj_tmp"
        mv "$_zj_tmp" "$_zj_cfg"
    end

    if command -q zellij
        set -l zj_action set-dark-theme
        if test "$theme" = light
            set zj_action set-light-theme
        end
        for session in (zellij list-sessions -n 2>/dev/null | awk '{print $1}')
            zellij --session "$session" action "$zj_action" 2>/dev/null
        end
    end

    set -U _switch_theme_active "$theme"
    functions --erase _set_u _set_ux
end
