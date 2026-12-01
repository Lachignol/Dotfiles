-- Copier le path du buffer courant
vim.keymap.set("n", "<leader>cp", function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	print("Path copié : " .. path)
end, { desc = "Copier le path du buffer" })


-- Supprimer tous les buffers sauf le courant
vim.keymap.set('n', '<leader>cb', function()
	local current = vim.api.nvim_get_current_buf()
	local closed = 0

	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if buf ~= current
		    and vim.api.nvim_buf_is_valid(buf)
		    and vim.bo[buf].buflisted
		then
			local name = vim.fn.bufname(buf)
			if name == '' then
				name = '[No Name]'
			end

			local ok, err = pcall(vim.api.nvim_buf_delete, buf, {
				force = false,
			})

			if ok then
				closed = closed + 1
			else
				vim.notify(
					'Impossible de fermer ' .. name .. ': ' .. err,
					vim.log.levels.WARN
				)
			end
		end
	end

	if closed > 0 then
		vim.notify(closed .. ' buffer(s) fermé(s).')
	end
end, {
	noremap = true,
	silent = true,
	desc = 'Fermer tous les autres buffers',
})
