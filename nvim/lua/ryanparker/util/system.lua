local M = {}

function M.run(cmd)
  local ok, res = pcall(vim.system, cmd, { text = true })
  if not ok then
    return nil
  end
  local out = res:wait()
  if out.code ~= 0 then
    return nil
  end
  return vim.trim(out.stdout or "")
end

local SYSTEM_DIRS = { ["/usr/bin"] = true, ["/bin"] = true, ["/usr/sbin"] = true, ["/sbin"] = true }

-- Places each existing dir (in the given order) ahead of the first system dir in
-- vim.env.PATH, dropping any earlier occurrence. Entries the caller put before the
-- system dirs (virtualenv, node_modules/.bin, direnv, shims) keep priority; with no
-- system dir on PATH the dirs are appended. Missing dirs are skipped.
function M.prepend_path(dirs)
  local present, drop = {}, {}
  for _, dir in ipairs(dirs) do
    if vim.fn.isdirectory(dir) == 1 then
      table.insert(present, dir)
      drop[dir] = true
    end
  end
  if #present == 0 then
    return
  end
  local rest = {}
  for _, entry in ipairs(vim.split(vim.env.PATH or "", ":", { plain = true })) do
    if entry ~= "" and not drop[entry] then
      table.insert(rest, entry)
    end
  end
  local at = #rest + 1
  for i, entry in ipairs(rest) do
    if SYSTEM_DIRS[entry] then
      at = i
      break
    end
  end
  local out = {}
  vim.list_extend(out, rest, 1, at - 1)
  vim.list_extend(out, present)
  vim.list_extend(out, rest, at, #rest)
  vim.env.PATH = table.concat(out, ":")
end

return M
