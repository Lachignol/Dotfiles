require('diffview').setup({
	-- Améliorer la coloration syntaxique des différences
	enhanced_diff_hl = true,
	-- Utiliser les icônes dans l'interface
	use_icons = true,
	-- Afficher les indications d'utilisation
	show_help_hints = true,
	-- Surveiller les changements de l'index Git
	watch_index = true,
	-- Configuration des fenêtres de comparaison
	view = {
		default = {
			-- Afficher les différences horizontalement
			layout = 'diff2_horizontal',

			-- Afficher les informations dans la barre de titre
			winbar_info = true,
		},
	},
	-- Configuration du panneau des fichiers
	file_panel = {
		-- Afficher les fichiers sous forme d'arborescence
		listing_style = 'tree',
		win_config = {
			-- Positionner le panneau à gauche
			position = 'left',
			-- Définir la largeur du panneau
			width = 35,
		},
	},
})
