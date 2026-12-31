{ lib, pkgs, config, ... }:{
     programs = {
        tmux = {
            enable = true;
            shortcut = "b";
            extraConfig = ''
                bind | split-window -h -c "#{pane_current_path}"
                bind - split-window -v -c "#{pane_current_path}"
                unbind '"'
                unbind %
                bind h select-pane -L
                bind j select-pane -D
                bind k select-pane -U
                bind l select-pane -R

                set -g set-clipboard on
            '';
            clock24 = true;
        };
        git = {
            enable = true;
            config = {
                init.defaultBranch = "main";
                user = {
                    name = "sakg-dev";
                    # shouldn't do but not a problem as its js email and using it for unified access here
                    email = builtins.readFile config.age.secrets.sakg-email.path;
                };
            };
        };
        neovim = {
	        enable = true;
	        vimAlias = true;
	        defaultEditor = true;
	        configure = {
		        customLuaRC = ''
		            vim.opt.nu = true
		            vim.opt.relativenumber = true
		            vim.opt.tabstop = 4
		            vim.opt.shiftwidth = 4
		            vim.opt.expandtab = true
		            vim.opt.smartindent = true
		            vim.opt.hlsearch = false
		            
		            vim.cmd [[
		              highlight Normal guibg=none
		              highlight NonText guibg=none
		              highlight Normal ctermbg=none
		              highlight NonText ctermbg=none
		            ]]
		            vim.cmd "set clipboard+=unnamedplus"
		            
		            vim.api.nvim_set_hl(0, 'LineNrAbove', { fg='#51B3EC', bold=true })
		            vim.api.nvim_set_hl(0, 'LineNr', { fg='white', bold=true })
		            vim.api.nvim_set_hl(0, 'LineNrBelow', { fg='#FB508F', bold=true })

		            vim.keymap.set("v", "<Tab>", ">gv", { remap = false })
		        '';
                packages.myVimPackages = with pkgs.vimPlugins; {
                    start = [ vim-wakatime ];
                };
	        };
	    };
	    bash = {
            shellAliases = {
                c="clear";
                cl="clear && ls -a";
                rebuild="clear && sudo nixos-rebuild switch --flake /etc/nixos#vps";
            };
        };
    };

}
