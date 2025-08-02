# Add pyenv to PATH
set -gx PYENV_ROOT $HOME/.pyenv
set -gx PATH $PYENV_ROOT/bin $PATH

# Only run these if interactive and pyenv exists
if status is-interactive
    if type -q pyenv
        pyenv init - | source
        pyenv virtualenv-init - | source
    end
end
