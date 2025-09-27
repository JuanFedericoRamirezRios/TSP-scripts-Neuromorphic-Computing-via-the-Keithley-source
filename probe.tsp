reset()
smua.reset()

print(" ")

-- Create a voltage list.
local voltageList = {0, 15, 0, 15, 0, 15, 0, -3, 0, -15, 0, -15, 0, -15, 0, -3}
local measureCurr = {0,  1, 0,  1, 0,  1, 0,  1, 0,   1, 0,   1, 0,   1, 0,  1}
local delays = { 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1}
local currentCompliance = {0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01}
local cycles = 50


-- print("Number of voltageList =", table.getn(voltageList))
-- print("Number of measureCurr =", table.getn(measureCurr))
-- print("Number of delays =", table.getn(delays))
-- print("Number of currentCompliance =", table.getn(currentCompliance))
-- exit()

if ((table.getn(voltageList) ~= table.getn(measureCurr)) or (table.getn(voltageList) ~= table.getn(delays)) or (table.getn(voltageList) ~= table.getn(currentCompliance)))  then
    print("Error: Different size of tables:")
    print("Number of voltageList =", table.getn(voltageList))
    print("Number of measureCurr =", table.getn(measureCurr))
    print("Number of delays =", table.getn(delays))
    print("Number of currentCompliance =", table.getn(currentCompliance))
    exit()
end
