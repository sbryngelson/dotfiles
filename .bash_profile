[ -f $HOME/.bashrc ]  &&  source $HOME/.bashrc

test -e "${HOME}/.iterm2_shell_integration.bash" && source "${HOME}/.iterm2_shell_integration.bash"

export BOOST_INCLUDE='/opt/homebrew/opt/boost/include'
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"


# Scaleway CLI autocomplete initialization.
eval "$(scw autocomplete script shell=bash)"

# Created by `pipx` on 2026-06-27 22:02:46
export PATH="$PATH:/Users/spencer/.local/bin"
