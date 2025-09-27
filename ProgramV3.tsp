reset()
smua.reset()

print(" ")

-- Create a voltage list.
local voltageList = {0, 12, 0, 3}
local measureCurr = {0,  1, 0, 1}
local delays = { 0.1, 0.1, 0.1, 0.1}
local currentCompliance = {0.01, 0.01, 0.01, 0.01}
local cycles = 300

local nVoltageList = table.getn(voltageList)
local nmeasureCurr = table.getn(measureCurr)
local ndelays = table.getn(delays)
local ncurrentCompliance = table.getn(currentCompliance)


-- print("Number of voltageList =", table.getn(voltageList))
-- print("Number of measureCurr =", table.getn(measureCurr))
-- print("Number of delays =", table.getn(delays))
-- print("Number of currentCompliance =", table.getn(currentCompliance))
-- exit()

if ((nVoltageList ~= nmeasureCurr) or (nVoltageList ~= ndelays) or (nVoltageList ~= ncurrentCompliance))  then
    print("Error: Different size of tables:")
    print("Number of voltageList =", nVoltageList)
    print("Number of measureCurr =", nmeasureCurr)
    print("Number of delays =", ndelays)
    print("Number of currentCompliance =", ncurrentCompliance)
    exit()
end

-- exit()

print("Number of cycles =", cycles)
local measure = "no"
for index, volt in ipairs(voltageList) do
    if (measureCurr[index] > 0) then
        measure = "yes"
    else
        measure = "no"
    end
    print("At", volt, "measure =", measure, "delay =", delays[index], "currentCompliance =", currentCompliance[index])
end

local numCycle = {}
local voltage = {}
local current = {}

-- local numberMeasurements = 0
-- for index in measureCurr do
--     if (measureCurr[index] > 0) then
--         numberMeasurements = numberMeasurements + 1
--     end
-- end
-- print("Number Measurements for cycle: ", numberMeasurements)

print("Measuring...")
smua.source.func = smua.OUTPUT_DCVOLTS
smua.source.output = smua.OUTPUT_ON

local count = 0

for cycle = 1, cycles do
    for index, volt in ipairs(voltageList) do
        smua.source.limiti = currentCompliance[index]
        smua.source.levelv = volt
        delay(delays[index])
        if (measureCurr[index] > 0) then
            count = count + 1
            numCycle[count] = cycle
            voltage[count] = volt
            current[count] = smua.measure.i()
        end		
    end	
end

smua.source.output = smua.OUTPUT_OFF
delay(2)
print("End measuring")

if (count == 0) then
    print("No measurements were programmed.")
    exit()
end
print("Cycle\tVoltage (V)\tCurrent (A)")
for index in numCycle do
    print(numCycle[index], voltage[index], current[index])
end

print(" ")