RegisterCommand("tp", function()

    local waypoint = GetFirstBlipInfoId(8)

    if DoesBlipExist(waypoint) then
        local coords = GetBlipInfoIdCoord(waypoint)
        SetEntityCoords(PlayerPedId(), coords.x, coords.y, coords.z)
    else
        print("Waypoint tidak ditemukan")
    end

end)