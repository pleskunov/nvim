local sys = require('lib.sys')

local hooks = function(event)
  local name = event.data.spec.name
  local kind = event.data.kind
  local cwd = event.data.path

  if kind ~= "install" and kind ~= "update" then
    return
  end

  -- Telescope FZF
  if name == "telescope-fzf" then
    sys.exec({ "cmake", "-S", ".", "-B", "build", "-DCMAKE_BUILD_TYPE=Release" }, cwd)
    sys.exec({ "cmake", "--build", "build", "--config", "Release", "--target", "install" }, cwd)
  end

  -- Blink
  if name == 'blink' and (kind == 'install' or kind == 'update') then
    sys.exec({ "cargo", "build", "--release" }, cwd)
  end
end

return hooks
