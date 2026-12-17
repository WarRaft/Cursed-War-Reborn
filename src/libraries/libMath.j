function Angle takes real x, real y, real x1, real y1 returns real
    return bj_RADTODEG * Atan2(y1 - y, x1 - x)
endfunction 

function Chance takes real chance returns boolean
    return GetRandomReal(0., 1.) <= chance
endfunction

function GetRandomXInRect takes rect whichRect returns real
    return GetRandomReal(GetRectMinX(whichRect), GetRectMaxX(whichRect))
endfunction

function GetRandomYInRect takes rect whichRect returns real
    return GetRandomReal(GetRectMinY(whichRect), GetRectMaxY(whichRect))
endfunction

function distanceBetweenPoints takes real x, real y, real x1, real y1 returns real
    local real dx = x1 - x
    local real dy = y1 - y
    return SquareRoot(dx * dx + dy * dy)
endfunction

function getPitch takes real x1, real x2, real z1, real z2 returns real
    return 0.
endfunction

function getRandomXInRange takes real x, real range returns real
    return GetRandomReal(x - range * 0.5, x + range * 0.5)
endfunction

function polarX takes real x, real dist, real angle returns real
    return x + dist * Cos(angle * bj_DEGTORAD)
endfunction

function polarY takes real y, real dist, real angle returns real
    return y + dist * Sin(angle * bj_DEGTORAD)
endfunction
