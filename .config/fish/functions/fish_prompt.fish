function fish_prompt
    set -l last_status $status
    set -l stat
    if test $last_status -ne 0 -a $last_status -ne 127
        set stat (set_color purple)"[$last_status]"(set_color blue)
    end
    string join '' (set_color blue) ' ' (prompt_pwd) (fish_git_prompt) ' '$stat \n ' > '
end
