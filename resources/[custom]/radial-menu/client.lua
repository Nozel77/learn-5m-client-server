CreateThread(function()

    lib.addRadialItem({
        {
            id = 'spawn_car',
            label = 'Spawn Car',
            icon = 'car',
            onSelect = function()

                local ped = PlayerPedId()
                local coords = GetEntityCoords(ped)

                local vehicle = CreateVehicle(GetHashKey("adder"), coords.x, coords.y, coords.z, 0.0, true, false)
                SetPedIntoVehicle(ped, vehicle, -1)

            end
        },

        {
            id = 'weapon',
            label = 'Weapon',
            icon = 'gun',
            onSelect = function()

                GiveWeaponToPed(PlayerPedId(), GetHashKey("WEAPON_PISTOL"), 250, false, true)

            end
        },

        {
            id = 'tp',
            label = 'Teleport Waypoint',
            icon = 'location-arrow',
            onSelect = function()

                local waypoint = GetFirstBlipInfoId(8)

                if DoesBlipExist(waypoint) then
                    local coords = GetBlipInfoIdCoord(waypoint)
                    SetEntityCoords(PlayerPedId(), coords.x, coords.y, coords.z)
                end

            end
        }
    })

end)