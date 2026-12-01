--------------------------------------------------DIFFVIEW/GITSIGNS-----------------------------
-- Fermer Diffview ou quitter le mode diff natif
vim.keymap.set('n', '<leader>gq', function()
	local lib = require('diffview.lib')

	if lib.get_current_view() then
		vim.cmd('DiffviewClose')
	else
		vim.cmd('diffoff!')
	end
end, {
	desc = 'Git: Close diff',
})

--------------------------------------------------DIFFVIEW-----------------------------
-- Ouvrir les différences Git
vim.keymap.set('n', '<leader>go', '<cmd>DiffviewOpen<cr>', {
	desc = 'Git: Open diff',
})

-- Afficher l'historique Git
vim.keymap.set('n', '<leader>gh', '<cmd>DiffviewFileHistory<cr>', {
	desc = 'Git: Show history',
})

-- Afficher l'historique du fichier courant
vim.keymap.set('n', '<leader>gf', '<cmd>DiffviewFileHistory %<cr>', {
	desc = 'Git: Show file history',
})


--------------------------------------------------GITSIGNS-----------------------------
-- Afficher ou masquer les signes Git
vim.keymap.set('n', '<leader>gt', function()
	require('gitsigns').toggle_signs()
end, {
	desc = 'Git: Toggle signs',
})

-- Naviguer entre les modifications
vim.keymap.set('n', ']c', function()
	if vim.wo.diff then
		return ']c'
	end
	require('gitsigns').nav_hunk('next')
end, {
	expr = true,
	desc = 'Git: Next hunk',
})

vim.keymap.set('n', '[c', function()
	if vim.wo.diff then
		return '[c'
	end
	require('gitsigns').nav_hunk('prev')
end, {
	expr = true,
	desc = 'Git: Previous hunk',
})

-- Ajouter une modification à l'index Git
vim.keymap.set('n', '<leader>gs', require('gitsigns').stage_hunk, {
	desc = 'Git: Stage hunk',
})

-- Annuler une modification locale
vim.keymap.set('n', '<leader>gr', require('gitsigns').reset_hunk, {
	desc = 'Git: Reset hunk',
})

-- Annuler le dernier stage du hunk courant
vim.keymap.set('n', '<leader>gu', function()
	require('gitsigns').stage_hunk()
end, {
	desc = 'Git: Unstage hunk',
})

-- Prévisualiser une modification
vim.keymap.set('n', '<leader>gp', require('gitsigns').preview_hunk, {
	desc = 'Git: Preview hunk',
})

-- Afficher ou masquer le blame de la ligne courante
vim.keymap.set('n', '<leader>gb', require('gitsigns').toggle_current_line_blame, {
	desc = 'Git: Toggle line blame',
})

-- Afficher le blame complet du fichier
vim.keymap.set('n', '<leader>gB', require('gitsigns').blame, {
	desc = 'Git: Blame file',
})

-- Comparer le fichier courant avec HEAD
vim.keymap.set('n', '<leader>gd', require('gitsigns').diffthis, {
	desc = 'Git: Diff file',
})

-- Comparer le fichier courant avec le commit parent
vim.keymap.set('n', '<leader>gD', function()
	require('gitsigns').diffthis('~')
end, {
	desc = 'Git: Diff against parent',
})



--------------------------------------------------GITCONFLICT-----------------------------
-- Afficher la liste de tous les conflits
vim.keymap.set('n', '<leader>gcl', '<cmd>GitConflictListQf<cr>', {
	desc = 'Git: List all conflicts',
})

-- Naviguer dans la quickfix
vim.keymap.set('n', ']q', '<cmd>cnext<cr>zz', {
	desc = 'Git: Next quickfix item',
})

vim.keymap.set('n', '[q', '<cmd>cprev<cr>zz', {
	desc = 'Git: Previous quickfix item',
})

-- Naviguer entre les conflits
vim.keymap.set('n', ']x', '<cmd>GitConflictNextConflict<cr>', {
	desc = 'Git: Next conflict',
})

vim.keymap.set('n', '[x', '<cmd>GitConflictPrevConflict<cr>', {
	desc = 'Git: Previous conflict',
})

-- Conserver notre version
vim.keymap.set('n', '<leader>gco', '<cmd>GitConflictChooseOurs<cr>', {
	desc = 'Git: Choose ours',
})

-- Conserver leur version
vim.keymap.set('n', '<leader>gct', '<cmd>GitConflictChooseTheirs<cr>', {
	desc = 'Git: Choose theirs',
})

-- Conserver les deux versions
vim.keymap.set('n', '<leader>gcb', '<cmd>GitConflictChooseBoth<cr>', {
	desc = 'Git: Choose both',
})

-- Ne conserver aucune version
vim.keymap.set('n', '<leader>gcn', '<cmd>GitConflictChooseNone<cr>', {
	desc = 'Git: Choose none',
})



-- Afficher la liste de tous les conflits
vim.keymap.set('n', '<leader>gcl', '<cmd>GitConflictListQf<cr>', {
	desc = 'Git: List all conflicts',
})

-- Naviguer dans la quickfix
vim.keymap.set('n', ']q', '<cmd>cnext<cr>zz', {
	desc = 'Git: Next quickfix item',
})

vim.keymap.set('n', '[q', '<cmd>cprev<cr>zz', {
	desc = 'Git: Previous quickfix item',
})

-- Naviguer entre les conflits
vim.keymap.set('n', ']x', '<cmd>GitConflictNextConflict<cr>', {
	desc = 'Git: Next conflict',
})

vim.keymap.set('n', '[x', '<cmd>GitConflictPrevConflict<cr>', {
	desc = 'Git: Previous conflict',
})

-- Conserver notre version
vim.keymap.set('n', '<leader>gco', '<cmd>GitConflictChooseOurs<cr>', {
	desc = 'Git: Choose ours',
})

-- Conserver leur version
vim.keymap.set('n', '<leader>gct', '<cmd>GitConflictChooseTheirs<cr>', {
	desc = 'Git: Choose theirs',
})

-- Conserver les deux versions
vim.keymap.set('n', '<leader>gcb', '<cmd>GitConflictChooseBoth<cr>', {
	desc = 'Git: Choose both',
})

-- Ne conserver aucune version
vim.keymap.set('n', '<leader>gcn', '<cmd>GitConflictChooseNone<cr>', {
	desc = 'Git: Choose none',
})
-- Afficher la liste de tous les conflits
vim.keymap.set('n', '<leader>gcl', '<cmd>GitConflictListQf<cr>', {
	desc = 'Git: List all conflicts',
})

-- Naviguer dans la quickfix
vim.keymap.set('n', ']q', '<cmd>cnext<cr>zz', {
	desc = 'Git: Next quickfix item',
})

vim.keymap.set('n', '[q', '<cmd>cprev<cr>zz', {
	desc = 'Git: Previous quickfix item',
})

-- Naviguer entre les conflits
vim.keymap.set('n', ']x', '<cmd>GitConflictNextConflict<cr>', {
	desc = 'Git: Next conflict',
})

vim.keymap.set('n', '[x', '<cmd>GitConflictPrevConflict<cr>', {
	desc = 'Git: Previous conflict',
})

-- Conserver notre version
vim.keymap.set('n', '<leader>gco', '<cmd>GitConflictChooseOurs<cr>', {
	desc = 'Git: Choose ours',
})

-- Conserver leur version
vim.keymap.set('n', '<leader>gct', '<cmd>GitConflictChooseTheirs<cr>', {
	desc = 'Git: Choose theirs',
})

-- Conserver les deux versions
vim.keymap.set('n', '<leader>gcb', '<cmd>GitConflictChooseBoth<cr>', {
	desc = 'Git: Choose both',
})

-- Ne conserver aucune version
vim.keymap.set('n', '<leader>gcn', '<cmd>GitConflictChooseNone<cr>', {
	desc = 'Git: Choose none',
})
