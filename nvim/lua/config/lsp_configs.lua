local config = {}

config.clangd = {
	cmd = { "clangd", "--clang-tidy", },
	init_options = {
		fallbackFlags = { "-std=c++23" },
	},
}

config.lua_ls = {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT", },
			telemetry = { enable = false, },
		}
	}
}

config.roslyn = {
	cmd = { "roslyn-language-server", "--stdio", "--daemon-mode", "--clientProcessId", tostring(vim.fn.getpid()) },
	filetypes = { "cs" },
}

config.neocmakelsp = {
	cmd = { "neocmakelsp", "stdio" },
	filetypes = { "cmake" },
	root_markers = { "CMakeLists.txt", ".git" },
}
return config
