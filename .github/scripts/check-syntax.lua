-- Usage: nvim -l check-syntax.lua <file.lua>...; parses each file without running it.
local failed = false
for _, path in ipairs(_G.arg) do
  local _, err = loadfile(path)
  if err then
    io.stderr:write(err .. '\n')
    failed = true
  end
end
os.exit(failed and 1 or 0)
