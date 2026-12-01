-- Configuration de Netrw
vim.g.netrw_banner = 0       -- Masquer la bannière
vim.g.netrw_liststyle = 3    -- Afficher l'arborescence
vim.g.netrw_browse_split = 4 -- Ouvrir dans la fenêtre précédente
vim.g.netrw_altv = 1         -- Ouvrir les splits à droite
vim.g.netrw_winsize = -35    -- Définir la largeur du panneau
vim.g.netrw_keepdir = 0      -- Suivre le répertoire courant
vim.g.netrw_hide = 0         -- Afficher les fichiers cachés

-- Ouvrir ou fermer l'explorateur
vim.keymap.set('n', '<leader>to', '<cmd>Lexplore<CR>', {
	silent = true,
	desc = 'Explorer: Toggle file tree',
})
