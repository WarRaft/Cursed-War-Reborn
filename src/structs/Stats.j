struct Stats
    integer id
    integer heroDeaths
    integer heroKills
    integer unitsSpawned
    integer unitsKilled
    integer unitsDead
    integer buildingsCaptured
    real damageTaken
    real damageDealed
    real healTaken
    real healDealed

    static method get takes integer id returns integer
        return LoadInteger(hash, StringHash("PlayerStats|" + I2S(id)), StringHash("PlayerStats"))
    endmethod

    static method make takes integer id returns Stats
        local Stats user = Stats.allocate()

        set user.id = id

        set user.heroDeaths = 0
        set user.heroKills = 0
        set user.unitsSpawned = 0
        set user.unitsKilled = 0
        set user.unitsDead = 0
        set user.buildingsCaptured = 0

        set user.damageTaken = 0
        set user.damageDealed = 0
        set user.healTaken = 0
        set user.healDealed = 0

        call SaveInteger(hash, StringHash("PlayerStats|" + I2S(id)), StringHash("PlayerStats"), user)
        return user
    endmethod
endstruct
