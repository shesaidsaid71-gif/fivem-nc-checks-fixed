DB = DB or {}

if Config.UseMongoDB then

    function DB.PlayerExistsDB(self, src, callback)
        local hexId = Checks.Util:GetHexId(src)
        callback = callback or function() end

        if not hexId or hexId == "" then
            callback(false, "Invalid hexId")
            return
        end

        local result = Mongo:FindOne({
            collection = "community_users",
            query = {hex_id = hexId}
        })

        if result then 
            callback(true)
        else
            callback(false)
        end

      
       

        
    end


    function DB.CreateNewUser(self, src, callback)
        if not src then src = source end
        local hexid = Checks.Util:GetHexId(src)
        callback = callback or function() end

        if not hexid or hexid == "" then
            callback(false, "Invalid hexId")
            return
        end

          -- User doesn't exist, proceed to create
            local data = {
                hex_id = hexid,
                community_id = Checks.Util:HexIdToComId(hexid),
                steam_id = Checks.Util:HexIdToSteamId(hexid),
                license = Checks.Util:GetLicense(src, "license"),
                discord = Checks.Util:GetLicense(src, "discord"),
                name = GetPlayerName(src),
                ip = GetPlayerEndpoint(src),
                rank = "user",
                hours = 0
            }

            -- Validate data fields
            for k, v in pairs(data) do
                if not v or v == "" then
                    callback(false, "Invalid data for field: " .. k)
                    return
                end
            end

            Mongo:InsertOne({
                collection = "community_users",
                document = data
                   
            }, function(err, result)
                
                if not err and result then
                    print("User created:", json.encode(result))
                    callback(true, "UUS KONTO LOODUD")
                else
                    print("Failed to create user:", err)
                    callback(false, "UUS KONTO MITTE LOODUD")
                end
            
            end)

          

      
    end


    -- Update player hours
    function DB.UpdateHours(self, src, hours, callback)
        if not src then src = source end
        local hexid = Checks.Util:GetHexId(src)
        callback = callback or function() end

        if not hexid or hexid == "" then
            callback(false, "Invalid hexId")
            return
        end

        Mongo:UpdateOne('community_users', {hex_id = hexid}, {hours = hours}, function(err, res)
            
            if result  then
                callback(true)
            elseif err then
                callback(false, "Failed to update hours")
            end
        
        
        end)

      
    end

else

    -- Check if player exists (SQL)
    function DB.PlayerExistsDB(self, src, callback)
        local hexId = Checks.Util:GetHexId(src)
        callback = callback or function() end

        if not hexId or hexId == "" then
            callback(false, "Invalid hexId")
            return
        end

        local query = [[SELECT hex_id FROM community_users WHERE hex_id = @id LIMIT 1;]]
        local params = { ["id"] = hexId }

        exports.oxmysql:execute(query, params, function(results)
            if not results then
                callback(false, "Database query failed")
                return
            end

            if #results > 0 then
                callback(true, results[1])
            else
                callback(false, "User not found")
            end
        end)
    end

    -- Create a new user (SQL)
    function DB.CreateNewUser(self, src, callback)
        if not src then src = source end
        local hexid = Checks.Util:GetHexId(src)
        callback = callback or function() end

        local data = {
            hexid = hexid,
            communityid = Checks.Util:HexIdToComId(hexid),
            steamid = Checks.Util:HexIdToSteamId(hexid),
            license = Checks.Util:GetLicense(src, "license"),
            discord = Checks.Util:GetLicense(src, "discord"),
            name = GetPlayerName(src),
            ip = GetPlayerEndpoint(src),
            rank = "user"
        }

        for k, v in pairs(data) do
            if not v or v == "" then
                callback(false, "Invalid data for field: " .. k)
                return
            end
        end

        local query = [[
            INSERT INTO community_users (hex_id, steam_id, community_id, license, discord, ip, name, rank)
            VALUES (@hexid, @steamid, @comid, @license, @discord, @ip, @name, @rank);
        ]]
        local params = {
            ["hexid"] = data.hexid,
            ["steamid"] = data.steamid,
            ["comid"] = data.communityid,
            ["license"] = data.license,
            ["discord"] = data.discord,
            ["ip"] = data.ip,
            ["name"] = data.name,
            ["rank"] = data.rank
        }

        exports.oxmysql:execute(query, params, function(result)
            if not result or result.affectedRows == 0 then
                callback(false, "Database insertion failed or no rows affected")
                return
            end

            callback(true, "UUS KONTO LOODUD")
        end)
    end

    -- Update player hours (SQL)
    function DB.UpdateHours(self, src, hours, callback)
        if not src then src = source end
        local hexid = Checks.Util:GetHexId(src)
        callback = callback or function() end

        if not hexid or hexid == "" then
            callback(false, "Invalid hexId")
            return
        end

        local query = [[
            UPDATE community_users
            SET hours = COALESCE(hours, 0) + @hours
            WHERE hex_id = @hexid;
        ]]
        local params = {
            ["hexid"] = hexid,
            ["hours"] = hours
        }

        exports.oxmysql:execute(query, params, function(result)
            if not result or result.affectedRows == 0 then
                callback(false, "Failed to update hours or no rows affected")
                return
            end

            callback(true)
        end)
    end

end
