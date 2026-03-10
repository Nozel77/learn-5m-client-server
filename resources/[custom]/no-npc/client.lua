CreateThread(function()

    while true do
        Wait(0)

        local player = PlayerId()

        -- vehicle density
        SetVehicleDensityMultiplierThisFrame(0.0)
        SetRandomVehicleDensityMultiplierThisFrame(0.0)
        SetParkedVehicleDensityMultiplierThisFrame(0.0)

        -- ped density
        SetPedDensityMultiplierThisFrame(0.0)
        SetScenarioPedDensityMultiplierThisFrame(0.0, 0.0)

        -- random events
        SetGarbageTrucks(false)
        SetRandomBoats(false)
        SetCreateRandomCops(false)
        SetCreateRandomCopsNotOnScenarios(false)
        SetCreateRandomCopsOnScenarios(false)

        -- disable wanted
        SetPlayerWantedLevel(player, 0, false)
        SetPlayerWantedLevelNow(player, false)
        SetMaxWantedLevel(0)

    end

end)


-- delete NPC ped
CreateThread(function()

    while true do
        Wait(2000)

        local handle, ped = FindFirstPed()
        local success

        repeat

            if not IsPedAPlayer(ped) then
                DeleteEntity(ped)
            end

            success, ped = FindNextPed(handle)

        until not success

        EndFindPed(handle)

    end

end)


-- delete random vehicles
CreateThread(function()

    while true do
        Wait(2000)

        local handle, vehicle = FindFirstVehicle()
        local success

        repeat

            if not IsPedAPlayer(GetPedInVehicleSeat(vehicle, -1)) then
                DeleteEntity(vehicle)
            end

            success, vehicle = FindNextVehicle(handle)

        until not success

        EndFindVehicle(handle)

    end

end)


-- disable dispatch
CreateThread(function()

    for i = 1, 15 do
        EnableDispatchService(i, false)
    end

end)