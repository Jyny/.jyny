ZSH_THEME_GIT_PROMPT_PREFIX="%F{green}"
ZSH_THEME_GIT_PROMPT_SUFFIX="%f"
ZSH_THEME_GIT_PROMPT_DIRTY="%F{red}*!"
ZSH_THEME_GIT_PROMPT_CLEAN=""

# Columns left for the path once user@host, git info and the clock are placed.
# Evaluated on every redraw so it follows COLUMNS and the async git segment.
function _dstj_path_len {
	local zero='%([BSUbfksu]|([FK]|){*})'
	local rest="%n@%m  $(git_prompt_info)"
	local len=$(( COLUMNS - ${#${(S%%)rest//$~zero/}} - 10 ))
	print -n $(( len < 10 ? 10 : len ))
}

PROMPT='%(?. .%F{red}FAIL: %?%f
)
'
PROMPT+='%F{magenta}%n%f@%F{yellow}%m%f'
PROMPT+=' %B%F{blue}%$(_dstj_path_len)<...<%~%<<%f%b'
PROMPT+=' $(git_prompt_info)'
PROMPT+='
%(!.%F{red}#%f.$) '

# Lift the clock onto the user@host line
RPROMPT=$'%{\e[1A%}%F{cyan}%*%f%{\e[1B%}'
