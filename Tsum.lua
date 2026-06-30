-- Скрипт для поиска и разметки одежды в плейсе TSUM Beta
-- Выводит информацию об одежде в консоль Delta Executor

local printFound = true -- Поставить false, если не хотите спамить в консоль

print("======= НАЧАЛО СКАНИРОВАНИЯ ЦУМА =======")

-- Функция для проверки наличия одежды в объекте
local function checkObjectForClothes(obj)
    -- Ищем классическую одежду Roblox внутри манекена/стенда
    local shirt = obj:FindFirstChildOfClass("Shirt")
    local pants = obj:FindFirstChildOfClass("Pants")
    local shirtGraphic = obj:FindFirstChildOfClass("ShirtGraphic") -- Футболки
    
    -- Переменная для фиксации, нашли ли мы что-то
    local foundSomething = false
    local textInfo = "Объект: " .. obj.Name .. " | Путь: " .. obj:GetFullName()

    if shirt then
        textInfo = textInfo .. "\n   [Рубашка] ID шаблона: " .. tostring(shirt.ShirtTemplate)
        foundSomething = true
    end

    if pants then
        textInfo = textInfo .. "\n   [Штаны] ID шаблона: " .. tostring(pants.PantsTemplate)
        foundSomething = true
    end

    if shirtGraphic then
        textInfo = textInfo .. "\n   [Футболка/Рисунок] ID: " .. tostring(shirtGraphic.Graphic)
        foundSomething = true
    end

    -- Проверяем Layered Clothing (современная 3D одежда, если она есть на манекенах)
    for _, child in pairs(obj:GetChildren()) do
        if child:IsA("Accessory") then
            textInfo = textInfo .. "\n   [3D Одежда/Аксессуар]: " .. child.Name
            foundSomething = true
        end
    end

    if foundSomething and printFound then
        print(textInfo)
        print("---------------------------------------")
    end
end

-- Сканируем всю карту (Workspace) в поисках манекенов и вешалок
for _, desc in pairs(workspace:GetDescendants()) do
    -- Обычно манекены — это модели (Model) или папки с частями тела
    if desc:IsA("Model") then
        checkObjectForClothes(desc)
    end
end

print("======= СКАНИРОВАНИЕ ЦУМА ЗАВЕРШЕНО =======")
