RegisterCommand("car", function(source, args)

    local model = args[1]
    if not model then return end

    local playerPed = PlayerPedId()
    local coords = GetEntityCoords(playerPed)

    local hash = GetHashKey(model)

    RequestModel(hash)
    while not HasModelLoaded(hash) do
        Wait(0)
    end

    local vehicle = CreateVehicle(hash, coords.x, coords.y, coords.z, GetEntityHeading(playerPed), true, false)

    SetPedIntoVehicle(playerPed, vehicle, -1)

end)

RegisterCommand("weapon", function(source, args)

    local weapon = args[1]
    if not weapon then return end

    GiveWeaponToPed(PlayerPedId(), GetHashKey("weapon_"..weapon), 999, false, true)
    SetPedInfiniteAmmoClip(PlayerPedId(), true)

end)

RegisterCommand("dv", function()

    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)

    if vehicle ~= 0 then
        DeleteEntity(vehicle)
    end

end)