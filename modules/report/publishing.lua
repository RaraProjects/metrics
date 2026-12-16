Report.Publishing = { }

Report.Publishing.Delay     = 1.80
Report.Publishing.Lock      = false                -- Set while report lines are built; columns format values for chat while set.
Report.Publishing.Sending   = false                -- Stops multiple reports from being pushed to chat at the same time.
Report.Publishing.ChatIndex = 1
Report.Publishing.ChatMode  = Ashita.Chat.Modes[1] -- Party

-- The screen flickers when publishing to the chat. I think it has to do with the sleep after each line.
-- The sleep is necessary because the chat can only accept inputs at a certain rate.

------------------------------------------------------------------------------------------------------
-- Posts the report lines to chat one at a time. The lines and chat mode are fixed before the first
-- line goes out, so a reset or chat mode change while posting does not alter the report.
-- Lock is released once the lines are built: columns/string.lua reads it to format values for chat.
-- coroutine.sleep only pauses inside a task; called straight from a command or ImGui handler it returns immediately.
------------------------------------------------------------------------------------------------------
---@param lines string[]
------------------------------------------------------------------------------------------------------
Report.Publishing.Send = function(lines)
    Report.Publishing.Lock = false

    if Report.Publishing.Sending then
        return nil
    end

    local prefix = Report.Publishing.ChatMode.Prefix
    Report.Publishing.Sending = true

    ashita.tasks.oncef(1, function()
        for _, line in ipairs(lines) do
            Ashita.Chat.AddToChat(prefix, line) coroutine.sleep(Report.Publishing.Delay)
        end

        Report.Publishing.Sending = false
    end)
end

------------------------------------------------------------------------------------------------------
-- Sends a report of total damage to game chat.
------------------------------------------------------------------------------------------------------
Report.Publishing.Overall = function()
    if not Report.Publishing.Lock then
        Report.Publishing.Lock = true
        local lines = { }
        local found = false

        -- Chat header.
        table.insert(lines, "Total Damage and Accuracy")

        local sortedDamage = DB.Lists.GetSortedDataDamage()

        for rank, data in ipairs(sortedDamage) do
            if rank <= Parse.Config.RankCutoff() then

                local playerName    = data[1]
                local playerTotal   = Column.Damage.Total(playerName, false, false, true)
                local playerPercent = Column.Damage.Total(playerName, true, false, true)
                local playerAcc     = Column.Acc.ByType(playerName, DB.Enum.COMBINED, nil, false, nil, false, true)

                -- Only output if damage is above certain threshold to prevent a lot of waiting for long lists.
                if tonumber(playerPercent) >= Report.Settings.Damage_Threshold then
                    local chatString = tostring(playerName) .. ": " ..
                                       tostring(playerTotal) ..
                                       " (" .. tostring(playerPercent) .. "%) " ..
                                       "Acc: " .. tostring(playerAcc) .. "%"

                    table.insert(lines, chatString)
                    found = true
                end
            end
        end

        if not found then
            table.insert(lines, "Nothing to report.")
        end

        Report.Publishing.Send(lines)
    end
end

------------------------------------------------------------------------------------------------------
-- Sends a report of total damage to game chat.
------------------------------------------------------------------------------------------------------
---@param trackable DB.Trackable
------------------------------------------------------------------------------------------------------
Report.Publishing.DamageByType = function(trackable)
    if not trackable then
        Ashita.Chat.AddToChat(Report.Publishing.ChatMode.Prefix, "Error") coroutine.sleep(Report.Publishing.Delay)
        return nil
    end

    if not Report.Publishing.Lock then
        Report.Publishing.Lock = true
        local lines = { }
        local found = false
        local suffix = DB.Trackable.SPELLS_HEALING and "" or " Damage"

        -- Header
        table.insert(lines, "Total " .. tostring(trackable) .. tostring(suffix))

        -- Loop through the data.
        local sortedDamage = DB.Lists.GetSortedDataDamage(trackable)

        for rank, data in ipairs(sortedDamage) do
            if rank <= Parse.Config.RankCutoff() then

                local playerName    = data[1]
                local playerDamage  = Column.Damage.ByType(playerName, trackable, nil, nil, false, nil, true)
                local playerPercent = Column.Damage.PercentTotalByType(playerName, trackable, nil, true)

                if tonumber(playerPercent) >= Report.Settings.Damage_Threshold then
                    local chatString = tostring(playerName) .. ": " .. tostring(playerDamage) .. " (" .. tostring(playerPercent) .. "%)"
                    found = true

                    table.insert(lines, chatString)
                end

            end
        end

        if not found then
            table.insert(lines, "Nothing to report.")
        end

        Report.Publishing.Send(lines)
    end
end

------------------------------------------------------------------------------------------------------
-- Sends a report of cataloged damage to game chat.
------------------------------------------------------------------------------------------------------
---@param playerName string
---@param trackable  DB.Trackable
------------------------------------------------------------------------------------------------------
Report.Publishing.Catalog = function(playerName, trackable)
    if not playerName then
        Ashita.Chat.Echo("There was an error trying to publish: No player name provided.")
        return nil
    end

    trackable = trackable or DB.Trackable.WEAPONSKILL

    if not DB.Lists.CatalogExists(playerName, trackable) then
        Ashita.Chat.Echo(tostring(playerName) .. " doesn't have " .. tostring(trackable) .. " data to publish.")
        return nil
    end

    if not Report.Publishing.Lock then
        Report.Publishing.Lock = true
        local lines = { }
        local found = false

        -- Headers
        table.insert(lines, tostring(trackable) .. " for " .. tostring(playerName))
        table.insert(lines, "WS: Total (Count) ~Average Min<Max")

        -- Loop through weaponskill data.
        local sortedCatalogDamage = DB.Lists.GetSortedPlayerCatalogDamage(playerName, trackable)

        for _, data in ipairs(sortedCatalogDamage) do
            local actionName = data[1]
            local total   = Column.Damage.ByType(playerName, trackable, DB.Metric.TOTAL, actionName, false, false, true)
            local count   = Column.Damage.Attempts(playerName, trackable, nil, actionName, nil, true)
            local average = Column.Damage.ByTypeAverage(playerName, trackable, nil, actionName, nil, true)
            local max     = Column.Damage.ByType(playerName, trackable, DB.Metric.MAX, actionName, false, false, true)
            local min     = Column.Damage.ByType(playerName, trackable, DB.Metric.MIN, actionName, false, false, true)

            if min == tostring(DB.Enum.MAX_DAMAGE) then
                min = "0"
            end

            local chatString = tostring(actionName) .. ": " ..
                               tostring(total) ..
                               " (" .. tostring(count) .. ")" ..
                               " ~" .. tostring(average) ..
                               " "  .. tostring(min) ..
                               "<"  .. tostring(max)

            table.insert(lines, chatString)

            found = true
        end

        if not found then
            table.insert(lines, "Nothing to report.")
        end

        Report.Publishing.Send(lines)
    end
end
