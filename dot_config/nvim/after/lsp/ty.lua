---@type vim.lsp.Config
return {
	-- Markers are tried in order. `uv.lock` only exists at the root of a uv workspace, so it has to
	-- come before `pyproject.toml`, which every member has. ty looks for `.venv` in its root.
	root_markers = { "ty.toml", "uv.lock", "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" },
}
