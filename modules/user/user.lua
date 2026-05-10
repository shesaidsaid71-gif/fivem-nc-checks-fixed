User = User or {}

function User.CreateNewUser(src)
    local self = {
        source = src,
        name = GetPlayerName(src),
        hexid = Checks.Util:GetHexId(src),          
        license = Checks.Util:GetLicense(src, "license")
    }

   --[[  Citizen.Wait(1) -- optional, you can remove if not needed ]]

    Checks.DB:PlayerExistsDB(src, function(exists, err)
       --[[  if err then
            print("[ERROR] Failed to check if player exists: " .. tostring(err))
            return
        end ]]

        

        if not exists then
            Checks.DB:CreateNewUser(src, function(created, err)
                if err then
                    print("[ERROR] Failed to create new user: " .. tostring(err))
                    if Config.Logs then
                        exports.nc_logs:AddLog("Kasutaja loomine", self.name, self.license, "Viga uue kasutaja loomisel!", tostring(err))
                    end
                    return
                end

                if created then
                    print("[INFO] User created successfully for source: " .. tostring(src))
                    if Config.Logs then
                        exports.nc_logs:AddLog("Kasutaja loomine", self.name, self.license, "Kasutaja andmed on edastatud ja loodud!", nil)
                    end
                else
                    print("[ERROR] Failed to create user for source: " .. tostring(src))
                    if Config.Logs then
                        exports.nc_logs:AddLog("Kasutaja loomine", self.name, self.license, "Viga uue kasutaja loomisel!", tostring(src))
                    end
                end
            end)
        else
            print("[INFO] User already exists for source: " .. tostring(src))
            if Config.Logs then
                exports.nc_logs:AddLog("Kasutaja loomine", self.name, self.license, "Kasutaja on juba olemas!", tostring(src))
            end
        end
    end)
end
