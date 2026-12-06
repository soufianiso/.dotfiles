call plug#begin()
Plug 'tpope/vim-dadbod'
Plug 'folke/twilight.nvim'
Plug 'stevearc/aerial.nvim'
Plug 'stevearc/quicker.nvim'
Plug 'karb94/neoscroll.nvim'
Plug 'kristijanhusak/vim-dadbod-ui'
Plug 'kristijanhusak/vim-dadbod-completion'
Plug 'mfussenegger/nvim-dap',
Plug 'nvim-neotest/nvim-nio'
Plug 'theHamsta/nvim-dap-virtual-text'
Plug 'rcarriga/nvim-dap-ui'
Plug 'smjonas/inc-rename.nvim'
Plug 'MeanderingProgrammer/render-markdown.nvim'
Plug 'stevearc/oil.nvim',
Plug 'lewis6991/gitsigns.nvim',
Plug 'j-hui/fidget.nvim',
Plug 'folke/zen-mode.nvim',
Plug 'nvim-telescope/telescope.nvim'  
Plug 'nvim-telescope/telescope-fzf-native.nvim', { 'do': 'make' }
Plug 'prettier/vim-prettier', { 'do': 'yarn install --frozen-lockfile --production' }
Plug 'ThePrimeagen/harpoon'
Plug 'ThePrimeagen/git-worktree.nvim'
Plug 'lukas-reineke/indent-blankline.nvim'
Plug 'rafamadriz/friendly-snippets'
Plug 'L3MON4D3/LuaSnip'
Plug 'nathom/tmux.nvim'
Plug 'anuvyklack/pretty-fold.nvim'
Plug 'machakann/vim-highlightedyank'
Plug 'navarasu/onedark.nvim'
Plug 'eddyekofo94/gruvbox-flat.nvim'
Plug 'catppuccin/nvim', { 'as': 'catppuccin' }
Plug 'nvim-treesitter/nvim-treesitter', {'branch': 'main', 'do': ':TSUpdate'}
Plug 'nvim-treesitter/nvim-treesitter-textobjects', {'branch': 'main'}
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'VonHeikemen/lsp-zero.nvim', {'branch': 'v3.x'}
Plug 'neovim/nvim-lspconfig'
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-nvim-lua'
Plug 'saadparwaiz1/cmp_luasnip'
Plug 'nvim-lualine/lualine.nvim'
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-commentary'
Plug 'nvim-lua/plenary.nvim'
Plug 'sonph/onehalf'
call plug#end()
" Some Settings:

set number
set relativenumber
let g:highlightedyank_highlight_duration = 100 
set tabstop=4
set shiftwidth=4
set clipboard=unnamedplus
set termguicolors
set clipboard=unnamedplus
set cursorline
set noswapfile
let mapleader = " "

map      <leader>' ysiw'<CR>
map      <leader>" ysiw"<CR>
map      <leader>) ysiw)<CR>
map <c-f> <Nop>
map      <leader>} ysiw}<CR>
map      <leader>lp <cmd>LspStop<CR>
map      <leader>ls <cmd>LspStart<CR>
nnoremap <leader>q :q!<CR>
nnoremap <leader>w :w<CR>
nnoremap <leader>h <cmd>noh<CR>
noremap <leader>o o<Esc>
nnoremap <leader>O O<Esc>
" nnoremap <silent> <C-D> <cmd>call smoothie#do("\<C-D>zz^") <CR>
" nnoremap <silent> <C-u> <cmd>call smoothie#do("\<C-u>zz^") <CR>
" vnoremap <silent> <C-D> <cmd>call smoothie#do("\<C-D>zz^") <CR>
" vnoremap <silent> <C-u> <cmd>call smoothie#do("\<C-u>zz^") <CR>
" let g:smoothie_enabled = 1
" nmap <silent> <c-k> :wincmd k<CR>
" nmap <silent> <c-j> :wincmd j<CR>
" nmap <silent> <c-h> :wincmd h<CR>
" nmap <silent> <c-l> :wincmd l<CR>

" colorscheme catppuccin-mocha " catppuccin-latte, catppuccin-frappe, catppuccin-macchiato, catppuccin-mocha
nnoremap <silent> <C-p> :Telescope git_files<CR>
nnoremap <silent> <leader>e :Telescope diagnostics<CR>
" Some Mappings:

" LUA CONFIG

lua << END
vim.keymap.set("n", "<leader>zz", "<cmd>Twilight<CR>")
  require("twilight").setup({
    dimming = {
      alpha = 0.25,   -- how dim to make other lines
    },
  treesitter = true, -- use treesitter when available for the filetype
	  expand = { -- for treesitter, we we always try to expand to the top-most ancestor with these types
	  "method_declaration",
      "if_statement",
      "block",
      "type_declaration",
      "type_spec",
      "struct_type",
      -- common control-flow nodes you may also want
      "for_statement",
      "while_statement",
      "switch_statement",
	  },
  })


require("aerial").setup({
  backends = {"lsp", "treesitter", "markdown", "asciidoc", "man" },	
  on_attach = function(bufnr)
    -- Jump forwards/backwards with '{' and '}'
	vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>10<C-Y>", { buffer = bufnr })
	vim.keymap.set("n", "<leader>a", "<cmd>AerialToggle<CR>", { buffer = bufnr })
	vim.keymap.set("n", "}", "<cmd>AerialNext<CR>10<C-Y>", { buffer = bufnr })
	  end,


	  layout = {
		-- These control the width of the aerial window.
		-- They can be integers or a float between 0 and 1 (e.g. 0.4 for 40%)
		-- min_width and max_width can be a list of mixed types.
		-- max_width = {40, 0.2} means "the lesser of 40 columns or 20% of total"
    --resize_to_content = true,  -- enable content-based resizing
    min_width = 0.27,            -- safety floor (optional)
    max_width = 0.27,           -- ceiling (optional) — can be absolute or fraction e.g. 0.6
    default_direction = "prefer_right",
	},
  filter_kind = {
    "Array","Boolean","Class","Constant","Constructor","Enum","EnumMember",
    "Event","File","Function","Interface","Key","Method","Module",
    "Namespace","Null","Number","Object","Operator","Package","Property",
    "Parameter","String","Struct","TypeParameter","Variable",
  },

  icons = {
    Class = "Class",
    Struct = "Struct",
    Interface = "Interface",
    Enum = "Enum",

    Field = "Field",
    Property = "Property",
    Variable = "Var",
    Constant = "Const",

    Function = "Func  ",
    Method = "Method",
    Constructor = "ctor",

    Module = "Module",
    Namespace = "Ns",
    Package = "Pkg",
  },

  show_guides = false,
  post_jump_cmd = "normal! zt",
})

require("quicker").setup({
  keys = {
    {
      ">",
      function()
        require("quicker").expand({ before = 2, after = 2, add_to_existing = true })
      end,
      desc = "Expand quickfix context",
    },
    {
      "<",
      function()
        require("quicker").collapse()
      end,
      desc = "Collapse quickfix context",
    },
  },
})

require('neoscroll').setup({
  mappings = {                 -- Keys to be mapped to their corresponding default scrolling animation
    '<C-u>', '<C-d>',
    '<C-b>', '<C-f>',
    '<C-y>', '<C-e>',
    'zt', 'zz', 'zb',
  },
  hide_cursor = true,          -- Hide cursor while scrolling
  stop_eof = true,             -- Stop at <EOF> when scrolling downwards
  respect_scrolloff = false,   -- Stop scrolling when the cursor reaches the scrolloff margin of the file
  cursor_scrolls_alone = true, -- The cursor will keep on scrolling even if the window cannot scroll further
  duration_multiplier = 1.0,   -- Global duration multiplier
  easing = 'linear',           -- Default easing function
  pre_hook = nil,              -- Function to run before the scrolling animation starts
  post_hook = nil,             -- Function to run after the scrolling animation ends
  performance_mode = false,    -- Disable "Performance Mode" on all buffers.
  ignored_events = {           -- Events ignored while scrolling
      'WinScrolled', 'CursorMoved'
  },
})

neoscroll = require('neoscroll')
local keymap = {
  ["<C-u>"] = function() neoscroll.ctrl_u({ duration = 100 })  vim.cmd("normal! zz^")  end;
  ["<C-d>"] = function() neoscroll.ctrl_d({ duration = 100 }) vim.cmd("normal! zz^") end;
  ["zt"]    = function() neoscroll.zt({ half_win_duration = 100}) end;
  ["zz"]    = function() neoscroll.zz({ half_win_duration = 100}) end;
  ["zb"]    = function() neoscroll.zb({ half_win_duration = 100}) end;
}
local modes = { 'n', 'v', 'x' }
for key, func in pairs(keymap) do
  vim.keymap.set(modes, key, func)
end

-- Dadbod configuration
vim.g.db_ui_win_position = "right"
function CloseDadbodSplits()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local buf = vim.api.nvim_win_get_buf(win)
    local bufname = vim.api.nvim_buf_get_name(buf)
    -- DBUI buffers typically contain "DBUI" in their name
    -- Result/query buffers often have 'sql' filetype or 'dbui' in name
    local ft = vim.api.nvim_buf_get_option(buf, "filetype")
    if bufname:match("DBUI") or ft == "sql" or ft == "dbui" or ft=="dbout" then
      -- Close the window
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_close(win, true)
      end
    end
  end
end

vim.keymap.set( 'n','<leader>bs',':DBUIToggle<CR>', { noremap = true, silent = true } )
vim.api.nvim_set_keymap('n', '<leader>bq', ':lua CloseDadbodSplits()<CR>', { noremap = true, silent = true })

-- Dap debugger
local ok_dap, dap = pcall(require, 'dap')
if not ok_dap then
  vim.notify("nvim-dap not found!", vim.log.levels.ERROR)
  return
end

-- Configure Go adapter
dap.adapters.go = {
  type = 'server',
  port = '${port}',
  executable = {
    command = 'dlv',
    args = { 'dap', '-l', '127.0.0.1:${port}' },
  },
}

dap.configurations.go = {
  {
    type = 'go',
    name = 'project',
    request = 'launch',
    program = "${workspaceFolder}/cmd/api/main.go", -- root of your project
  },
  {
  type = 'go',
  name = 'current file',
  request = 'launch',
  program = '${file}',
  },

  {
    type = "go",
    name = "Tests",
    request = "launch",
    mode = "test",             -- debug tests instead of a binary
    program = "${workspaceFolder}", -- root of your project
  },
 {
    type = "go",
    name = "Attach to process",
    request = "attach",
    processId = require('dap.utils').pick_process,
  },
}


dap.adapters.codelldb = {
  type = "server",
  port = "${port}",
  executable = {
    command = "/home/soufiane/.local/share/nvim/mason/packages/codelldb/extension/adapter/codelldb", -- full path to codelldb
    args = {"--port", "${port}"},
  }
}

dap.configurations.c = {
  {
    name = "file",
    type = "codelldb", -- matches adapter above
    request = "launch",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/debug", "file")
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
    args = {},
  },
  {
    name = "process",
    type = "codelldb",
    request = "attach",
    pid = require('dap.utils').pick_process,
    args = {},
  },
}
	-- Safely load dap-ui
local ok_dapui, dapui = pcall(require, 'dapui')
if ok_dapui then
	dapui.setup()
else
	vim.notify("nvim-dap-ui not found!", vim.log.levels.WARN)
	end

dapui.setup()

-- Open dap-ui when debugging starts
dap.listeners.after.event_initialized["dapui_config"] = function()
  dapui.open()
end

-- Close dap-ui when debugging ends or exits
dap.listeners.before.event_terminated["dapui_config"] = function()
  dapui.close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
  dapui.close()
end

-- ──────────────── Custom DAP Breakpoint Icons ────────────────

-- Normal breakpoint
vim.fn.sign_define('DapBreakpoint', {text='', texthl='DiagnosticSignError', linehl='', numhl=''})

-- Conditional breakpoint
vim.fn.sign_define('DapBreakpointCondition', {text='', texthl='DiagnosticSignWarn', linehl='', numhl=''})

-- Rejected breakpoint
vim.fn.sign_define('DapBreakpointRejected', {text='', texthl='DiagnosticSignHint', linehl='', numhl=''})

-- Current stopped line
vim.fn.sign_define('DapStopped', {text='', texthl='DiagnosticSignInfo', linehl='', numhl=''})

require("nvim-dap-virtual-text").setup({
  enabled = true,               -- enable virtual text
  commented = false,            -- prefix virtual text with comment string
  only_first_definition = false, -- show values only at first definition
  show_stop_reason = true,        -- show stop reason when stopped for exceptions
  all_references = false,      -- don't show everywhere the variable is used
 highlight_changed_variables = true,
  virt_text_pos = 'inline',


  display_callback = function(variable)
    local val = variable.value or ""

    -- Strip the Go type prefix: e.g., "string hello" → "hello"
    local first_space = val:find("%s")
    if first_space then
      val = val:sub(first_space + 1)
    end

    -- Truncate long values for cleaner display
    if #val > 30 then
      val = val:sub(1, 27) .. "..."
    end

    return " " .. val
  end,
    update_event = "DebugStep",         -- refresh on each debugger step
})


require("dapui").setup({
  expand_lines = true,
  controls = { enabled = false },
  floating = { border = "rounded" },
  render = {
    max_type_length = 60,
    max_value_lines = 200,
  },
  layouts = {
    -- 📌 Bottom panel: REPL + Console + Scopes
    {
      elements = {
        { id = "repl",    size = 0.25 }, -- 25% of bottom panel
        { id = "scopes",     size = 0.50 }, -- 50% of bottom panel
      },
      size = 0.3,              -- total height (fraction of screen)
      position = "bottom",
    },
    -- 📌 Right panel: Stacks + Watches + Breakpoints
    {
      elements = {
        { id = "stacks",      size = 0.33 },
        { id = "breakpoints", size = 0.34 },
      },
      size = 0.4,              -- total width (fraction of screen)
      position = "right",
    },
  },
})

vim.keymap.set('n', '<Down>', function() require('dap').step_over() end)
vim.keymap.set('n', '<Right>', function() require('dap').step_into() end)
vim.keymap.set('n', '<Left>', function() require('dap').step_out() end)
vim.keymap.set('n', '<leader>ds', function() require('dap').continue() end)
vim.keymap.set('n', '<Leader>dd', function() require('dap').toggle_breakpoint() end)
vim.keymap.set('n', '<Leader>dc', function() require('dap').clear_breakpoints() end)
vim.keymap.set('n', '<Leader>du', function() require('dapui').toggle() end)
vim.keymap.set('n', '<Leader>dq', function()
  local dap = require('dap')
  local dapui = require('dapui')
  local dapvt = require('nvim-dap-virtual-text')
	  dap.terminate()   
	  dapui.close()     
end)

vim.keymap.set('n', '<Leader>dr', function() require('dap').restart() end)
vim.keymap.set("n", '<Leader>dk', function() require("dapui").eval(nil, { enter = true }) end)
vim.keymap.set("n", '<Leader>dn', function() require("dap").run_to_cursor() end)
vim.keymap.set('n', '<Leader>dD', function() local condition = vim.fn.input('Breakpoint condition: ') if condition ~= '' then
    require('dap').set_breakpoint(condition)
  end
end, { desc = 'Set conditional breakpoint' })

require("inc_rename").setup()
-- Reusable function: run or restart in a tmux window
local function run_in_tmux_window(win_name, cmd, focus)
local exists = vim.fn.systemlist("tmux list-windows -f '#w' | grep -x " .. win_name)

if #exists == 0 then
	vim.fn.system("tmux new-window -n " .. win_name .. " zsh")
	else
	vim.fn.system("tmux send-keys -t " .. win_name .. " C-c")
	vim.fn.system("tmux send-keys -t " .. win_name .. " C-u")
	vim.fn.system("tmux send-keys -t " .. win_name .. " C-l")
end

vim.fn.system("tmux send-keys -t " .. win_name .. " '" .. cmd .. "' Enter")

if focus then
	vim.fn.system("tmux select-window -t " .. win_name)
	end
end

-- Special function: run tests in a temporary pane that stays until you leave
local function run_tmux_pane(cmd)
-- create pane and run command
	vim.fn.system("tmux split-window -h -p 40 -d '" .. cmd .. "'")
	-- make pane remain visible after process ends
	vim.fn.system("tmux set-option remain-on-exit on")
	-- focus the new pane
	vim.fn.system("tmux last-pane")
end


-- Keymaps
vim.keymap.set("n", "<leader>mm", function()
run_tmux_pane("make migrate-status")
end, { desc = "Run or restart `make migrate-status` in persistent tmux window" })

vim.keymap.set("n", "<leader>md", function()
run_in_tmux_window("docker", "lazydocker", true)
end, { desc = "Run or restart `make migrate-status` in persistent tmux window" })

vim.keymap.set("n", "<leader>mt", function()
run_tmux_pane("make test")
end, { desc = "Run tests in a temporary tmux pane" })

vim.keymap.set("n", "<leader>mr", function()
run_in_tmux_window("Running", "make run-jq", false)
end, { desc = "Run or restart `make run-jq` in persistent tmux window" })

vim.keymap.set("n", "<leader>mas", function()
run_tmux_pane("apixh pick")
end, { desc = "" })

vim.keymap.set("n", "<leader>mae", function()
  local file = vim.fn.getcwd() .. "/.apixh/requests.http"
  -- Open in a vertical split
run_tmux_pane("nvim ./.apixh/requests.http")
-- vim.cmd("vsplit " .. file)
end, { desc = "" })

-- quickfix keymapping
local function normal_word_grep()
  local query = vim.fn.expand("<cword>")
  builtin.live_grep({
    default_text = query,
    prompt_title = "Search word → " .. query,
  })
end

local function cdo_substitute()
  local pat = vim.fn.input("Substitute (s/from/to/flags): ", "s///g")
  if pat == "" or pat == "s///g" then return end
  vim.cmd("cdo %"..pat)
  vim.cmd("wa")
  print("Applied: cdo %"..pat)
end

vim.keymap.set("n", "<leader>cs", [[:cdo s/\<<C-r><C-w>\>/<C-r><C-w>/gIc<Left><Left><Left><Left>]])
vim.keymap.set("n", "<leader>cn", [[:cdo normal! @q]])
vim.keymap.set('n', '<leader>cc', ':cclose<CR>', { noremap = false, silent = false })
vim.keymap.set('n', '<leader>cj', ':cnext<CR>zz', { noremap = false, silent = false })
vim.keymap.set('n', '<leader>ck', ':cprevious<CR>zz', { noremap = false, silent = false })

-- git keymanning
vim.keymap.set('n', '<leader>gw',":lua require('telescope').extensions.git_worktree.git_worktrees()<CR>" , silent)
vim.keymap.set('n', '<leader>gc',":lua require('telescope').extensions.git_worktree.create_git_worktree()<CR>" , silent)
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
vim.keymap.set("n","<leader>gp",":Gitsigns preview_hunk<CR>")
vim.keymap.set("n","<leader>gs",":Git<CR>", silent)


-- theme configuration
vim.o.textwidth = 80
vim.o.wrap = true
vim.wo.signcolumn = 'yes'
vim.o.breakindent = false
vim.g.gruvbox_telescope = false 
vim.g.gruvbox_flat_style = "hard"
vim.g.gruvbox_italic_comments = false
vim.g.gruvbox_italic_keywords = false
vim.g.gruvbox_italic_keywords = false
vim.cmd[[colorscheme gruvbox-flat]]

-- dap
-- gitsigns
require('render-markdown').setup({
 enabled = true,
    render_modes = {'n', 'c', 't', 'v' },
})
require('gitsigns').setup()
require("oil").setup({
  delete_to_trash = true,
  keymaps = {
    ["g?"] = { "actions.show_help", mode = "n" },
    ["<CR>"] = "actions.select",
    ["<C-s>"] = { "actions.select", opts = { vertical = true } },
    ["<C-p>"] = false,
    ["<C-c>"] = { "actions.close", mode = "n" },
    ["<C-l>"] = "actions.refresh",
    ["-"] = { "actions.parent", mode = "n" },
    ["_"] = { "actions.open_cwd", mode = "n" },
    ["`"] = { "actions.cd", mode = "n" },
    ["~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
    ["gs"] = { "actions.change_sort", mode = "n" },
    ["gx"] = "actions.open_external",
    ["g."] = { "actions.toggle_hidden", mode = "n" },
    ["g\\"] = { "actions.toggle_trash", mode = "n" },
  },
})
-- LuaLine Plugin:
require('lualine').setup {
  options = {
    icons_enabled = false,
	theme = 'auto',
    component_separators = { left = '', right = ''},
    section_separators = { left = '', right = ''},
  },
  sections = {
    lualine_a = {''},
    lualine_b = {'', '', ''},
	lualine_c = {{'filename',path=1}},
    lualine_x = {'branch', 'diff','diagnostics', 'filetype'},
    lualine_y = {'progress'},
    lualine_z = {''}
  },
  inactive_sections = {
    lualine_a = {''},
    lualine_b = {'', '', ''},
	lualine_c = {{'filename',path=1}},
    lualine_x = {'branch', 'diff','diagnostics', 'filetype'},
    lualine_y = {'progress'},
    lualine_z = {''}
  },
}
require("fidget").setup {
  -- options
}

-- [LSP Configuration]
-- [LSP Configuration]
local lsp_zero = require('lsp-zero')

lsp_zero.on_attach(function(client, bufnr)
  local builtin_ok, builtin = pcall(require, 'telescope.builtin')
  if not builtin_ok then
    vim.notify("Telescope not found, falling back to default LSP navigation")
  end

  vim.diagnostic.config({
    virtual_text = {
      wrap = true,  
      spacing = 2,
      format = function(diagnostic)
        local severity_names = {
          [vim.diagnostic.severity.ERROR] = "Error",
          [vim.diagnostic.severity.WARN]  = "Warning",
          [vim.diagnostic.severity.INFO]  = "Info",
          [vim.diagnostic.severity.HINT]  = "Hint",
        }
        return string.format("%s: %s", severity_names[diagnostic.severity], diagnostic.message)
      end,
      spacing = 2,
    },
    float = { source = "always" },
    severity_sort = true,
  })

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format()
  end,
})


-- Helper function to close only LSP hover windows
local function close_lsp_hover()
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    local config = vim.api.nvim_win_get_config(win)
    -- Close only floating windows with LSP content (no filetype or relative)
    if config.relative ~= "" then
      local buf = vim.api.nvim_win_get_buf(win)
      local ft = vim.api.nvim_buf_get_option(buf, "filetype")
      if ft == "lspinfo" or ft == "markdown" or ft == "plaintext" then
        vim.api.nvim_win_close(win, true)
      end
    end
  end
end

  local opts = { buffer = bufnr, remap = false, silent = true }
  -- Use Telescope if available, else fallback to LSP
  vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
  vim.keymap.set("n", "gd", function()   close_lsp_hover() if builtin_ok then builtin.lsp_definitions() else vim.lsp.buf.definition() end end, opts)
  vim.keymap.set("n", "gR", function() if builtin_ok then builtin.lsp_references() else vim.lsp.buf.references() end end, opts)
  vim.keymap.set("n", "gi", function() if builtin_ok then builtin.lsp_implementations() else vim.lsp.buf.implementation() end end, opts)
  vim.keymap.set("n", "gt", function() if builtin_ok then builtin.lsp_type_definitions() else vim.lsp.buf.type_definitions() end end, opts)
  vim.keymap.set("n", "<leader>vws", function() if builtin_ok then builtin.lsp_workspace_symbols() else vim.lsp.buf.workspace_symbol() end end, opts)
  vim.keymap.set("n", "<leader>ca", function() vim.lsp.buf.code_action() end, opts)
  vim.keymap.set('n', "<C-s>", normal_word_grep,   { desc = 'Grep word under cursor' }, opts)
  vim.keymap.set("n", "grn", ":IncRename ")
  -- vim.keymap.set("n", "<leader>f", function() vim.lsp.buf.format() end, opts)
  end)

-- [Mason configuration]
require('mason').setup({})
require('mason-lspconfig').setup({
  ensure_installed = {'rust_analyzer'},
  handlers = {
    lsp_zero.default_setup,
    lua_ls = function()
      local lua_opts = lsp_zero.nvim_lua_ls()
      require('lspconfig').lua_ls.setup(lua_opts)
    end,
  }
})


-- [Autocompletion configuration]
local cmp = require('cmp')
local cmp_format = require('lsp-zero').cmp_format()
local cmp_action = require('lsp-zero').cmp_action()
require('luasnip.loaders.from_vscode').lazy_load()
cmp.setup({ 
completion = {
    autocomplete = false, -- 🚫 disable auto completion
  },
	 mapping = cmp.mapping.preset.insert({
		-- `Enter` key to confirm completion
		['<C-y>'] = cmp.mapping.confirm {
			  behavior = cmp.ConfirmBehavior.Replace,
			  select = true,
		},
		-- Ctrl+Space to trigger completion menu
		['<C-Space>'] = cmp.mapping.complete(),
		-- Scroll up and down in the completion documentation
		['<C-u>'] = cmp.mapping.scroll_docs(-4),
		['<C-d>'] = cmp.mapping.scroll_docs(4),
	  }),
  sources = {
    {name = 'nvim_lsp'},
    {name = 'luasnip'},
    {name = 'path'},
    {name = 'buffer'},
  },
  formatting = cmp_format,
})
cmp.setup.filetype({ 'sql' }, {
  sources = cmp.config.sources({
    { name = 'vim-dadbod-completion' }, -- 🔑 adds table/column suggestions
    { name = 'buffer' },
  }),
})

-- ➕ Set omnifunc so dadbod-completion can fetch DB metadata
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "sql", "mysql", "plsql" },
  callback = function()
    vim.bo.omnifunc = "vim_dadbod_completion#omni"
  end,
})

-- [treesitter Configuration]

require('nvim-treesitter').setup {}

local ts_ensure = {"bash", "rust", "go", "python", "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline","c_sharp"}
pcall(function() require('nvim-treesitter').install(ts_ensure) end)

vim.api.nvim_create_autocmd('FileType', {
	callback = function(args)
		local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
		if lang then pcall(vim.treesitter.start, args.buf, lang) end
	end,
})

require('nvim-treesitter-textobjects').setup {
	select = { lookahead = true },
	move = { set_jumps = true },
}

local ts_select = require('nvim-treesitter-textobjects.select')
local ts_swap = require('nvim-treesitter-textobjects.swap')
local ts_move = require('nvim-treesitter-textobjects.move')

local function sel(q, group) return function() ts_select.select_textobject(q, group or 'textobjects') end end

vim.keymap.set({ 'x', 'o' }, 'ap', sel('@parameter.outer'))
vim.keymap.set({ 'x', 'o' }, 'ip', sel('@parameter.inner'))
vim.keymap.set({ 'x', 'o' }, 'ra', sel('@assignment.rhs'))
vim.keymap.set({ 'x', 'o' }, 'la', sel('@assignment.lhs'))
vim.keymap.set({ 'x', 'o' }, 'ia', sel('@parameter.inner'))
vim.keymap.set({ 'x', 'o' }, 'ai', sel('@conditional.outer'))
vim.keymap.set({ 'x', 'o' }, 'ii', sel('@conditional.inner'))
vim.keymap.set({ 'x', 'o' }, 'ao', sel('@loop.outer'))
vim.keymap.set({ 'x', 'o' }, 'io', sel('@loop.inner'))
vim.keymap.set({ 'x', 'o' }, 'af', sel('@function.outer'))
vim.keymap.set({ 'x', 'o' }, 'if', sel('@function.inner'))
vim.keymap.set({ 'x', 'o' }, 'ac', sel('@class.outer'))
vim.keymap.set({ 'x', 'o' }, 'ic', sel('@class.inner'))
vim.keymap.set({ 'x', 'o' }, 'as', sel('@local.scope', 'locals'))

vim.keymap.set('n', '<leader>spl', function() ts_swap.swap_next('@parameter.inner') end)
vim.keymap.set('n', '<leader>saj', function() ts_swap.swap_next('@assignment.outer') end)
vim.keymap.set('n', '<leader>sfj', function() ts_swap.swap_next('@function.outer') end)
vim.keymap.set('n', '<leader>scj', function() ts_swap.swap_next('@class.outer') end)
vim.keymap.set('n', '<leader>sph', function() ts_swap.swap_previous('@parameter.inner') end)
vim.keymap.set('n', '<leader>sak', function() ts_swap.swap_previous('@assignment.outer') end)
vim.keymap.set('n', '<leader>sfk', function() ts_swap.swap_previous('@function.outer') end)
vim.keymap.set('n', '<leader>sck', function() ts_swap.swap_previous('@class.outer') end)

local function gns(q) return function() ts_move.goto_next_start(q, 'textobjects') end end
local function gps(q) return function() ts_move.goto_previous_start(q, 'textobjects') end end

vim.keymap.set({ 'n', 'x', 'o' }, 'mpl', gns('@parameter.inner'))
vim.keymap.set({ 'n', 'x', 'o' }, 'maj', gns('@assignment.inner'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mfj', gns('@function.outer'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mcj', gns('@class.outer'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mij', gns('@conditional.outer'))
vim.keymap.set({ 'n', 'x', 'o' }, 'moj', gns('@loop.outer'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mph', gps('@parameter.inner'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mak', gps('@assignment.inner'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mfk', gps('@function.outer'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mck', gps('@class.outer'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mik', gps('@conditional.outer'))
vim.keymap.set({ 'n', 'x', 'o' }, 'mok', gps('@loop.outer'))

local ts_repeat_move = require("nvim-treesitter-textobjects.repeatable_move")

-- vim way: ; goes to the direction you were moving.
-- vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move)
-- vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_opposite)

-- Optionally, make builtin f, F, t, T also repeatable with ; and ,
-- vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat_move.builtin_f)
-- vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat_move.builtin_F)
-- vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat_move.builtin_t)
-- vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat_move.builtin_T)

	
-- [indent-blankline Configuration]
require("ibl").setup()
--mapping: -------
vim.o.completeopt = 'menuone,noselect'
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv",{silent=true})
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv",{silent=true})
vim.keymap.set("n", "J", "mzJ`z")
--vim.keymap.set("n", "<C-d>", "<C-d>zz")
--vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
vim.keymap.set("n", "<leader>i", ":PlugInstall<CR>", {silent=true})
vim.keymap.set("n", "<leader><leader>", function() vim.cmd("so%") end)
-- vim.keymap.set("n", "<leader>S", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })
vim.keymap.set({ 'n', 'v' }, '<C-t>', '<Nop>', { silent = true })
vim.keymap.set( 'i' , '<C-y>', '<Nop>', { silent = true })


-- harpoon Configuration
local mark = require("harpoon.mark")
local ui = require("harpoon.ui")
	vim.keymap.set("n", "<leader>P", mark.add_file)
	vim.keymap.set("n", "<leader>p", ui.toggle_quick_menu)
	vim.keymap.set("n", "<leader>1", function() ui.nav_file(1) end)
	vim.keymap.set("n", "<leader>2", function() ui.nav_file(2) end)
	vim.keymap.set("n", "<leader>3", function() ui.nav_file(3) end)
	vim.keymap.set("n", "<leader>4" , function() ui.nav_file(4) end)
	vim.keymap.set("n", "<leader>5" , function() ui.nav_file(5) end)
	vim.keymap.set("n", "<leader>6" , function() ui.nav_file(6) end)

-- worktree Configuration--





require("telescope").load_extension('fzf')
require("telescope").load_extension("git_worktree")
require('telescope').setup{ 
	defaults = {
		layout_strategy = 'horizontal',
		layout_config = {
		  prompt_position = 'top',
		  horizontal = {
			results_width = 1,  -- Adjust this value as needed
		  },
		  height = 0.9,  -- Adjust this value as needed
		  width = 0.8,   -- Adjust this value as needed
		  preview_cutoff = 130,
		},
		sorting_strategy = 'ascending',
}}

local builtin = require('telescope.builtin')
	vim.keymap.set('n', '<C-f>', builtin.find_files)
	vim.keymap.set('n', '<C-g>', function() builtin.grep_string({ search = vim.fn.input("Grep > ") })

end)


vim.api.nvim_create_autocmd('FileType', {
  pattern = 'sql',
  callback = function(ev)
    vim.keymap.set('x', '<leader>br', ':DB<CR>', { buffer = ev.buf, desc = 'Run selected SQL' })
    vim.keymap.set('n', '<leader>br', 'vip:DB<CR>', { buffer = ev.buf, desc = 'Run SQL paragraph' })
  end,
})
vim.env.SQLCMDMAXVARTYPEWIDTH = '20'

END
