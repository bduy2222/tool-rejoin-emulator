-- check lib fs
local fs = isfolder and fs or file or {
    makefolder = makefolder or createfolder,
    writefile = writefile or createfile,
    isfolder = isfolder
}

local lp = game:GetService("Players").LocalPlayer
local folder = "Block Acc"
local path = string.format("%s/%d_blockacc.txt", folder, lp.UserId)

-- tao folder neu chua co
if not fs.isfolder(folder) then
    pcall(fs.makefolder, folder)
end

-- loop ghi file ngam
task.spawn(function()
    while true do
        local ok, err = pcall(function()
            local str = string.format("%d,%s", os.time(), game.JobId)
            fs.writefile(path, str)
        end)
        
        if not ok then 
            warn("err block acc:", err) 
        end
        
        -- mac dinh 10s neu ko co getgenv
        local t = tonumber(getgenv().delay) or 10
        task.wait(t)
    end
end)
