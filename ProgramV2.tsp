reset()
smua.reset()

-- Create a voltage list.
local voltageList = {0, 15, 0, 15, 0, 15, 0, -3, 0, -15, 0, -15, 0, -15, 0, -3}
local measureCurr = {0,  1, 0,  1, 0,  1, 0,  1, 0,   1, 0,   1, 0,   1, 0,  1}
local delays = { 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1, 0.1}
local cycles = 50
local currentCompliance = { 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01, 0.01}

print("voltage levels: ", voltageList)

local current = 0

smua.source.func = smua.OUTPUT_DCVOLTS
smua.source.output = smua.OUTPUT_ON
smua.source.limiti = currentCompliance

print("Cycle\tVoltage\tCurrent")
for cycle = 1, cycles do
    for index, volts in ipairs(voltageList) do
        smua.source.limiti = currentCompliance[index]
        smua.source.levelv = volts
        delay(delays[index])
        if (measureCurr[index] == 1) then
            current = smua.measure.i()
            print(cycle, volts, current)
        end

        -- print("The loop index = "..string.format('%u',index)..". Outputting a voltage of "..volts.." volts.")
    end	
end

smua.source.output = smua.OUTPUT_OFF
delay(2)
print(" ")