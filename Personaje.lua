-- Función para crear una parte básica
function createPart(parent, size, position, color, shape)
    local part = Instance.new("Part")
    part.Size = size
    part.Position = position
    part.Color = color
    part.Anchored = true  -- Esto asegura que la parte no se mueva
    part.Parent = parent
    
    -- Si el shape es esfera, cambiamos su forma
    if shape == "sphere" then
        part.Shape = Enum.PartType.Ball
    elseif shape == "wedge" then
        part.Shape = Enum.PartType.Wedge
    elseif shape == "cylinder" then
        part.Shape = Enum.PartType.Cylinder
    elseif shape == "block" then
        part.Shape = Enum.PartType.Block
    end
    
    return part
end

-- Crear el modelo del personaje
local character = Instance.new("Model")  -- Creamos un modelo para el personaje
character.Name = "PersonajeGeometrico"
character.Parent = workspace  -- Lo agregamos al workspace

-- Crear la cabeza (esfera para el círculo)
local head = createPart(character, Vector3.new(4, 4, 4), Vector3.new(0, 8, 0), Color3.fromRGB(255, 204, 0), "sphere")  -- Amarillo

-- Crear el cuerpo (cubo para el cuadrado)
local body = createPart(character, Vector3.new(5, 8, 2), Vector3.new(0, 4, 0), Color3.fromRGB(0, 128, 255), "block")  -- Azul

-- Crear los brazos (cilindros)
local leftArm = createPart(character, Vector3.new(1.5, 5, 1.5), Vector3.new(-4, 4, 0), Color3.fromRGB(0, 255, 0), "cylinder")  -- Verde
local rightArm = createPart(character, Vector3.new(1.5, 5, 1.5), Vector3.new(4, 4, 0), Color3.fromRGB(0, 255, 0), "cylinder")  -- Verde

-- Crear las piernas (cilindros)
local leftLeg = createPart(character, Vector3.new(2, 6, 2), Vector3.new(-2, -2, 0), Color3.fromRGB(255, 0, 0), "cylinder")  -- Rojo
local rightLeg = createPart(character, Vector3.new(2, 6, 2), Vector3.new(2, -2, 0), Color3.fromRGB(255, 0, 0), "cylinder")  -- Rojo

-- Crear los ojos (esferas pequeñas para más detalles)
local leftEye = createPart(character, Vector3.new(1, 1, 1), Vector3.new(-1.2, 9, 1.9), Color3.fromRGB(0, 0, 0), "sphere")  -- Ojo izquierdo
local rightEye = createPart(character, Vector3.new(1, 1, 1), Vector3.new(1.2, 9, 1.9), Color3.fromRGB(0, 0, 0), "sphere")  -- Ojo derecho

-- Crear la boca (forma simple usando un cilindro pequeño)
local mouth = createPart(character, Vector3.new(2, 0.5, 0.2), Vector3.new(0, 7, 2), Color3.fromRGB(0, 0, 0), "cylinder")  -- Boca

-- Crear una nariz (forma pequeña, usando un pequeño cilindro)
local nose = createPart(character, Vector3.new(0.5, 0.5, 0.5), Vector3.new(0, 8.2, 2.5), Color3.fromRGB(255, 165, 0), "cylinder")  -- Nariz

-- Crear las cejas (usando pequeños cubos)
local leftEyebrow = createPart(character, Vector3.new(3, 0.3, 0.3), Vector3.new(-1.5, 9.5, 1.7), Color3.fromRGB(0, 0, 0), "block")  -- Cejas
local rightEyebrow = createPart(character, Vector3.new(3, 0.3, 0.3), Vector3.new(1.5, 9.5, 1.7), Color3.fromRGB(0, 0, 0), "block")  -- Cejas

-- Agregar detalles adicionales a la cabeza para expresión (por ejemplo, sonriendo)
local smileLeft = createPart(character, Vector3.new(0.5, 0.2, 0.2), Vector3.new(-0.7, 7.5, 2), Color3.fromRGB(0, 0, 0), "block")
local smileRight = createPart(character, Vector3.new(0.5, 0.2, 0.2), Vector3.new(0.7, 7.5, 2), Color3.fromRGB(0, 0, 0), "block")

-- Ajustes finales (opcional)
head.CanCollide = false
body.CanCollide = false
leftArm.CanCollide = false
rightArm.CanCollide = false
leftLeg.CanCollide = false
rightLeg.CanCollide = false
leftEye.CanCollide = false
rightEye.CanCollide = false
mouth.CanCollide = false
nose.CanCollide = false
leftEyebrow.CanCollide = false
rightEyebrow.CanCollide = false
smileLeft.CanCollide = false
smileRight.CanCollide = false

-- Se puede agregar un script de movimiento o interacción aquí
