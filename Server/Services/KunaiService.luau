

const ReplicatedStorage = game:GetService("ReplicatedStorage")


const FastCast = require(ReplicatedStorage.Shared.Libraries.FastCast)
const CharacterUtil = require(ReplicatedStorage.Shared.Modules.Character.CharacterUtil)


const KunaiEvents = game.ReplicatedStorage.Events.KunaiEvents
const KunaiObjects = game.ReplicatedStorage.Assets.KunaiObjects


const caster = FastCast.new()

const castBehavior = FastCast.newBehavior()
castBehavior.Acceleration = Vector3.zero
castBehavior.CosmeticBulletTemplate = KunaiObjects.Default
castBehavior.CosmeticBulletContainer = workspace.ThrownKunai


const BULLET_SPEED = 180
const BULLET_LIFETIME = 1.5


local function onThrow(player: Player, clientOrigin: CFrame)
    const character = CharacterUtil.Character(player.Character)
    assert(character)

    const origin = clientOrigin.Position
    const direction = clientOrigin.LookVector

    const params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { character }
    castBehavior.RaycastParams = params

    const activeCast = caster:Fire(origin, direction, direction * BULLET_SPEED, castBehavior)

    task.delay(BULLET_LIFETIME, function()
        if activeCast.StateInfo and activeCast.StateInfo.UpdateConnection then
            activeCast:Terminate()
        end
    end)
end


caster.LengthChanged:Connect(function(activeCast, lastPoint, direction, length, _velocity, bullet: Model)
    if not bullet then
        return
    end

    const currentPoint = lastPoint + direction * length
    bullet:PivotTo(CFrame.lookAt(currentPoint, currentPoint + direction))
end)


caster.RayHit:Connect(function(activeCast, result: RaycastResult, _velocity, bullet)
    const hitInstance = result.Instance
    const character = CharacterUtil.Character(hitInstance.Parent)

    if character then
        print('Hit Character:',character)
    end
end)

caster.CastTerminating:Connect(function(activeCast)
    const bullet = activeCast.RayInfo.CosmeticBulletObject
    if bullet then
        bullet:Destroy()
    end
end)


KunaiEvents.Throw.OnServerEvent:Connect(onThrow)


return {}