local Locale = Config.Lang
local ESXCore = exports[Config.ESXCoreName]:getSharedObject()






-- ==============================
-- Player Kick Function
-- ==============================
function kickPlayer(src, reason, setKickReason, deferrals)
    local formattedReason = "\n" .. reason

    if deferrals then
        deferrals.update(formattedReason)
        Citizen.Wait(1000)
        deferrals.done(formattedReason)
    elseif setKickReason then
        setKickReason(formattedReason)
        CancelEvent()
    elseif src then
        DropPlayer(src, formattedReason)
    end
end



function WhitelistControl(setKickReason, def, source)
    local pSrc = tonumber(source)
    local playerName = GetPlayerName(pSrc)
    local steamHex = ESXCore.GetIdentifier(pSrc, "steam")
    local license = ESXCore.GetIdentifier(pSrc, "license")
    local lang = Locale or "EN"

    -- Start deferral
    def.defer()
    for i = 1, 5 do
        def.update((lang == "EE") and ('Whitelisti kontroll: ' .. i .. '/5.') or ('Whitelist check: ' .. i .. '/5.'))
        Citizen.Wait(1000)
    end

    -- Steam hex is required
    if not steamHex then
        local reason = (lang == "EE") and "Kasutaja pole steami kasutajaga!" or "Your account is not using steam!"
        local logMsg = (lang == "EE") and "Steami kontroll" or "Steam Check"
        if Config.Logs then
            exports.nc_logs:AddLog(logMsg, playerName, license, reason, nil)
        end
        kickPlayer(pSrc, reason, setKickReason, def)
        CancelEvent()
        return
    end

    -- Check whitelist
    checkWhitelist(steamHex, function(isWhitelisted)
        if not isWhitelisted then
            local reason = (lang == "EE")
                and ('Sinul pole whitelist tehtud! Palun tee ära meie whitelisti taotlus, et mängida. UCP: ' .. Config.UCPWebsite)
                or  ('You don\'t have whitelisted access! Complete it at: ' .. Config.UCPWebsite)

            local logTitle = (lang == "EE") and "Whitelisti kontroll" or "Whitelist Check"
            local logMsg = (lang == "EE") and "Kasutaja pole whitelisti taotlus tehtud!" or "User hasn't completed his whitelist test!"

            if Config.Logs then
                exports.nc_logs:AddLog(logTitle, playerName, license, logMsg, nil)
            end

            kickPlayer(pSrc, reason, setKickReason, def)
            CancelEvent()
            return
        end

        -- Player is whitelisted
        def.done()
    end)
end




function NameCheck(setKickReason, def, source)
    print("NameCheck", tonumber(source))
    local src = tonumber(source)
    local self = {
        source = src,
        name = GetPlayerName(src),
        hexid = ESXCore.GetIdentifier(src, "steam"),
        license = ESXCore.GetIdentifier(src, "license"),
    }
    def.defer()
    if Locale == "EE" then
       
        def.update("📝 Nime kontroll...")
        Wait(1000)

        local PlayerName = self.name
        if not PlayerName or PlayerName == "" then
            if Config.Logs then
                exports.nc_logs:AddLog("Nime kontroll", self.name, self.license, "Tühi nimi pole lubatud!", nil)
            end
            kickUser(src, '❌ Tühi nimi pole lubatud.', setKickReason, deferrals)
            CancelEvent()
            return
        end

        if string.match(PlayerName, "[*%%'=`\"]") then
            if Config.Logs then
                exports.nc_logs:AddLog("Nime kontroll", self.name, self.license, "Vigadega tähed!", nil)
            end
            kickUser(src, '❌ Vigadega tähed: ' .. string.match(PlayerName, "[*%%'=`\"]"), setKickReason, def)
            CancelEvent()
            return
        end

        if string.match(PlayerName, "drop") or string.match(PlayerName, "table") or string.match(PlayerName, "database") then
            if Config.Logs then
                exports.nc_logs:AddLog("Nime kontroll", self.name, self.license, "Keelatud nimi!", nil)
            end
            kickUser(src, '❌ Keelatud nimi!', setKickReason, def)
            CancelEvent()
            return
        end
       
    end

    if Config.Lang == "EN" then 

       
        def.update("📝 Name check...")
        Wait(1000)

        local PlayerName = self.name
        if not PlayerName or PlayerName == "" then
            if Config.Logs then
                exports.nc_logs:AddLog("Name Check", self.name, self.license, "Empty name was given!", nil)
            end
            kickUser(src, '❌ Empty name not allowed. Change your name or rename.', setKickReason, def)
            CancelEvent()
            return
        end

        if string.match(PlayerName, "[*%%'=`\"]") then
            if Config.Logs then
                exports.nc_logs:AddLog("Name Check", self.name, self.license, "His name had bad characters!", nil)
            end
            kickUser(src, '❌ Bad characters in name: ' .. string.match(PlayerName, "[*%%'=`\"]"), setKickReason, def)
            CancelEvent()
            return
        end

        if string.match(PlayerName, "drop") or string.match(PlayerName, "table") or string.match(PlayerName, "database") then
            if Config.Logs then
                exports.nc_logs:AddLog("Name Check", self.name, self.license, "Name not allowed!", nil)
            end
            kickUser(src, '❌ Name not allowed!', setKickReason, def)
            CancelEvent()
            return
        end
        

    end

end


exports('NameCheck', function(setKickReason, def, source)


    print("NameCheck", tonumber(source))
    local src = tonumber(source)
    local self = {
        source = src,
        name = GetPlayerName(src),
        hexid = ESXCore.GetIdentifier(src, "steam"),
        license = ESXCore.GetIdentifier(src, "license"),
    }
    def.defer()
    if Locale == "EE" then
       
        def.update("📝 Nime kontroll...")
        Wait(1000)

        local PlayerName = self.name
        if not PlayerName or PlayerName == "" then
            if Config.Logs then
                exports.nc_logs:AddLog("Nime kontroll", self.name, self.license, "Tühi nimi pole lubatud!", nil)
            end
            kickUser(src, '❌ Tühi nimi pole lubatud.', setKickReason, deferrals)
            CancelEvent()
            return
        end

        if string.match(PlayerName, "[*%%'=`\"]") then
            if Config.Logs then
                exports.nc_logs:AddLog("Nime kontroll", self.name, self.license, "Vigadega tähed!", nil)
            end
            kickUser(src, '❌ Vigadega tähed: ' .. string.match(PlayerName, "[*%%'=`\"]"), setKickReason, def)
            CancelEvent()
            return
        end

        if string.match(PlayerName, "drop") or string.match(PlayerName, "table") or string.match(PlayerName, "database") then
            if Config.Logs then
                exports.nc_logs:AddLog("Nime kontroll", self.name, self.license, "Keelatud nimi!", nil)
            end
            kickUser(src, '❌ Keelatud nimi!', setKickReason, def)
            CancelEvent()
            return
        end
       
    end

    if Config.Lang == "EN" then 

       
        def.update("📝 Name check...")
        Wait(1000)

        local PlayerName = self.name
        if not PlayerName or PlayerName == "" then
            if Config.Logs then
                exports.nc_logs:AddLog("Name Check", self.name, self.license, "Empty name was given!", nil)
            end
            kickUser(src, '❌ Empty name not allowed. Change your name or rename.', setKickReason, def)
            CancelEvent()
            return
        end

        if string.match(PlayerName, "[*%%'=`\"]") then
            if Config.Logs then
                exports.nc_logs:AddLog("Name Check", self.name, self.license, "His name had bad characters!", nil)
            end
            kickUser(src, '❌ Bad characters in name: ' .. string.match(PlayerName, "[*%%'=`\"]"), setKickReason, def)
            CancelEvent()
            return
        end

        if string.match(PlayerName, "drop") or string.match(PlayerName, "table") or string.match(PlayerName, "database") then
            if Config.Logs then
                exports.nc_logs:AddLog("Name Check", self.name, self.license, "Name not allowed!", nil)
            end
            kickUser(src, '❌ Name not allowed!', setKickReason, def)
            CancelEvent()
            return
        end
        

    end

end)


function DiscordCheck(name, setKickReason, def)
    local src = source
    local self = {
        source = src,
        name = GetPlayerName(src),
        hexid = ESXCore.GetIdentifier(src, "steam"),
        license = ESXCore.GetIdentifier(src, "license"),
    }
    def.defer()
    if Locale == "ET" then
        def.update("💻 Discordi kontroll...")
        Wait(1000)



        local Discord = NC.GetIdentifier(src, "discord")
        if not Discord or Discord:sub(1, 8) ~= "discord:" then
            if Config.Logs then
                exports.nc_logs:AddLog("Discordi kontroll", self.name, self.license, "Ei leitud DISCORDI litsentsi!", nil)
            end
            kickUser(src, '❌ Sinul peab olema discordi kasutaja!', setKickReason, def)
            CancelEvent()
            return
        end
    end

    if Locale == "EN" then

        def.update("💻 Discord Check...")
        Wait(1000)



        local Discord = NC.GetIdentifier(src, "discord")
        if not Discord or Discord:sub(1, 8) ~= "discord:" then
            if Config.Logs then
                exports.nc_logs:AddLog("Discord Check", self.name, self.license, "Didnt found any discord license!", nil)
            end
            kickUser(src, '❌ This server allows discord users only!', setKickReason, def)
            CancelEvent()
            return
        end
    end


end

function IdentifierCheck(name, setKickReason, def, source)
    local src = tonumber(source)
    local self = {
        source = src,
        name = GetPlayerName(src),
        hexid = ESXCore.GetIdentifier(src, "steam"),
        license = ESXCore.GetIdentifier(src, "license"),
    }
    def.defer()

    if Locale == "ET" then
        def.update("💻 Litsentsi Check...")
        Wait(1000)

        if Config.IdentifierType == "steam" then
            if not self.hexid or self.hexid:sub(1, 6) ~= "steam:" then
                if Config.Logs then
                    exports.nc_logs:AddLog("License Check", self.name, self.license, "Ei leitud STEAMI litsentsi!", nil)
                end
                kickUser(src, '❌ Sinul peab olema steami kasutaja. NB! Server lubab ainult steami kasutajaid.', setKickReason, deferrals)
                CancelEvent()
                return
            end
        elseif Config.IdentifierType == "license" then
            if not self.license or self.license:sub(1, 8) ~= "license:" then
                if Config.Logs then
                    exports.nc_logs:AddLog("License Check", self.name, self.license, "Ei leitud ROCKSTARI litsentsi!", nil)
                end
                kickUser(src, '❌  Sinul peab olema Rockstari kasutaja. NB! Server lubab ainult Rockstari kasutajaid.', setKickReason, deferrals)
                CancelEvent()
                return
            end
        end
    end

    if Locale == "EN" then 

        def.update("💻 License Check...")
        Wait(1000)

        if Config.IdentifierType == "steam" then
            if not self.hexid or self.hexid:sub(1, 6) ~= "steam:" then
                if Config.Logs then
                    exports.nc_logs:AddLog("License Check", self.name, self.license, "Didnt found the correct license!", nil)
                end
                kickUser(src, '❌  This server accepts only [Steam] users.', setKickReason, def)
                CancelEvent()
                return
            end
        elseif Config.IdentifierType == "license" then
            if not self.license or self.license:sub(1, 8) ~= "license:" then
                if Config.Logs then
                    exports.nc_logs:AddLog("License Check", self.name, self.license, "Didnt found Rockstar license!", nil)
                end
                kickUser(src, '❌  This server accepts only [Rockstar] users.', setKickReason, def)
                CancelEvent()
                return
            end
        end
    end

end


function BanCheck(name, setKickReason, def, source)
    local src = tonumber(source)
    self = {
        source = src,
        name = GetPlayerName(src),
        hexid = ESXCore.GetIdentifier(src, "steam"),
        license = ESXCore.GetIdentifier(src, "license"),
    }
    def.defer()
    
    if Config.Lang == "ET" then
        def.update("🔒 Keelustuse kontroll...")
        Wait(1000)

        local success, isBanned, reason = pcall(ESXCore.IsPlayerBanned, src)
        if not success then
            kickUser(src, 'Error fetching ban data.', setKickReason, def)
            if Config.Logs then
                exports.nc_logs:AddLog("Keelustuse kontroll", self.name, self.license, "Viga andmete saamisel", nil)
            end
            CancelEvent()
            return
        end

        if isBanned then
            if Config.Logs then
                exports.nc_logs:AddLog("Keelustuse kontroll", self.name, self.license, "See isik on meie serverist keelustatud!", nil)
            end
            kickUser(src, reason, setKickReason, def)
            
            CancelEvent()
            return
        end
    end


    if Locale == "EN" then 
        def.update("🔒 Ban type check...")
        Wait(1000)

        local success, isBanned, reason = pcall(ESXCore.IsPlayerBanned, src)
        if not success then
            kickUser(src, 'Error fetching ban data.', setKickReason, def)
            if Config.Logs then
                exports.nc_logs:AddLog("Ban check", self.name, self.license, "Error fetching ban data.", nil)
            end
            CancelEvent()
            return
        end

        if isBanned then
            if Config.Logs then
                exports.nc_logs:AddLog("Ban Check", self.name, self.license, "This user is banned from our server!", nil)
            end
            kickUser(src, reason, setKickReason, def)
            
            CancelEvent()
            return
        end
    end
        

end


function UserCheck(def, pSrc)
    def.defer()
    local src = source
    self = {
        source = src,
        name = GetPlayerName(pSrc),
        hexid = ESXCore.GetIdentifier(src, "steam"),
        license = ESXCore.GetIdentifier(src, "license"),
    }
    
   
    if Locale == "EE" then
        for i = 1, 2 do
            def.update('Kasutaja kontroll: ' .. i .. '/2.')
            Citizen.Wait(1000)
        end
        
        Checks.User.CreateNewUser(self.source)

        updateUserName(self.hexid, self.name)
    end

    if Locale == "EN" then 

        for i = 1, 2 do
            def.update('User account check: ' .. i .. '/2.')
            Citizen.Wait(1000)
        end
        
        Checks.User.CreateNewUser(self.source)

        updateUserName(self.hexid, self.name)
    end

end







if Config.UseMongoDB then
    
    -- ==============================
    -- Developer Check
    -- ==============================
    function IsDeveloper(def, identifier, cb)

        def.defer()
        -- Check if the user is in the developers collection

        for i = 1, 2 do
            if i == 1 then
                def.update('Mongo check: ' .. i .. '/2.')
            end

            if i == 2 then
                def.update('Arendaja oleku kontroll: ' .. i .. '/2.')

            end
            Citizen.Wait(1000)
        end
        Mongo:FindOne({
            collection = "developers",
            query = { steamhex = identifier }
        }, function(err, developer)
            if developer then
                print("User is a developer:", identifier)
                cb(true)
            else
                print("User is NOT a developer:", identifier)
                cb(false)
            end
        end)
    end

    -- ==============================
    -- Whitelist Check
    -- ==============================
    -- Check if identifier exists in 'whitelisted' collection


    function checkWhitelist(steamIdentifier, callback)

        if not steamIdentifier then
            callback(false)
            return
        end
       -- local result = Mongo:CheckOne("whitelist", { steamhex = steamIdentifier })

        Mongo:CheckOne({
            collection = "whitelist",
            query = {steamhex = steamIdentifier}
    
    
        }, function(err, result)
            print("Whitelist check for:", result)
       

            return callback(result)
        end)
         

    end

   
    function addUserToWhitelist(identifier, cb)
        local doc = {
            steamhex = identifier,
            addedAt = os.date("!%Y-%m-%dT%H:%M:%SZ") -- UTC ISO format
        }

       Mongo:FindOne({
            collection = "whitelist",
            query = { steamhex = identifier }
        }, function(err, existingUser)
            if err then
                print("Error searching developer whitelist:", err)
                return cb(false)
            end

            print("User data:", json.encode(existingUser))

            if existingUser then
                -- User found in whitelist
                print("User already in whitelist:")
                cb(true)  -- Already whitelisted, treat as success
            elseif not existingUser then
                -- User not found, insert new whitelist entry
                Mongo:InsertOne({
                    collection = "whitelist",
                    document = {
                        steamhex = identifier,
                        addedAt = os.date("!%Y-%m-%dT%H:%M:%SZ") -- ISO 8601 UTC timestamp
                    }
                }, function(err, result)
                    if err then
                        print("Failed to add user to developer list:")
                        cb(false)
                    else
                        print("User added to developer list:")
                        cb(true)
                    end
                end)
            end
        end)
    end



   function addUserToDev(identifier, cb)
        -- Check if the user is already in the whitelist
        Mongo:FindOne({
            collection = "developers",
            query = { steamhex = identifier }
        }, function(err, existingUser)
            if (err) then
                print("Error searching developer whitelist:", err)
                return cb(false)
            end

            print("User data:", json.encode(existingUser))

            if (existingUser) then
                -- User found in whitelist
                print("User already in whitelist:", json.encode(existingUser))
                cb(true)  -- Already whitelisted, treat as success
            elseif (not existingUser) then
                -- User not found, insert new whitelist entry
                Mongo:InsertOne({
                    collection = "developers",
                    document = {
                        steamhex = identifier,
                        addedAt = os.date("!%Y-%m-%dT%H:%M:%SZ") -- ISO 8601 UTC timestamp
                    }
                }, function(err, result)
                    if (err) then
                        print("Failed to add user to developer list:", identifier, err)
                        cb(false)
                    else
                        print("User added to developer list:", identifier)
                        cb(true)
                    end
                end)
            end
        end)
    end




    -- ==============================
    -- Username change check
    -- ==============================
    function updateUserName(identifier, newName)
        -- Find the user document with matching hex_id
        Mongo:FindOne({
            collection = "community_users",
            query = { hex_id = identifier }
        }, function(err, user)
            if user then
                local currentName = user.name or ""
                print("Current Name: " .. currentName)

                if currentName ~= newName then
                    Mongo:UpdateOne({
                        collection = "community_users",
                        query = { hex_id = identifier },
                        update = { name = newName  }
                    }, function(err, updateResult)
                        if updateResult then
                            print("User name updated successfully.")
                        else
                            print("Failed to update username or no document modified.")
                        end
                    end)
                else
                    print("No change in user name.")
                end
            else
                print("User not found in database.")
            end
        end)
    end

elseif not Config.UseMongoDB then

	 print("MySQL Database is enabled.")

	-- Check if a user is whitelisted
	function checkWhitelist(identifier)
		print("Whitelist check for:", identifier)
		local rowCount = MySQL.scalar.await('SELECT COUNT(1) FROM whitelisted WHERE steamhex = ?', { identifier })
		return rowCount and rowCount > 0
	end

	-- Update a user's name if it has changed
	function updateUserName(identifier, newName)
		local selectQuery = 'SELECT name FROM community_users WHERE hex_id = @hexid'
		local selectParams = { hexid = identifier }

		exports.oxmysql:execute(selectQuery, selectParams, function(result)
			if not result or #result == 0 then
				print("Failed to retrieve current username.")
				return
			end

			local currentName = result[1].name
			print("Current Name: " .. currentName)

			if currentName == newName then
				print("No change in user name.")
				return
			end

			local updateQuery = 'UPDATE community_users SET name = @newname WHERE hex_id = @hexid'
			local updateParams = {
				hexid = identifier,
				newname = newName
			}

			exports.oxmysql:execute(updateQuery, updateParams, function(updateResult)
				if not updateResult or updateResult.affectedRows == 0 then
					print("Failed to update username or no rows affected.")
				else
					print("User name updated successfully.")
				end
			end)
		end)
	end

	-- Check if a user is a developer
	function IsDeveloper(def, identifier, cb)
		print("Developer check for:", identifier)
		def.defer()

		-- Simulate some step-by-step progress
		for i = 1, 2 do
			def.update((i == 1) and 'Mongo check: 1/2.' or 'Arendaja oleku kontroll: 2/2.')
			Citizen.Wait(1000)
		end

		local rowCount = MySQL.scalar.await('SELECT COUNT(1) FROM developers WHERE steamhex = ?', { identifier })
		cb(rowCount and rowCount > 0)
	end

	-- Add a user to the developers table
	function addUserToDev(identifier, cb)
		local id = MySQL.insert.await('INSERT INTO developers (steamhex) VALUES (?)', { identifier })

		if id then
			cb(true, "Added user to Dev list")
		else
			cb(false, "Failed to add user to Dev list")
		end
	end

	-- Add a user to the whitelist table
	function addUserToWhitelist(identifier, cb)
		local id = MySQL.insert.await('INSERT INTO whitelisted (steamhex) VALUES (?)', { identifier })

		if id then
			cb(true, "Added user to Whitelist")
		else
			cb(false, "Failed to add user to Whitelist")
		end
	end


end

