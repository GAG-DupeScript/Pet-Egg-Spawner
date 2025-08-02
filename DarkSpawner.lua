--[[
    Remote Script Loader
    Loads and runs a Lua script from Pastefy using HttpGet and loadstring.
    Includes logging, basic safety checks, and structured flow.
]]

--==[ Configuration ]==--
local ScriptName = "PastefyScript"
local ScriptSource = "https://pastefy.app/BRaudmXf/raw"

--==[ Utilities ]==--
local function log(msg)
    print("[" .. ScriptName .. "] " .. msg)
end

local function warnLog(msg)
    warn("[" .. ScriptName .. "] WARNING: " .. msg)
end

--==[ Script Fetching ]==--
local function fetchScript(url)
    log("Fetching script from: " .. url)
    local success, result = pcall(function()
        return game:HttpGet(url)
    end)

    if success then
        log("Script fetched successfully (" .. #result .. " characters).")
        return result
    else
        warnLog("Failed to fetch script: " .. tostring(result))
        return nil
    end
end

--==[ Script Execution ]==--
local function runScript(code)
    log("Compiling script with loadstring...")
    local func, compileError = loadstring(code)

    if not func then
        warnLog("Script compilation failed: " .. tostring(compileError))
        return
    end

    log("Running script...")
    local success, execError = pcall(func)
    if not success then
        warnLog("Runtime error occurred: " .. tostring(execError))
    else
        log("Script executed successfully.")
    end
end

--==[ Main Execution Flow ]==--
log("Initializing script loader.")
local code = fetchScript(ScriptSource)
if code then
    runScript(code)
else
    warnLog("Aborting execution due to failed fetch.")
end

log("Script loader finished.")
