-- @Maxylan "neomax" 
-- Non-specific, "Global" Helper Functions

local G = {
    internal = {
        augroups = {}
    }
}

-- Dump/Log a value.
G.Dump = function(...)
  print(vim.inspect(...))
end

-- Merge tables..
G.Merge = function(...)
    local args = {...}
    local _product = args[1]

    if #args == 1 then 
        return args[1]
    end

    for i = 2, #args - 2, 1 
    do
        local _current_table = args[i]
        for prop, value in ipairs(current_table) do
            _product[prop] = value
        end
    end

    return _product
end

-- "Get" the requested module/resource/library.
-- Returns `nil` on failure.
G.Get = function(...)
    local status, lib = pcall(require, ...)
    
    if status then
        return lib
    else
        return nil
    end
end

-- Helper to create, store and retrieve `augroups` for autocmd's
G.GetGroup = function(name, opts)
    if not G.internal.augroups[name] then
        G.internal.augroups[name] = vim.api.nvim_create_augroup(name, opts or { clear = true })
    end

    return G.internal.augroups[name]
end

-- Helper to quickly create an 'autocmd' with opts.
G.Autocmd = function(group, pattern, callback)
    local opts = {
	    group = G.GetGroup(group),
	    pattern = pattern,
	    callback = callback,
	}

	return {
	    opts = opts,
	    Create = function(name) 
		    vim.api.nvim_create_autocmd(name or opts.name, opts)
	    end,
	}
end

return G
