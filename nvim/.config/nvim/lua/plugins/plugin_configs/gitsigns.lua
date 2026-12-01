require('gitsigns').setup({
	-- Définir les symboles des modifications dans la signcolumn
	signs = {
		add          = { text = '┃' },
		change       = { text = '┃' },
		delete       = { text = '_' },
		topdelete    = { text = '‾' },
		changedelete = { text = '~' },
		untracked    = { text = '┆' },
	},

	-- Afficher les signes dans la colonne dédiée
	signcolumn = false,
	-- Désactiver la coloration des numéros de ligne
	numhl = false,
	-- Désactiver la coloration des lignes modifiées
	linehl = false,
	-- Désactiver la comparaison mot par mot
	word_diff = false,
	-- Ne pas afficher automatiquement le blame
	current_line_blame = false,

	-- Options d'affichage du blame
	current_line_blame_opts = {
		virt_text = true,
		virt_text_pos = 'eol',
		delay = 500,
	},
	-- Suivre les changements du répertoire Git
	watch_gitdir = {
		follow_files = true,
	},
})
