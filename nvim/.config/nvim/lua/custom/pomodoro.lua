local M = {}

local States = {
  NONE = 0,
  RUNNING = 1,
  PAUSED = 2,
  ENDED = 3,
}

local Icons = {
  [States.NONE] = "󰚭",
  [States.RUNNING] = "󰔟",
  [States.PAUSED] = "󱦠",
  [States.ENDED] = "󱦟",
}

M.timer = nil
M.remainingSec = 0
M.lastFinishedTimestamp = nil
M.state = States.NONE

local function formatSeconds(seconds)
  return string.format("%02d:%02d:%02d",
    math.floor(seconds / 3600),
    math.floor((seconds % 3600) / 60),
    seconds % 60
  )
end

local function getCurrTime()
  return os.date("%H:%M:%S")
end

local function updateTabline()
  vim.defer_fn(function()
    vim.api.nvim__redraw({ tabline = true })
  end, 900)
end

M.callback = function()
  M.remainingSec = M.remainingSec - 1
  if M.remainingSec <= 0 then
    M.lastFinishedTimestamp = getCurrTime()
    M.timer:stop()
    M.timer:close()
    M.timer = nil
    M.state = States.ENDED
    print(string.format("[Pomodoro] Time is up! (@ %s)", M.lastFinishedTimestamp))
  end
  updateTabline()
end

M.startTimer = function(seconds)
  M.remainingSec = seconds
  M.state = States.RUNNING
  M.timer = vim.uv.new_timer()
  M.timer:start(1000, 1000, M.callback)
end

M.stopTimer = function()
  if M.timer then
    M.timer:stop()
    M.timer:close()
    M.timer = nil
    M.state = States.PAUSED
  end
end

M.resumeTimer = function()
  if M.remainingSec > 0 then
    M.restartTimer(M.remainingSec)
  else
    print("[Pomodoro] No timer is currently running")
  end
end

M.restartTimer = function(seconds)
  M.stopTimer()
  M.startTimer(seconds)
end

M.getFormattedTime = function()
  local stamp = "No Timer"
  if M.state == States.RUNNING or M.state == States.PAUSED then
    stamp = formatSeconds(M.remainingSec)
  elseif M.state == States.ENDED then
    stamp = "Ended @ " .. M.lastFinishedTimestamp
  end
  return string.format("%s:%s", Icons[M.state], stamp)
end

M.setup = function()
  vim.api.nvim_create_user_command("PomodoroStartNew", function(args)
    local min = tonumber(args.args)
    if min == nil or min < 0 then
      print("[Pomodoro] Time must be a positive number")
    else
      M.restartTimer(tonumber(args.args) * 60)
    end
  end, { nargs = 1 })

  vim.api.nvim_create_user_command("PomodoroPause", function()
    M.stopTimer()
  end, { nargs = 0 })

  vim.api.nvim_create_user_command("PomodoroResume", function()
    M.resumeTimer()
  end, { nargs = 0 })

  vim.api.nvim_create_user_command("PomodoroGetTime", function()
    print(M.getFormattedTime())
  end, { nargs = 0 })
end

return M
