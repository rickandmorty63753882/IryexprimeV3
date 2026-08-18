-- ============================================================
-- RickPrime — FULL SCRIPT v2 (портальная пушка + установка кликом + сворачиваемый GUI)
-- Кладите этот LocalScript в StarterPlayerScripts.
--
-- УПРАВЛЕНИЕ (теперь без кнопок в GUI):
--  • Возьми пушку RickPrime в руки (инструмент в инвентаре).
--  • ЛКМ / тап по полу, стене или потолку — ставит портал:
--      первый клик = портал A, второй клик = портал B, дальше по очереди.
--      Зайди в один — телепортируешься к другому (и наоборот).
--  • ЛКМ / тап ПО ДРУГОМУ ИГРОКУ — мгновенный телепорт к нему.
--  • RightShift или круглая кнопка справа — скрыть/показать GUI
--      (одна и та же кнопка закрывает и открывает; клавиша меняется
--      в настройке GUI_TOGGLE_KEY во второй части скрипта).
--
-- GUI используется для доп. режимов:
--  • Points   — статус порталов A/B и их удаление.
--  • Players  — портал к игроку по нику + быстрый ТП списком.
--  • Place ID — портал на другое место (другой сервер) по ID.
--
-- Портал можно поставить на любую поверхность: он сам разворачивается
-- по нормали (на полу/потолке лежит плашмя, на стене стоит).
-- Портал живёт 25 секунд, потом плавно исчезает.
-- ============================================================
local Players          = game:GetService("Players")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService")
local TeleportService   = game:GetService("TeleportService")
local UserInputService  = game:GetService("UserInputService")

local player = Players.LocalPlayer

local function findEnum(enumType, value)
	for _, item in ipairs(enumType:GetEnumItems()) do
		if item.Value == value then return item end
	end
	return nil
end

-- ============================================================
-- ЧАСТЬ 1: СБОРКА МОДЕЛИ (как в исходном генераторе, без изменений)
-- ============================================================

local i0 = Instance.new("Tool")
local i1 = Instance.new("Part")
local i2 = Instance.new("Weld")
local i3 = Instance.new("Part")
local i4 = Instance.new("Weld")
local i5 = Instance.new("Part")
local i6 = Instance.new("WeldConstraint")
local i7 = Instance.new("Weld")
local i8 = Instance.new("Part")
local i9 = Instance.new("Weld")
local i10 = Instance.new("Part")
local i11 = Instance.new("Weld")
local i12 = Instance.new("Part")
local i13 = Instance.new("Weld")
local i14 = Instance.new("Part")
local i15 = Instance.new("Weld")
local i16 = Instance.new("Part")
local i17 = Instance.new("ParticleEmitter")
local i18 = Instance.new("Part")
local i19 = Instance.new("Weld")
local i20 = Instance.new("Part")
local i21 = Instance.new("Weld")
local i22 = Instance.new("Part")
local i23 = Instance.new("Weld")
local i24 = Instance.new("Part")
local i25 = Instance.new("Weld")
local i26 = Instance.new("Part")
local i27 = Instance.new("Weld")
local i28 = Instance.new("Part")
local i29 = Instance.new("Weld")
local i30 = Instance.new("Part")
local i31 = Instance.new("Weld")
local i32 = Instance.new("Part")
local i33 = Instance.new("Weld")
local i34 = Instance.new("Part")
local i35 = Instance.new("Weld")
local i36 = Instance.new("Part")
local i37 = Instance.new("Weld")
local i38 = Instance.new("Part")
local i39 = Instance.new("Weld")
local i40 = Instance.new("Part")
local i41 = Instance.new("Weld")
local i42 = Instance.new("Part")
local i43 = Instance.new("Weld")
local i44 = Instance.new("Part")
local i45 = Instance.new("Weld")
local i46 = Instance.new("Part")
local i47 = Instance.new("Weld")
local i48 = Instance.new("Part")
local i49 = Instance.new("Weld")
local i50 = Instance.new("Part")
local i51 = Instance.new("Weld")
local i52 = Instance.new("Part")
local i53 = Instance.new("Weld")
local i54 = Instance.new("Part")
local i55 = Instance.new("Weld")
local i56 = Instance.new("Part")
local i57 = Instance.new("Weld")
local i58 = Instance.new("Part")
local i59 = Instance.new("Weld")
local i60 = Instance.new("Part")
local i61 = Instance.new("Weld")
local i62 = Instance.new("Part")
local i63 = Instance.new("Weld")
local i64 = Instance.new("Part")
local i65 = Instance.new("Weld")
local i66 = Instance.new("Part")
local i67 = Instance.new("Weld")
local i68 = Instance.new("Part")
local i69 = Instance.new("Weld")
local i70 = Instance.new("Part")
local i71 = Instance.new("Weld")
local i72 = Instance.new("Part")
local i73 = Instance.new("Weld")
local i74 = Instance.new("Part")
local i75 = Instance.new("Weld")
local i76 = Instance.new("Part")
local i77 = Instance.new("Weld")
local i78 = Instance.new("Part")
local i79 = Instance.new("Weld")
local i80 = Instance.new("Part")
local i81 = Instance.new("Weld")
local i82 = Instance.new("Part")
local i83 = Instance.new("Weld")
local i84 = Instance.new("Part")
local i85 = Instance.new("Weld")
local i86 = Instance.new("Part")
local i87 = Instance.new("Weld")
local i88 = Instance.new("Part")
local i89 = Instance.new("Weld")
local i90 = Instance.new("Part")
local i91 = Instance.new("Weld")
local i92 = Instance.new("Part")
local i93 = Instance.new("Weld")
local i94 = Instance.new("Part")
local i95 = Instance.new("Weld")
local i96 = Instance.new("Part")
local i97 = Instance.new("Weld")
local i98 = Instance.new("Part")
local i99 = Instance.new("Weld")
local i100 = Instance.new("Part")
local i101 = Instance.new("Weld")
local i102 = Instance.new("Part")
local i103 = Instance.new("Weld")
local i104 = Instance.new("Part")
local i105 = Instance.new("Weld")
local i106 = Instance.new("Part")
local i107 = Instance.new("Weld")
local i108 = Instance.new("Part")
local i109 = Instance.new("Weld")
local i110 = Instance.new("Part")
local i111 = Instance.new("Weld")
local i112 = Instance.new("Part")
local i113 = Instance.new("Weld")
local i114 = Instance.new("Part")
local i115 = Instance.new("Weld")
local i116 = Instance.new("Part")
local i117 = Instance.new("Weld")
local i118 = Instance.new("Part")
local i119 = Instance.new("Weld")
local i120 = Instance.new("Part")
local i121 = Instance.new("Weld")
local i122 = Instance.new("Part")
local i123 = Instance.new("Weld")
local i124 = Instance.new("Part")
local i125 = Instance.new("Weld")
local i126 = Instance.new("Part")
local i127 = Instance.new("Weld")
local i128 = Instance.new("Part")
local i129 = Instance.new("Weld")
local i130 = Instance.new("Part")
local i131 = Instance.new("Weld")

i0.Name = "RickPrime"
i0.Grip = CFrame.new(0, 0, 0)
i0.CanBeDropped = true
i0.RequiresHandle = true
i0.Enabled = true
i1.Name = "Handle"
i1.Size = Vector3.new(0.25, 1, 0.25)
i1.CFrame = CFrame.new(-15.3764, 3.35, 79.4981, 1, 2.35806e-07, 1.41035e-07, -1.7602e-07, 1, 2.11596e-06, -8.9407e-08, -1.60933e-06, 1)
i1.Color = Color3.fromRGB(163, 162, 165)
i1.Material = findEnum(Enum.Material, 256) or Enum.Material.Plastic
i1.Transparency = 1
i1.Anchored = false
i2.Name = "Light_Weld"
i2.C0 = CFrame.new(20.474, -52.571, -43.9237, 1, -0, 0, 0, 0.656635, 0.754208, -0, -0.754208, 0.656635)
i2.C1 = CFrame.new(-20.4741, 51.3524, 45.234, -1, 0, 0, 0, 0.632549, -0.77452, -0, -0.77452, -0.63255)
i3.Name = "Part"
i3.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i3.CFrame = CFrame.new(-14.9539, 3.42703, 78.2799, -0.34201, -1.99092e-06, 0.939698, 0.93954, 0.0182231, 0.341953, -0.0171253, 0.999834, -0.00623048)
i3.Color = Color3.fromRGB(89, 34, 89)
i3.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i3.Anchored = false
i4.Name = "Part_Weld"
i4.C0 = CFrame.new(-55.5915, -43.6577, 1.1053, -0.34201, 0.62985, 0.697365, -2.23517e-06, -0.742118, 0.670269, 0.939696, 0.229237, 0.253813)
i4.C1 = CFrame.new(-33.6478, 59.7172, -20.4667, 7.55787e-05, 0.883691, 0.468071, -4.54485e-05, 0.468071, -0.883691, -1, 4.54485e-05, 7.55787e-05)
i5.Name = "Light"
i5.Size = Vector3.new(0.001, 0.001, 0.001)
i5.CFrame = CFrame.new(-15.3765, 4.03198, 78.5547, -1, -1.78814e-07, -2.08616e-07, 1.7602e-07, -0.168797, -0.985651, 8.9407e-08, -0.985651, 0.168797)
i5.Color = Color3.fromRGB(0, 255, 0)
i5.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i5.Transparency = 1
i5.Anchored = false
i5.CanCollide = false
i6.Name = "WeldConstraint"
i7.Name = "Part_Weld"
i7.C0 = CFrame.new(-20.4741, 51.3524, 45.234, -1, 0, 0, 0, 0.632549, -0.77452, -0, -0.77452, -0.63255)
i7.C1 = CFrame.new(-48.8335, -52.1593, -1.49892, -0.388677, -0.683765, 0.617572, 8.22544e-06, 0.67027, 0.742117, -0.921374, 0.288449, -0.260513)
i8.Name = "Part"
i8.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i8.CFrame = CFrame.new(-15.3673, 3.28071, 78.2231, 2.71255e-05, 1.25288e-05, -1, 0.0182352, 0.999834, 1.2088e-05, 0.999833, -0.0182356, 2.66553e-05)
i8.Color = Color3.fromRGB(0, 255, 0)
i8.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i8.Anchored = false
i9.Name = "Part_Weld"
i9.C0 = CFrame.new(-43.5983, -51.7151, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i9.C1 = CFrame.new(-1.19353, 43.6577, 55.4768, -0.939687, -0.229269, -0.253817, -2.63527e-05, 0.742129, -0.670257, 0.342034, -0.629825, -0.697375)
i10.Name = "Part"
i10.Size = Vector3.new(0.175169, 0.0390543, 0.0781086)
i10.CFrame = CFrame.new(-15.3638, 3.63029, 79.2239, 7.59959e-05, -4.58881e-05, -1, 0.933285, -0.359136, 8.65459e-05, -0.359137, -0.933285, 1.53086e-05)
i10.Color = Color3.fromRGB(17, 17, 17)
i10.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i10.Anchored = false
i11.Name = "Part_Weld"
i11.C0 = CFrame.new(-33.6478, 59.7172, -20.4667, 7.55787e-05, 0.883691, 0.468071, -4.54485e-05, 0.468071, -0.883691, -1, 4.54485e-05, 7.55787e-05)
i11.C1 = CFrame.new(-64.9937, -22.6207, -20.4667, -2.09808e-05, -0.307622, 0.951509, -3.30806e-06, 0.951509, 0.307622, -1, 3.30806e-06, -2.09808e-05)
i12.Name = "Part"
i12.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i12.CFrame = CFrame.new(-14.9977, 3.28782, 78.2838, -0.939689, -2.65913e-05, 0.342034, -0.341978, -0.0182068, -0.939532, 0.00625223, -0.999834, 0.0171001)
i12.Color = Color3.fromRGB(89, 34, 89)
i12.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i12.Anchored = false
i13.Name = "Part_Weld"
i13.C0 = CFrame.new(-1.19353, 43.6577, 55.4768, -0.939687, -0.229269, -0.253817, -2.63527e-05, 0.742129, -0.670257, 0.342034, -0.629825, -0.697375)
i13.C1 = CFrame.new(-55.5915, -43.6577, 1.1053, -0.34201, 0.62985, 0.697365, -2.23517e-06, -0.742118, 0.670269, 0.939696, 0.229237, 0.253813)
i14.Name = "Part"
i14.Size = Vector3.new(0.214799, 0.13669, 0.234326)
i14.CFrame = CFrame.new(-15.3705, 3.6736, 79.5969, -2.05342e-05, -2.92257e-06, -1, 0.515641, 0.856804, -1.39645e-05, 0.856804, -0.515642, -1.62364e-05)
i14.Color = Color3.fromRGB(202, 203, 209)
i14.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i14.Anchored = false
i15.Name = "papa_Weld"
i15.C0 = CFrame.new(-64.9937, -22.6207, -20.4667, -2.09808e-05, -0.307622, 0.951509, -3.30806e-06, 0.951509, 0.307622, -1, 3.30806e-06, -2.09808e-05)
i15.C1 = CFrame.new(-43.936, -52.4474, -20.4814, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i16.Name = "papa"
i16.Size = Vector3.new(0.185508, 0.185508, 0.185508)
i16.CFrame = CFrame.new(-15.3819, 4.019, 78.5474, 2.70768e-05, 1.25067e-05, -1, 0.0182351, 0.999834, 1.21156e-05, 0.999833, -0.0182358, 2.6699e-05)
i16.Color = Color3.fromRGB(0, 255, 0)
i16.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i16.Anchored = false
i17.Name = "ParticleEmitter"
i17.Enabled = true
i17.Rate = 40
i17.Brightness = 1
i17.LightEmission = 1
i17.LightInfluence = 0
i17.Drag = 0
i17.ZOffset = 0
i17.TimeScale = 1
i17.Texture = "http://www.roblox.com/asset/?id=243098098"
i17.Color = ColorSequence.new(Color3.fromRGB(0, 255, 0))
i17.Size = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 0.15),
	NumberSequenceKeypoint.new(1, 0)
})
i17.Lifetime = NumberRange.new(0.3, 0.6)
i18.Name = "Part"
i18.Size = Vector3.new(0.507235, 0.117163, 0.234326)
i18.CFrame = CFrame.new(-15.2634, 3.73913, 79.0278, -0.388677, 8.47187e-06, -0.921374, 0.0167953, 0.999834, -0.0070759, 0.921221, -0.018225, -0.388612)
i18.Color = Color3.fromRGB(202, 203, 209)
i18.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i18.Anchored = false
i19.Name = "Part_Weld"
i19.C0 = CFrame.new(-48.8335, -52.1593, -1.49892, -0.388677, -0.683765, 0.617572, 8.22544e-06, 0.67027, 0.742117, -0.921374, 0.288449, -0.260513)
i19.C1 = CFrame.new(-43.5894, -52.213, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i20.Name = "Part"
i20.Size = Vector3.new(0.0195272, 0.00976358, 0.624869)
i20.CFrame = CFrame.new(-15.3673, 3.77837, 78.2051, 2.69918e-05, 1.21853e-05, -1, 0.0182355, 0.999833, 1.26048e-05, 0.999833, -0.0182355, 2.6798e-05)
i20.Color = Color3.fromRGB(202, 203, 209)
i20.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i20.Anchored = false
i21.Name = "Part_Weld"
i21.C0 = CFrame.new(-43.5894, -52.213, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i21.C1 = CFrame.new(-43.5894, -51.9055, -20.1592, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i22.Name = "Part"
i22.Size = Vector3.new(0.0195272, 0.605342, 0.00976358)
i22.CFrame = CFrame.new(-15.0597, 3.47088, 78.2107, 2.6997e-05, 1.21734e-05, -1, 0.0182355, 0.999834, 1.26166e-05, 0.999834, -0.0182355, 2.67925e-05)
i22.Color = Color3.fromRGB(202, 203, 209)
i22.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i22.Anchored = false
i23.Name = "Part_Weld"
i23.C0 = CFrame.new(-43.5894, -51.9055, -20.1592, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i23.C1 = CFrame.new(-43.5894, -51.9055, -20.7743, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i24.Name = "Part"
i24.Size = Vector3.new(0.0195272, 0.605342, 0.00976358)
i24.CFrame = CFrame.new(-15.6749, 3.47088, 78.2107, 2.70023e-05, 1.21615e-05, -1, 0.0182355, 0.999834, 1.26284e-05, 0.999834, -0.0182355, 2.6787e-05)
i24.Color = Color3.fromRGB(202, 203, 209)
i24.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i24.Anchored = false
i25.Name = "Part_Weld"
i25.C0 = CFrame.new(-43.5894, -51.9055, -20.7743, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i25.C1 = CFrame.new(-43.9116, -51.9055, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i26.Name = "Part"
i26.Size = Vector3.new(0.624869, 0.624869, 0.624869)
i26.CFrame = CFrame.new(-15.3673, 3.47675, 78.5328, 2.70076e-05, 1.21497e-05, -1, 0.0182355, 0.999834, 1.26401e-05, 0.999834, -0.0182355, 2.67815e-05)
i26.Color = Color3.fromRGB(202, 203, 209)
i26.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i26.Anchored = false
i27.Name = "Part_Weld"
i27.C0 = CFrame.new(-43.9116, -51.9055, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i27.C1 = CFrame.new(-43.5894, -51.5979, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i28.Name = "Part"
i28.Size = Vector3.new(0.0195272, 0.00976358, 0.624869)
i28.CFrame = CFrame.new(-15.3673, 3.16337, 78.2163, 2.70023e-05, 1.21615e-05, -1, 0.0182355, 0.999834, 1.26284e-05, 0.999834, -0.0182355, 2.6787e-05)
i28.Color = Color3.fromRGB(202, 203, 209)
i28.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i28.Anchored = false
i29.Name = "Part_Weld"
i29.C0 = CFrame.new(-43.5894, -51.5979, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i29.C1 = CFrame.new(-44.5755, -52.1593, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i30.Name = "Part"
i30.Size = Vector3.new(0.702978, 0.117163, 0.234326)
i30.CFrame = CFrame.new(-15.3673, 3.74266, 79.192, 2.6997e-05, 1.21734e-05, -1, 0.0182355, 0.999834, 1.26166e-05, 0.999834, -0.0182355, 2.67925e-05)
i30.Color = Color3.fromRGB(202, 203, 209)
i30.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i30.Anchored = false
i31.Name = "Part_Weld"
i31.C0 = CFrame.new(-44.5755, -52.1593, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i31.C1 = CFrame.new(52.2277, -43.9116, -20.4667, -3.33786e-05, -0.670282, -0.742106, 1.27852e-05, -0.742107, 0.670282, -1, 1.27852e-05, 3.3021e-05)
i32.Name = "Part"
i32.Size = Vector3.new(0.0195272, 0.390543, 0.390543)
i32.CFrame = CFrame.new(-15.3668, 3.79955, 78.5264, -3.36132e-05, 1.28953e-05, -1, -0.999834, 0.0182409, 3.34776e-05, 0.018241, 0.999834, 1.21732e-05)
i32.Color = Color3.fromRGB(202, 203, 209)
i32.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i32.Anchored = false
i33.Name = "Part_Weld"
i33.C0 = CFrame.new(52.2277, -43.9116, -20.4667, -3.33786e-05, -0.670282, -0.742106, 1.27852e-05, -0.742107, 0.670282, -1, 1.27852e-05, 3.3021e-05)
i33.C1 = CFrame.new(52.3937, -43.9116, -20.4667, -3.33786e-05, -0.670282, -0.742106, 1.27852e-05, -0.742107, 0.670282, -1, 1.27852e-05, 3.3021e-05)
i34.Name = "Part"
i34.Size = Vector3.new(0.312435, 0.312435, 0.312435)
i34.CFrame = CFrame.new(-15.3668, 3.96552, 78.5234, -3.3917e-05, 1.30351e-05, -1, -0.999834, 0.0182408, 3.31712e-05, 0.0182411, 0.999834, 1.2039e-05)
i34.Color = Color3.fromRGB(0, 255, 0)
i34.Material = findEnum(Enum.Material, 1568) or Enum.Material.Plastic
i34.Transparency = 0.25
i34.Anchored = false
i35.Name = "Part_Weld"
i35.C0 = CFrame.new(52.3937, -43.9116, -20.4667, -3.33786e-05, -0.670282, -0.742106, 1.27852e-05, -0.742107, 0.670282, -1, 1.27852e-05, 3.3021e-05)
i35.C1 = CFrame.new(-43.9116, -52.5499, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i36.Name = "Part"
i36.Size = Vector3.new(0.312435, 0.312435, 0.312435)
i36.CFrame = CFrame.new(-15.3673, 4.12105, 78.5211, 2.72714e-05, 1.2793e-05, -1, 0.0182353, 0.999834, 1.19921e-05, 0.999835, -0.0182358, 2.65296e-05)
i36.Color = Color3.fromRGB(0, 255, 0)
i36.Material = findEnum(Enum.Material, 1568) or Enum.Material.Plastic
i36.Transparency = 0.25
i36.Anchored = false
i37.Name = "Part_Weld"
i37.C0 = CFrame.new(-43.9116, -52.5499, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i37.C1 = CFrame.new(-59.9601, -33.2924, -20.4667, 5.25713e-05, -0.468093, 0.883679, 1.30534e-05, 0.883679, 0.468093, -1, -1.30534e-05, 5.25713e-05)
i38.Name = "Part"
i38.Size = Vector3.new(0.234326, 0.820141, 0.234326)
i38.CFrame = CFrame.new(-15.3655, 3.38355, 79.5801, 5.32247e-05, 1.37245e-05, -1, 0.359113, 0.933294, 3.06317e-05, 0.933295, -0.359114, 4.42354e-05)
i38.Color = Color3.fromRGB(202, 203, 209)
i38.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i38.Anchored = false
i39.Name = "Part_Weld"
i39.C0 = CFrame.new(-59.9601, -33.2924, -20.4667, 5.25713e-05, -0.468093, 0.883679, 1.30534e-05, 0.883679, 0.468093, -1, -1.30534e-05, 5.25713e-05)
i39.C1 = CFrame.new(-59.8234, -33.5462, -20.4667, 5.25713e-05, -0.468093, 0.883679, 1.30534e-05, 0.883679, 0.468093, -1, -1.30534e-05, 5.25713e-05)
i40.Name = "Part"
i40.Size = Vector3.new(0.0390543, 0.312435, 0.234326)
i40.CFrame = CFrame.new(-15.3655, 3.57137, 79.3613, 5.32296e-05, 1.37047e-05, -1, 0.359113, 0.933294, 3.06484e-05, 0.933295, -0.359114, 4.42237e-05)
i40.Color = Color3.fromRGB(202, 203, 209)
i40.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i40.Anchored = false
i41.Name = "Part_Weld"
i41.C0 = CFrame.new(-59.8234, -33.5462, -20.4667, 5.25713e-05, -0.468093, 0.883679, 1.30534e-05, 0.883679, 0.468093, -1, -1.30534e-05, 5.25713e-05)
i41.C1 = CFrame.new(-32.9245, 52.1593, 36.2156, 0.388677, -0.683765, 0.617572, 8.22544e-06, -0.67027, -0.742117, 0.921374, 0.288449, -0.260513)
i42.Name = "Part"
i42.Size = Vector3.new(0.507235, 0.117163, 0.234326)
i42.CFrame = CFrame.new(-15.4739, 3.73881, 79.0285, 0.388677, 7.40518e-06, 0.921375, 0.0167951, -0.999834, -0.00707554, 0.921222, 0.0182254, -0.388612)
i42.Color = Color3.fromRGB(202, 203, 209)
i42.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i42.Anchored = false
i43.Name = "Part_Weld"
i43.C0 = CFrame.new(-32.9245, 52.1593, 36.2156, 0.388677, -0.683765, 0.617572, 8.22544e-06, -0.67027, -0.742117, 0.921374, 0.288449, -0.260513)
i43.C1 = CFrame.new(-33.3761, 59.5599, -20.4667, 7.55787e-05, 0.883691, 0.468071, -4.54485e-05, 0.468071, -0.883691, -1, 4.54485e-05, 7.55787e-05)
i44.Name = "Part"
i44.Size = Vector3.new(0.0390543, 0.715475, 0.234326)
i44.CFrame = CFrame.new(-15.3638, 3.32026, 79.1746, 7.62194e-05, -4.61042e-05, -1, 0.933286, -0.359136, 8.64253e-05, -0.359137, -0.933286, 1.51694e-05)
i44.Color = Color3.fromRGB(202, 203, 209)
i44.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i44.Anchored = false
i45.Name = "Part_Weld"
i45.C0 = CFrame.new(-33.3761, 59.5599, -20.4667, 7.55787e-05, 0.883691, 0.468071, -4.54485e-05, 0.468071, -0.883691, -1, 4.54485e-05, 7.55787e-05)
i45.C1 = CFrame.new(-43.8481, -52.2912, -20.413, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i46.Name = "Part"
i46.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i46.CFrame = CFrame.new(-15.3136, 3.86119, 78.4623, 2.72024e-05, 1.27919e-05, -1, 0.0182351, 0.999834, 1.19938e-05, 0.999835, -0.0182359, 2.65608e-05)
i46.Color = Color3.fromRGB(0, 255, 0)
i46.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i46.Anchored = false
i47.Name = "Part_Weld"
i47.C0 = CFrame.new(-43.8481, -52.2912, -20.413, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i47.C1 = CFrame.new(-43.5984, -52.1056, -20.2715, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i48.Name = "Part"
i48.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i48.CFrame = CFrame.new(-15.172, 3.67116, 78.216, 2.71972e-05, 1.28038e-05, -1, 0.0182351, 0.999834, 1.1982e-05, 0.999835, -0.0182359, 2.65663e-05)
i48.Color = Color3.fromRGB(0, 255, 0)
i48.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i48.Anchored = false
i49.Name = "Part_Weld"
i49.C0 = CFrame.new(-43.5984, -52.1056, -20.2715, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i49.C1 = CFrame.new(-43.4935, 52.9648, -20.4667, -5.40018e-05, 0.788944, 0.614466, 2.63751e-05, 0.614466, -0.788944, -1, -2.63751e-05, -5.40018e-05)
i50.Name = "Part"
i50.Size = Vector3.new(0.175169, 0.0390543, 0.0781086)
i50.CFrame = CFrame.new(-15.3728, 3.61121, 79.2271, -5.32039e-05, 2.59194e-05, -1, 0.981483, -0.191549, -5.85044e-05, -0.19155, -0.981484, -1.56601e-05)
i50.Color = Color3.fromRGB(17, 17, 17)
i50.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i50.Anchored = false
i51.Name = "Part_Weld"
i51.C0 = CFrame.new(-43.4935, 52.9648, -20.4667, -5.40018e-05, 0.788944, 0.614466, 2.63751e-05, 0.614466, -0.788944, -1, -2.63751e-05, -5.40018e-05)
i51.C1 = CFrame.new(-43.5983, -51.7151, -20.662, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i52.Name = "Part"
i52.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i52.CFrame = CFrame.new(-15.5625, 3.28068, 78.2231, 2.72162e-05, 1.28087e-05, -1, 0.0182351, 0.999834, 1.19768e-05, 0.999834, -0.0182359, 2.65474e-05)
i52.Color = Color3.fromRGB(0, 255, 0)
i52.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i52.Anchored = false
i53.Name = "Part_Weld"
i53.C0 = CFrame.new(-43.5983, -51.7151, -20.662, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i53.C1 = CFrame.new(-20.1445, -43.9702, -51.9152, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i54.Name = "Part"
i54.Size = Vector3.new(0.0195272, 0.351489, 0.351489)
i54.CFrame = CFrame.new(-15.0469, 3.48827, 78.5895, -1, 3.29263e-07, 8.69786e-07, -4.6217e-07, 0.0182573, 0.999834, -1.11955e-07, 0.999834, -0.0182582)
i54.Color = Color3.fromRGB(91, 93, 105)
i54.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i54.Anchored = false
i55.Name = "Part_Weld"
i55.C0 = CFrame.new(-20.1445, -43.9702, -51.9152, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i55.C1 = CFrame.new(-36.6389, -43.6577, -41.9085, -0.939687, 0.229269, 0.253817, -2.63527e-05, -0.742129, 0.670257, 0.342034, 0.629825, 0.697375)
i56.Name = "Part"
i56.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i56.CFrame = CFrame.new(-14.9984, 3.47782, 78.2793, -0.939688, -2.60235e-05, 0.342035, 0.341977, 0.0182067, 0.939532, -0.00625243, 0.999835, -0.0171003)
i56.Color = Color3.fromRGB(89, 34, 89)
i56.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i56.Anchored = false
i57.Name = "Part_Weld"
i57.C0 = CFrame.new(-36.6389, -43.6577, -41.9085, -0.939687, 0.229269, 0.253817, -2.63527e-05, -0.742129, 0.670257, 0.342034, 0.629825, 0.697375)
i57.C1 = CFrame.new(-43.897, -52.5597, -20.3642, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i58.Name = "Part"
i58.Size = Vector3.new(0.0585815, 0.0585815, 0.0585815)
i58.CFrame = CFrame.new(-15.2647, 4.13052, 78.5063, 2.7207e-05, 1.28448e-05, -1, 0.0182352, 0.999834, 1.19805e-05, 0.999834, -0.0182359, 2.6559e-05)
i58.Color = Color3.fromRGB(0, 255, 0)
i58.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i58.Anchored = false
i59.Name = "Part_Weld"
i59.C0 = CFrame.new(-43.897, -52.5597, -20.3642, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i59.C1 = CFrame.new(-43.5983, -51.9104, -20.662, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i60.Name = "Part"
i60.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i60.CFrame = CFrame.new(-15.5625, 3.4759, 78.2195, 2.72017e-05, 1.28567e-05, -1, 0.0182352, 0.999834, 1.19688e-05, 0.999834, -0.0182359, 2.65645e-05)
i60.Color = Color3.fromRGB(0, 255, 0)
i60.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i60.Anchored = false
i61.Name = "Part_Weld"
i61.C0 = CFrame.new(-43.5983, -51.9104, -20.662, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i61.C1 = CFrame.new(-43.5983, -51.9104, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i62.Name = "Part"
i62.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i62.CFrame = CFrame.new(-15.3673, 3.4759, 78.2195, 2.71964e-05, 1.28685e-05, -1, 0.0182352, 0.999834, 1.1957e-05, 0.999834, -0.0182359, 2.657e-05)
i62.Color = Color3.fromRGB(0, 255, 0)
i62.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i62.Anchored = false
i63.Name = "Part_Weld"
i63.C0 = CFrame.new(-43.5983, -51.9104, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i63.C1 = CFrame.new(-43.5984, -52.1056, -20.662, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i64.Name = "Part"
i64.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i64.CFrame = CFrame.new(-15.5625, 3.67115, 78.216, 2.71912e-05, 1.28804e-05, -1, 0.0182352, 0.999833, 1.19452e-05, 0.999834, -0.0182359, 2.65755e-05)
i64.Color = Color3.fromRGB(0, 255, 0)
i64.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i64.Anchored = false
i65.Name = "Part_Weld"
i65.C0 = CFrame.new(-43.5984, -52.1056, -20.662, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i65.C1 = CFrame.new(-43.936, -52.628, -20.4912, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i66.Name = "Part"
i66.Size = Vector3.new(0.0976358, 0.0976358, 0.0976358)
i66.CFrame = CFrame.new(-15.3917, 4.19955, 78.544, 2.71859e-05, 1.28923e-05, -1, 0.0182352, 0.999833, 1.19334e-05, 0.999834, -0.0182359, 2.6581e-05)
i66.Color = Color3.fromRGB(0, 255, 0)
i66.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i66.Anchored = false
i67.Name = "Part_Weld"
i67.C0 = CFrame.new(-43.936, -52.628, -20.4912, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i67.C1 = CFrame.new(-68.4821, 0.748541, -20.4667, 3.52859e-05, 0.0363732, 0.999338, -6.42613e-07, 0.999338, -0.0363732, -1, 6.42613e-07, 3.52859e-05)
i68.Name = "Part"
i68.Size = Vector3.new(0.127236, 0.0390543, 0.0781086)
i68.CFrame = CFrame.new(-15.3666, 3.56006, 79.2163, 3.62084e-05, -2.58665e-07, -1, 0.777594, 0.628767, 2.65294e-05, 0.628766, -0.777594, 2.26069e-05)
i68.Color = Color3.fromRGB(17, 17, 17)
i68.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i68.Anchored = false
i69.Name = "Part_Weld"
i69.C0 = CFrame.new(-68.4821, 0.748541, -20.4667, 3.52859e-05, 0.0363732, 0.999338, -6.42613e-07, 0.999338, -0.0363732, -1, 6.42613e-07, 3.52859e-05)
i69.C1 = CFrame.new(-67.3167, 12.6288, -20.4667, 8.10623e-06, 0.209414, 0.977827, -8.64267e-07, 0.977827, -0.209414, -1, 8.64267e-07, 8.10623e-06)
i70.Name = "Part"
i70.Size = Vector3.new(0.127236, 0.0390543, 0.0781086)
i70.CFrame = CFrame.new(-15.3685, 3.56678, 79.215, 9.08112e-06, -6.47712e-07, -1, 0.874994, 0.484133, 6.17666e-06, 0.484133, -0.874995, 4.59162e-06)
i70.Color = Color3.fromRGB(17, 17, 17)
i70.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i70.Anchored = false
i71.Name = "Part_Weld"
i71.C0 = CFrame.new(-67.3167, 12.6288, -20.4667, 8.10623e-06, 0.209414, 0.977827, -8.64267e-07, 0.977827, -0.209414, -1, 8.64267e-07, 8.10623e-06)
i71.C1 = CFrame.new(-45.1174, -52.1496, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i72.Name = "Part"
i72.Size = Vector3.new(0.0292907, 0.0781086, 0.0976358)
i72.CFrame = CFrame.new(-15.3672, 3.74277, 79.734, 2.71912e-05, 1.28963e-05, -1, 0.0182351, 0.999833, 1.19293e-05, 0.999834, -0.0182358, 2.65757e-05)
i72.Color = Color3.fromRGB(255, 0, 0)
i72.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i72.Anchored = false
i73.Name = "Part_Weld"
i73.C0 = CFrame.new(-45.1174, -52.1496, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i73.C1 = CFrame.new(-43.5983, -51.7151, -20.2715, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i74.Name = "Part"
i74.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i74.CFrame = CFrame.new(-15.172, 3.28065, 78.2231, 2.71859e-05, 1.29082e-05, -1, 0.0182351, 0.999833, 1.19176e-05, 0.999834, -0.0182358, 2.65812e-05)
i74.Color = Color3.fromRGB(0, 255, 0)
i74.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i74.Anchored = false
i75.Name = "Part_Weld"
i75.C0 = CFrame.new(-43.5983, -51.7151, -20.2715, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i75.C1 = CFrame.new(-59.6741, -33.5744, -20.4667, 5.25713e-05, -0.468093, 0.883679, 1.30534e-05, 0.883679, 0.468093, -1, -1.30534e-05, 5.25713e-05)
i76.Name = "Part"
i76.Size = Vector3.new(0.127236, 0.0390543, 0.0781086)
i76.CFrame = CFrame.new(-15.3655, 3.54402, 79.2119, 5.31838e-05, 1.3862e-05, -1, 0.359113, 0.933294, 3.0557e-05, 0.933294, -0.359114, 4.4287e-05)
i76.Color = Color3.fromRGB(17, 17, 17)
i76.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i76.Anchored = false
i77.Name = "Part_Weld"
i77.C0 = CFrame.new(-59.6741, -33.5744, -20.4667, 5.25713e-05, -0.468093, 0.883679, 1.30534e-05, 0.883679, 0.468093, -1, -1.30534e-05, 5.25713e-05)
i77.C1 = CFrame.new(-44.6425, -51.9365, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i78.Name = "Part"
i78.Size = Vector3.new(0.234326, 0.0390543, 0.0781086)
i78.CFrame = CFrame.new(-15.3672, 3.52105, 79.263, 2.71921e-05, 1.29031e-05, -1, 0.0182351, 0.999833, 1.19225e-05, 0.999834, -0.0182358, 2.6575e-05)
i78.Color = Color3.fromRGB(17, 17, 17)
i78.Material = findEnum(Enum.Material, 256) or Enum.Material.Plastic
i78.Anchored = false
i79.Name = "Part_Weld"
i79.C0 = CFrame.new(-44.6425, -51.9365, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i79.C1 = CFrame.new(-20.1445, -43.6577, -52.1105, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i80.Name = "Part"
i80.Size = Vector3.new(0.0195272, 0.117163, 0.117163)
i80.CFrame = CFrame.new(-15.0469, 3.67778, 78.2735, -1, 3.05106e-07, 9.64252e-07, -5.1644e-07, 0.0182573, 0.999833, -8.43229e-08, 0.999833, -0.0182581)
i80.Color = Color3.fromRGB(27, 42, 53)
i80.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i80.Anchored = false
i81.Name = "Part_Weld"
i81.C0 = CFrame.new(-20.1445, -43.6577, -52.1105, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i81.C1 = CFrame.new(-20.1348, -43.9702, -51.9152, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i82.Name = "Part"
i82.Size = Vector3.new(0.0390543, 0.27338, 0.27338)
i82.CFrame = CFrame.new(-15.0371, 3.48824, 78.5895, -1, 3.05106e-07, 9.64252e-07, -5.1644e-07, 0.0182573, 0.999833, -8.43229e-08, 0.999833, -0.0182581)
i82.Color = Color3.fromRGB(91, 93, 105)
i82.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i82.Anchored = false
i83.Name = "Part_Weld"
i83.C0 = CFrame.new(-20.1348, -43.9702, -51.9152, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i83.C1 = CFrame.new(-45.1076, -52.1496, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i84.Name = "Part"
i84.Size = Vector3.new(0.00976358, 0.0976358, 0.117163)
i84.CFrame = CFrame.new(-15.3672, 3.74257, 79.7242, 2.71868e-05, 1.2915e-05, -1, 0.0182351, 0.999833, 1.19107e-05, 0.999833, -0.0182358, 2.65805e-05)
i84.Color = Color3.fromRGB(17, 17, 17)
i84.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i84.Anchored = false
i85.Name = "Part_Weld"
i85.C0 = CFrame.new(-45.1076, -52.1496, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i85.C1 = CFrame.new(-20.1445, -43.6577, -51.72, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i86.Name = "Part"
i86.Size = Vector3.new(0.0195272, 0.117163, 0.117163)
i86.CFrame = CFrame.new(-15.0469, 3.28731, 78.2807, -1, 2.99831e-07, 9.76125e-07, -5.28216e-07, 0.0182573, 0.999833, -7.88332e-08, 0.999833, -0.0182581)
i86.Color = Color3.fromRGB(27, 42, 53)
i86.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i86.Anchored = false
i87.Name = "Part_Weld"
i87.C0 = CFrame.new(-20.1445, -43.6577, -51.72, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i87.C1 = CFrame.new(-64.6021, -22.7097, -20.4667, 2.09808e-05, -0.307622, 0.951509, 3.30806e-06, 0.951509, 0.307622, -1, -3.30806e-06, 2.09808e-05)
i88.Name = "Part"
i88.Size = Vector3.new(0.127236, 0.0390543, 0.0781086)
i88.CFrame = CFrame.new(-15.3676, 3.54846, 79.2161, 2.17285e-05, 4.00357e-06, -1, 0.515641, 0.856804, 1.31235e-05, 0.856804, -0.515642, 1.61929e-05)
i88.Color = Color3.fromRGB(17, 17, 17)
i88.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i88.Anchored = false
i89.Name = "Part_Weld"
i89.C0 = CFrame.new(-64.6021, -22.7097, -20.4667, 2.09808e-05, -0.307622, 0.951509, 3.30806e-06, 0.951509, 0.307622, -1, -3.30806e-06, 2.09808e-05)
i89.C1 = CFrame.new(-44.9953, -52.1496, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i90.Name = "Part"
i90.Size = Vector3.new(0.214799, 0.13669, 0.234326)
i90.CFrame = CFrame.new(-15.3672, 3.74053, 79.6119, 2.71805e-05, 1.29281e-05, -1, 0.018235, 0.999833, 1.18977e-05, 0.999833, -0.0182359, 2.65869e-05)
i90.Color = Color3.fromRGB(202, 203, 209)
i90.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i90.Anchored = false
i91.Name = "Part_Weld"
i91.C0 = CFrame.new(-44.9953, -52.1496, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i91.C1 = CFrame.new(-43.5984, -52.1056, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i92.Name = "Part"
i92.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i92.CFrame = CFrame.new(-15.3673, 3.67113, 78.216, 2.71752e-05, 1.29399e-05, -1, 0.018235, 0.999833, 1.1886e-05, 0.999833, -0.0182359, 2.65924e-05)
i92.Color = Color3.fromRGB(0, 255, 0)
i92.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i92.Anchored = false
i93.Name = "Part_Weld"
i93.C0 = CFrame.new(-43.5984, -52.1056, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i93.C1 = CFrame.new(-44.0434, -51.9152, -20.125, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i94.Name = "Part"
i94.Size = Vector3.new(0.165981, 0.0195272, 0.0390543)
i94.CFrame = CFrame.new(-15.0255, 3.48887, 78.6644, 2.717e-05, 1.29518e-05, -1, 0.018235, 0.999833, 1.18742e-05, 0.999833, -0.0182359, 2.65979e-05)
i94.Color = Color3.fromRGB(27, 42, 53)
i94.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i94.Anchored = false
i95.Name = "Part_Weld"
i95.C0 = CFrame.new(-44.0434, -51.9152, -20.125, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i95.C1 = CFrame.new(-43.6032, -51.9055, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i96.Name = "Part"
i96.Size = Vector3.new(0.00976358, 0.605342, 0.605342)
i96.CFrame = CFrame.new(-15.3673, 3.47108, 78.2245, 2.71647e-05, 1.29637e-05, -1, 0.018235, 0.999833, 1.18624e-05, 0.999833, -0.0182359, 2.66034e-05)
i96.Color = Color3.fromRGB(17, 17, 17)
i96.Material = findEnum(Enum.Material, 1088) or Enum.Material.Plastic
i96.Anchored = false
i97.Name = "Part_Weld"
i97.C0 = CFrame.new(-43.6032, -51.9055, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i97.C1 = CFrame.new(-20.1153, -43.6577, -51.9153, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i98.Name = "Part"
i98.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i98.CFrame = CFrame.new(-15.0176, 3.48253, 78.2771, -1, 2.77738e-07, 1.02483e-06, -5.76509e-07, 0.0182573, 0.999832, -5.58539e-08, 0.999833, -0.0182581)
i98.Color = Color3.fromRGB(89, 34, 89)
i98.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i98.Anchored = false
i99.Name = "Part_Weld"
i99.C0 = CFrame.new(-20.1153, -43.6577, -51.9153, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i99.C1 = CFrame.new(-48.7417, -43.6577, -26.854, -0.766042, 0.430813, 0.477052, 4.63277e-05, -0.742122, 0.670265, 0.64279, 0.513473, 0.568477)
i100.Name = "Part"
i100.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i100.CFrame = CFrame.new(-14.977, 3.46756, 78.2804, -0.766042, 4.66054e-05, 0.642791, 0.642683, 0.018217, 0.765914, -0.0116748, 0.999833, -0.0139854)
i100.Color = Color3.fromRGB(89, 34, 89)
i100.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i100.Anchored = false
i101.Name = "Part_Weld"
i101.C0 = CFrame.new(-48.7417, -43.6577, -26.854, -0.766042, 0.430813, 0.477052, 4.63277e-05, -0.742122, 0.670265, 0.64279, 0.513473, 0.568477)
i101.C1 = CFrame.new(-54.9669, -43.6577, -8.56713, -0.499987, 0.580484, 0.642691, -9.35793e-06, -0.742113, 0.670275, 0.866033, 0.335123, 0.371052)
i102.Name = "Part"
i102.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i102.CFrame = CFrame.new(-14.966, 3.45273, 78.2788, -0.499986, -9.06654e-06, 0.866034, 0.865888, 0.0182307, 0.499904, -0.0157938, 0.999833, -0.00910736)
i102.Color = Color3.fromRGB(89, 34, 89)
i102.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i102.Anchored = false
i103.Name = "Part_Weld"
i103.C0 = CFrame.new(-54.9669, -43.6577, -8.56713, -0.499987, 0.580484, 0.642691, -9.35793e-06, -0.742113, 0.670275, 0.866033, 0.335123, 0.371052)
i103.C1 = CFrame.new(-20.1153, 43.6577, 51.72, -1, 0, 0, 0, 0.742095, -0.670295, -0, -0.670295, -0.742095)
i104.Name = "Part"
i104.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i104.CFrame = CFrame.new(-15.0176, 3.28732, 78.2807, -1, -3.02949e-07, -1.01328e-06, -6.55651e-07, -0.0182572, -0.999832, -8.56817e-08, -0.999832, 0.0182581)
i104.Color = Color3.fromRGB(89, 34, 89)
i104.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i104.Anchored = false
i105.Name = "Part_Weld"
i105.C0 = CFrame.new(-20.1153, 43.6577, 51.72, -1, 0, 0, 0, 0.742095, -0.670295, -0, -0.670295, -0.742095)
i105.C1 = CFrame.new(47.5285, 43.6577, 28.7335, -0.173589, -0.660094, -0.730851, -6.28829e-06, 0.742118, -0.670269, 0.984818, -0.116346, -0.128827)
i106.Name = "Part"
i106.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i106.CFrame = CFrame.new(-14.9489, 3.36056, 78.2812, -0.17359, -6.59121e-06, 0.984818, -0.984654, -0.018223, -0.173559, 0.0179483, -0.999833, 0.0031573)
i106.Color = Color3.fromRGB(89, 34, 89)
i106.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i106.Anchored = false
i107.Name = "Part_Weld"
i107.C0 = CFrame.new(47.5285, 43.6577, 28.7335, -0.173589, -0.660094, -0.730851, -6.28829e-06, 0.742118, -0.670269, 0.984818, -0.116346, -0.128827)
i107.C1 = CFrame.new(-54.5293, -43.6577, 10.7378, -0.173589, 0.660094, 0.730851, -6.28829e-06, -0.742118, 0.670269, 0.984818, 0.116346, 0.128827)
i108.Name = "Part"
i108.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i108.CFrame = CFrame.new(-14.943, 3.40333, 78.2802, -0.173588, -6.02535e-06, 0.984819, 0.984654, 0.018223, 0.17356, -0.0179483, 0.999833, -0.00315722)
i108.Color = Color3.fromRGB(89, 34, 89)
i108.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i108.Anchored = false
i109.Name = "Part_Weld"
i109.C0 = CFrame.new(-54.5293, -43.6577, 10.7378, -0.173589, 0.660094, 0.730851, -6.28829e-06, -0.742118, 0.670269, 0.984818, 0.116346, 0.128827)
i109.C1 = CFrame.new(-67.5989, -11.1292, -20.4667, 2.08616e-06, -0.137619, 0.990485, 1.41561e-07, 0.990485, 0.137619, -1, -1.41561e-07, 2.08616e-06)
i110.Name = "Part"
i110.Size = Vector3.new(0.0614198, 0.0783964, 0.0781086)
i110.CFrame = CFrame.new(-15.3689, 3.56236, 79.2481, 2.92063e-06, 7.15256e-07, -1, 0.656667, 0.75418, 8.49366e-07, 0.754179, -0.656667, 1.43959e-06)
i110.Color = Color3.fromRGB(17, 17, 17)
i110.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i110.Anchored = false
i111.Name = "Part_Weld"
i111.C0 = CFrame.new(-67.5989, -11.1292, -20.4667, 2.08616e-06, -0.137619, 0.990485, 1.41561e-07, 0.990485, 0.137619, -1, -1.41561e-07, 2.08616e-06)
i111.C1 = CFrame.new(-59.7843, -33.6281, -20.4667, 5.25713e-05, -0.468093, 0.883679, 1.30534e-05, 0.883679, 0.468093, -1, -1.30534e-05, 5.25713e-05)
i112.Name = "Part"
i112.Size = Vector3.new(0.117163, 0.226653, 0.0781086)
i112.CFrame = CFrame.new(-15.3655, 3.63378, 79.2954, 5.31614e-05, 1.38731e-05, -1, 0.359113, 0.933293, 3.04511e-05, 0.933293, -0.359113, 4.43243e-05)
i112.Color = Color3.fromRGB(17, 17, 17)
i112.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i112.Anchored = false
i113.Name = "Part_Weld"
i113.C0 = CFrame.new(-59.7843, -33.6281, -20.4667, 5.25713e-05, -0.468093, 0.883679, 1.30534e-05, 0.883679, 0.468093, -1, -1.30534e-05, 5.25713e-05)
i113.C1 = CFrame.new(-64.1018, 24.1282, -20.4667, 3.99351e-05, 0.375987, 0.926625, -7.79331e-06, 0.926625, -0.375987, -1, 7.79331e-06, 3.99351e-05)
i114.Name = "Part"
i114.Size = Vector3.new(0.127236, 0.0390543, 0.0781086)
i114.CFrame = CFrame.new(-15.3663, 3.56535, 79.2197, 4.09303e-05, -7.73492e-06, -1, 0.945754, 0.32488, 3.46261e-05, 0.32488, -0.945754, 2.02924e-05)
i114.Color = Color3.fromRGB(17, 17, 17)
i114.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i114.Anchored = false
i115.Name = "Part_Weld"
i115.C0 = CFrame.new(-64.1018, 24.1282, -20.4667, 3.99351e-05, 0.375987, 0.926625, -7.79331e-06, 0.926625, -0.375987, -1, 7.79331e-06, 3.99351e-05)
i115.C1 = CFrame.new(-20.1445, -43.6577, -51.9153, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i116.Name = "Part"
i116.Size = Vector3.new(0.0195272, 0.117163, 0.117163)
i116.CFrame = CFrame.new(-15.0469, 3.48254, 78.2771, -1, 2.85307e-07, 9.55264e-07, -6.10758e-07, 0.0182573, 0.999833, -5.22177e-08, 0.999832, -0.018258)
i116.Color = Color3.fromRGB(27, 42, 53)
i116.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i116.Anchored = false
i117.Name = "Part_Weld"
i117.C0 = CFrame.new(-20.1445, -43.6577, -51.9153, -1, 0, 0, 0, -0.742095, 0.670295, 0, 0.670295, 0.742095)
i117.C1 = CFrame.new(17.8738, 43.6577, 52.5352, -0.766043, -0.430813, -0.477052, 4.63128e-05, 0.742122, -0.670265, 0.64279, -0.513473, -0.568477)
i118.Name = "Part"
i118.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i118.CFrame = CFrame.new(-14.9813, 3.29887, 78.2816, -0.766043, 4.60275e-05, 0.642789, -0.642684, -0.018217, -0.765914, 0.0116746, -0.999833, 0.0139853)
i118.Color = Color3.fromRGB(89, 34, 89)
i118.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i118.Anchored = false
i119.Name = "Part_Weld"
i119.C0 = CFrame.new(17.8738, 43.6577, 52.5352, -0.766043, -0.430813, -0.477052, 4.63128e-05, 0.742122, -0.670265, 0.64279, -0.513473, -0.568477)
i119.C1 = CFrame.new(41.7954, 43.6577, 36.5493, -0.34201, -0.62985, -0.697365, -2.23517e-06, 0.742118, -0.670269, 0.939696, -0.229237, -0.253813)
i120.Name = "Part"
i120.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i120.CFrame = CFrame.new(-14.9531, 3.34111, 78.2815, -0.342011, -2.47405e-06, 0.939696, -0.93954, -0.018223, -0.341952, 0.0171254, -0.999833, 0.00623056)
i120.Color = Color3.fromRGB(89, 34, 89)
i120.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i120.Anchored = false
i121.Name = "Part_Weld"
i121.C0 = CFrame.new(41.7954, 43.6577, 36.5493, -0.34201, -0.62985, -0.697365, -2.23517e-06, 0.742118, -0.670269, 0.939696, -0.229237, -0.253813)
i121.C1 = CFrame.new(-52.023, 44.6076, -20.4667, 3.3021e-05, 0.670282, 0.742106, -1.27852e-05, 0.742106, -0.670282, -1, 1.27852e-05, 3.3021e-05)
i122.Name = "Part"
i122.Size = Vector3.new(0.175169, 0.0390543, 0.0781086)
i122.CFrame = CFrame.new(-15.3668, 3.60757, 79.226, 3.39746e-05, -1.30458e-05, -1, 0.999833, -0.0182407, 3.26037e-05, -0.0182412, -0.999833, 1.20075e-05)
i122.Color = Color3.fromRGB(17, 17, 17)
i122.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i122.Anchored = false
i123.Name = "Part_Weld"
i123.C0 = CFrame.new(-52.023, 44.6076, -20.4667, 3.3021e-05, 0.670282, 0.742106, -1.27852e-05, 0.742106, -0.670282, -1, 1.27852e-05, 3.3021e-05)
i123.C1 = CFrame.new(-51.8202, -43.6577, 20.0419, -3.33786e-05, 0.670282, 0.742106, -1.27852e-05, -0.742107, 0.670282, 1, 1.27852e-05, 3.3021e-05)
i124.Name = "Part"
i124.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i124.CFrame = CFrame.new(-14.9465, 3.38615, 78.2795, -3.24788e-05, -1.23849e-05, 1, 0.999834, 0.0182406, 3.39448e-05, -0.018241, 0.999833, 1.22131e-05)
i124.Color = Color3.fromRGB(89, 34, 89)
i124.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i124.Anchored = false
i125.Name = "Part_Weld"
i125.C0 = CFrame.new(-51.8202, -43.6577, 20.0419, -3.33786e-05, 0.670282, 0.742106, -1.27852e-05, -0.742107, 0.670282, 1, 1.27852e-05, 3.3021e-05)
i125.C1 = CFrame.new(-58.9409, 34.8962, -20.4667, 1.89543e-05, 0.531236, 0.847224, -5.45382e-06, 0.847224, -0.531236, -1, 5.45382e-06, 1.89543e-05)
i126.Name = "Part"
i126.Size = Vector3.new(0.127236, 0.0390543, 0.0781086)
i126.CFrame = CFrame.new(-15.3678, 3.57014, 79.2198, 1.95865e-05, -5.60693e-06, -1, 0.987812, 0.155653, 1.75381e-05, 0.155652, -0.987812, 8.29375e-06)
i126.Color = Color3.fromRGB(17, 17, 17)
i126.Material = findEnum(Enum.Material, 272) or Enum.Material.Plastic
i126.Anchored = false
i127.Name = "Part_Weld"
i127.C0 = CFrame.new(-58.9409, 34.8962, -20.4667, 1.89543e-05, 0.531236, 0.847224, -5.45382e-06, 0.847224, -0.531236, -1, 5.45382e-06, 1.89543e-05)
i127.C1 = CFrame.new(34.7839, 43.6577, 43.2505, -0.499987, -0.580484, -0.642691, -9.35793e-06, 0.742113, -0.670275, 0.866033, -0.335123, -0.371052)
i128.Name = "Part"
i128.Size = Vector3.new(0.0390543, 0.109352, 0.109352)
i128.CFrame = CFrame.new(-14.9668, 3.31493, 78.2818, -0.499988, -9.62339e-06, 0.866034, -0.86589, -0.018231, -0.499904, 0.0157937, -0.999834, 0.00910736)
i128.Color = Color3.fromRGB(89, 34, 89)
i128.Material = findEnum(Enum.Material, 1312) or Enum.Material.Plastic
i128.Anchored = false
i129.Name = "Part_Weld"
i129.C0 = CFrame.new(34.7839, 43.6577, 43.2505, -0.499987, -0.580484, -0.642691, -9.35793e-06, 0.742113, -0.670275, 0.866033, -0.335123, -0.371052)
i129.C1 = CFrame.new(-43.5983, -51.9104, -20.2715, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i130.Name = "Part"
i130.Size = Vector3.new(0.107399, 0.107399, 0.107399)
i130.CFrame = CFrame.new(-15.172, 3.47594, 78.2196, 2.71308e-05, 1.2517e-05, -1, 0.0182352, 0.999834, 1.20997e-05, 0.999833, -0.0182356, 2.66498e-05)
i130.Color = Color3.fromRGB(0, 255, 0)
i130.Material = findEnum(Enum.Material, 288) or Enum.Material.Plastic
i130.Anchored = false
i131.Name = "Part_Weld"
i131.C0 = CFrame.new(-43.5983, -51.9104, -20.2715, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)
i131.C1 = CFrame.new(-43.5983, -51.7151, -20.4667, 2.68817e-05, -0.74211, 0.670278, 1.19507e-05, 0.670278, 0.74211, -1, -1.19507e-05, 2.68817e-05)

i2.Part0 = i1
i2.Part1 = i5
i4.Part0 = i3
i4.Part1 = i10
i6.Part0 = i5
i6.Part1 = i1
i7.Part0 = i5
i7.Part1 = i18
i9.Part0 = i8
i9.Part1 = i12
i11.Part0 = i10
i11.Part1 = i14
i13.Part0 = i12
i13.Part1 = i3
i15.Part0 = i14
i15.Part1 = i16
i19.Part0 = i18
i19.Part1 = i20
i21.Part0 = i20
i21.Part1 = i22
i23.Part0 = i22
i23.Part1 = i24
i25.Part0 = i24
i25.Part1 = i26
i27.Part0 = i26
i27.Part1 = i28
i29.Part0 = i28
i29.Part1 = i30
i31.Part0 = i30
i31.Part1 = i32
i33.Part0 = i32
i33.Part1 = i34
i35.Part0 = i34
i35.Part1 = i36
i37.Part0 = i36
i37.Part1 = i38
i39.Part0 = i38
i39.Part1 = i40
i41.Part0 = i40
i41.Part1 = i42
i43.Part0 = i42
i43.Part1 = i44
i45.Part0 = i44
i45.Part1 = i46
i47.Part0 = i46
i47.Part1 = i48
i49.Part0 = i48
i49.Part1 = i50
i51.Part0 = i50
i51.Part1 = i52
i53.Part0 = i52
i53.Part1 = i54
i55.Part0 = i54
i55.Part1 = i56
i57.Part0 = i56
i57.Part1 = i58
i59.Part0 = i58
i59.Part1 = i60
i61.Part0 = i60
i61.Part1 = i62
i63.Part0 = i62
i63.Part1 = i64
i65.Part0 = i64
i65.Part1 = i66
i67.Part0 = i66
i67.Part1 = i68
i69.Part0 = i68
i69.Part1 = i70
i71.Part0 = i70
i71.Part1 = i72
i73.Part0 = i72
i73.Part1 = i74
i75.Part0 = i74
i75.Part1 = i76
i77.Part0 = i76
i77.Part1 = i78
i79.Part0 = i78
i79.Part1 = i80
i81.Part0 = i80
i81.Part1 = i82
i83.Part0 = i82
i83.Part1 = i84
i85.Part0 = i84
i85.Part1 = i86
i87.Part0 = i86
i87.Part1 = i88
i89.Part0 = i88
i89.Part1 = i90
i91.Part0 = i90
i91.Part1 = i92
i93.Part0 = i92
i93.Part1 = i94
i95.Part0 = i94
i95.Part1 = i96
i97.Part0 = i96
i97.Part1 = i98
i99.Part0 = i98
i99.Part1 = i100
i101.Part0 = i100
i101.Part1 = i102
i103.Part0 = i102
i103.Part1 = i104
i105.Part0 = i104
i105.Part1 = i106
i107.Part0 = i106
i107.Part1 = i108
i109.Part0 = i108
i109.Part1 = i110
i111.Part0 = i110
i111.Part1 = i112
i113.Part0 = i112
i113.Part1 = i114
i115.Part0 = i114
i115.Part1 = i116
i117.Part0 = i116
i117.Part1 = i118
i119.Part0 = i118
i119.Part1 = i120
i121.Part0 = i120
i121.Part1 = i122
i123.Part0 = i122
i123.Part1 = i124
i125.Part0 = i124
i125.Part1 = i126
i127.Part0 = i126
i127.Part1 = i128
i129.Part0 = i128
i129.Part1 = i130
i131.Part0 = i130
i131.Part1 = i8

i1.Parent = i0
i2.Parent = i1
i3.Parent = i0
i4.Parent = i3
i5.Parent = i0
i6.Parent = i5
i7.Parent = i5
i8.Parent = i0
i9.Parent = i8
i10.Parent = i0
i11.Parent = i10
i12.Parent = i0
i13.Parent = i12
i14.Parent = i0
i15.Parent = i14
i16.Parent = i0
i17.Parent = i16
i18.Parent = i0
i19.Parent = i18
i20.Parent = i0
i21.Parent = i20
i22.Parent = i0
i23.Parent = i22
i24.Parent = i0
i25.Parent = i24
i26.Parent = i0
i27.Parent = i26
i28.Parent = i0
i29.Parent = i28
i30.Parent = i0
i31.Parent = i30
i32.Parent = i0
i33.Parent = i32
i34.Parent = i0
i35.Parent = i34
i36.Parent = i0
i37.Parent = i36
i38.Parent = i0
i39.Parent = i38
i40.Parent = i0
i41.Parent = i40
i42.Parent = i0
i43.Parent = i42
i44.Parent = i0
i45.Parent = i44
i46.Parent = i0
i47.Parent = i46
i48.Parent = i0
i49.Parent = i48
i50.Parent = i0
i51.Parent = i50
i52.Parent = i0
i53.Parent = i52
i54.Parent = i0
i55.Parent = i54
i56.Parent = i0
i57.Parent = i56
i58.Parent = i0
i59.Parent = i58
i60.Parent = i0
i61.Parent = i60
i62.Parent = i0
i63.Parent = i62
i64.Parent = i0
i65.Parent = i64
i66.Parent = i0
i67.Parent = i66
i68.Parent = i0
i69.Parent = i68
i70.Parent = i0
i71.Parent = i70
i72.Parent = i0
i73.Parent = i72
i74.Parent = i0
i75.Parent = i74
i76.Parent = i0
i77.Parent = i76
i78.Parent = i0
i79.Parent = i78
i80.Parent = i0
i81.Parent = i80
i82.Parent = i0
i83.Parent = i82
i84.Parent = i0
i85.Parent = i84
i86.Parent = i0
i87.Parent = i86
i88.Parent = i0
i89.Parent = i88
i90.Parent = i0
i91.Parent = i90
i92.Parent = i0
i93.Parent = i92
i94.Parent = i0
i95.Parent = i94
i96.Parent = i0
i97.Parent = i96
i98.Parent = i0
i99.Parent = i98
i100.Parent = i0
i101.Parent = i100
i102.Parent = i0
i103.Parent = i102
i104.Parent = i0
i105.Parent = i104
i106.Parent = i0
i107.Parent = i106
i108.Parent = i0
i109.Parent = i108
i110.Parent = i0
i111.Parent = i110
i112.Parent = i0
i113.Parent = i112
i114.Parent = i0
i115.Parent = i114
i116.Parent = i0
i117.Parent = i116
i118.Parent = i0
i119.Parent = i118
i120.Parent = i0
i121.Parent = i120
i122.Parent = i0
i123.Parent = i122
i124.Parent = i0
i125.Parent = i124
i126.Parent = i0
i127.Parent = i126
i128.Parent = i0
i129.Parent = i128
i130.Parent = i0
i131.Parent = i130

-- ============================================================
-- СОХРАНЕНИЕ ПУШКИ ПОСЛЕ СМЕРТИ
-- ============================================================
-- LocalScript находится в StarterPlayerScripts, поэтому сам скрипт
-- не уничтожается при смерти. Делаем отдельный шаблон пушки, чтобы
-- после нового Character можно было восстановить Tool в Backpack.
local toolTemplate = i0:Clone()
toolTemplate.Parent = nil

-- Кладём инструмент в рюкзак игрока
local backpack = player:WaitForChild("Backpack")
i0.Parent = backpack

-- Текущий экземпляр пушки. После смерти он будет заменён на новый,
-- если Roblox уничтожил экземпляр, который был экипирован.
local tool = i0

local function restoreRickPrimeTool()
	local currentBackpack = player:WaitForChild("Backpack")
	local character = player.Character

	-- Если пушка уже есть в Character или Backpack — используем её.
	local existing = nil
	if character then
		existing = character:FindFirstChild("RickPrime")
	end
	if not existing then
		existing = currentBackpack:FindFirstChild("RickPrime")
	end

	if existing and existing:IsA("Tool") then
		tool = existing
		return tool
	end

	-- Если после смерти пушка пропала — создаём новую из шаблона.
	local newTool = toolTemplate:Clone()
	newTool.Name = "RickPrime"
	newTool.Parent = currentBackpack
	tool = newTool

	return newTool
end

-- Важно: при респавне возвращаем пушку в новый Backpack.
player.CharacterAdded:Connect(function(character)
	task.wait(0.15)
	restoreRickPrimeTool()
end)

-- Если Backpack пересоздался или пушка была удалена, небольшая
-- страховка возвращает её обратно.
task.spawn(function()
	while player.Parent do
		task.wait(1)
		if player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
			local currentBackpack = player:FindFirstChildOfClass("Backpack")
			local inCharacter = player.Character:FindFirstChild("RickPrime")
			local inBackpack = currentBackpack and currentBackpack:FindFirstChild("RickPrime")

			if not inCharacter and not inBackpack then
				restoreRickPrimeTool()
			elseif inCharacter and inCharacter:IsA("Tool") then
				tool = inCharacter
			elseif inBackpack and inBackpack:IsA("Tool") then
				tool = inBackpack
			end
		end
	end
end)

-- ============================================================
-- ЧАСТЬ 2: ПОРТАЛЫ КЛИКОМ + ТП К ИГРОКУ КЛИКОМ + СВОРАЧИВАЕМЫЙ GUI
-- ============================================================

local PORTAL_TEXTURE_ID   = "rbxassetid://81558332228414"
local PORTAL_DIAMETER     = 8
local ROTATE_DEG_PER_SEC  = -120   -- отрицательное = против часовой стрелки
local SPAWN_TWEEN_TIME    = 0.5
local DESPAWN_TWEEN_TIME  = 0.35
local PORTAL_LIFETIME     = 25     -- сек. до автоматического исчезновения
local SURFACE_OFFSET      = 0.15   -- отступ от поверхности, чтобы не проваливался внутрь
local EXIT_OFFSET         = 3      -- насколько далеко от портала/игрока появляется персонаж
local TELEPORT_COOLDOWN   = 1.25   -- защита от мгновенного повторного срабатывания

-- Управление:
local GUI_TOGGLE_KEY     = Enum.KeyCode.RightShift  -- клавиша "скрыть/показать" GUI
local GUI_STARTS_OPEN    = true                     -- true = GUI сразу видно после запуска
local CLICK_MAX_DISTANCE = 1000                     -- дальность "выстрела" кликом

-- На тач-экране портал ставится только коротким тапом (свайп камеры портал не ставит):
local TAP_MAX_TIME = 0.35
local TAP_MAX_DIST = 24

-- Визуальный выстрел зелёной жидкости из дула. Только локальный эффект.
local PORTAL_SHOT_TIME       = 0.22
local PORTAL_SHOT_SPEED      = 42
local PORTAL_SHOT_SIZE       = 0.16
local PORTAL_SHOT_DROPLETS   = 3

-- portal (Part) -> { rotateConn, mode, linkedPortal, normal, targetPlayer, placeId }
local portalRegistry = {}

local pointPortals   = {A = nil, B = nil}
local nextPointSlot  = "A"     -- очерёдность: первый клик ставит A, второй B, дальше по кругу
local playerPortal    = nil
local placePortal      = nil

-- Если задан (через GUI), следующий клик ставит этот особый портал вместо A/B
local pendingPlacement = nil   -- { mode = "player"|"place", extra = {...}, onDone = fn }

local teleportCooldownUntil = 0

local activeTaps = {}          -- для тач-экрана: отличаем короткий тап от свайпа камеры

-- ------------------------------------------------------------
-- Вспомогательные функции
-- ------------------------------------------------------------

local function getCharacterRoot()
	local char = player.Character
	if not char then return nil end
	return char:FindFirstChild("HumanoidRootPart")
end

-- Порталы кликом ставятся только с пушкой в руках
local function isToolEquipped()
	return tool ~= nil and player.Character ~= nil and tool.Parent == player.Character
end

-- Строит ориентацию портала так, чтобы его "толщина" (локальная ось X
-- у цилиндра) совпадала с нормалью поверхности: на полу/потолке портал
-- лежит плашмя, на стене стоит вертикально.
local function buildOrientation(position, normal)
	local upRef = (math.abs(normal.Y) < 0.95) and Vector3.new(0, 1, 0) or Vector3.new(0, 0, 1)
	local rightAxis = normal:Cross(upRef)
	if rightAxis.Magnitude < 0.001 then
		upRef = Vector3.new(1, 0, 0)
		rightAxis = normal:Cross(upRef)
	end
	rightAxis = rightAxis.Unit
	local lookAxis = normal:Cross(rightAxis).Unit
	return CFrame.fromMatrix(position + normal * SURFACE_OFFSET, normal, rightAxis, lookAxis)
end

local function spawnPortalVisual(position, normal, slotLabel)
	local portal = Instance.new("Part")
	portal.Name = "TeleportPortal"
	portal.Shape = Enum.PartType.Cylinder
	portal.Material = Enum.Material.Neon
	portal.Color = Color3.fromRGB(0, 255, 0)
	portal.Anchored = true
	portal.CanCollide = false
	portal.CastShadow = false
	portal.Size = Vector3.new(0.2, PORTAL_DIAMETER, PORTAL_DIAMETER)

	local decalA = Instance.new("Decal")
	decalA.Texture = PORTAL_TEXTURE_ID
	decalA.Face = Enum.NormalId.Left
	decalA.Parent = portal

	local decalB = Instance.new("Decal")
	decalB.Texture = PORTAL_TEXTURE_ID
	decalB.Face = Enum.NormalId.Right
	decalB.Parent = portal

	-- Буквы A/B над порталами отключены по запросу.

	portal.Parent = workspace

	local baseCFrame = buildOrientation(position, normal)
	portal.CFrame = baseCFrame

	local targetSize = portal.Size
	portal.Size = Vector3.new(0.2, 0, 0)
	portal.Transparency = 1

	TweenService:Create(
		portal,
		TweenInfo.new(SPAWN_TWEEN_TIME, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{Size = targetSize, Transparency = 0}
	):Play()

	local elapsed = 0
	local rotateConn
	rotateConn = RunService.Heartbeat:Connect(function(dt)
		elapsed += dt
		local angle = math.rad(ROTATE_DEG_PER_SEC) * elapsed
		portal.CFrame = baseCFrame * CFrame.Angles(angle, 0, 0)
	end)

	return portal, rotateConn, baseCFrame
end

local function despawnPortalVisual(portal, rotateConn)
	if rotateConn then rotateConn:Disconnect() end
	local shrinkTween = TweenService:Create(
		portal,
		TweenInfo.new(DESPAWN_TWEEN_TIME, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{Size = Vector3.new(0.2, 0, 0), Transparency = 1}
	)
	shrinkTween:Play()
	shrinkTween.Completed:Connect(function()
		portal:Destroy()
	end)
end

local function removePortal(portal)
	local data = portalRegistry[portal]
	if not data then return end
	-- Снимаем связь у напарника, чтобы не было ссылки на удалённый портал
	if data.linkedPortal and portalRegistry[data.linkedPortal] then
		portalRegistry[data.linkedPortal].linkedPortal = nil
	end
	despawnPortalVisual(portal, data.rotateConn)
	portalRegistry[portal] = nil
	if pointPortals.A == portal then pointPortals.A = nil end
	if pointPortals.B == portal then pointPortals.B = nil end
	if playerPortal == portal then playerPortal = nil end
	if placePortal == portal then placePortal = nil end
end

local refreshPointsTab -- forward declaration (используется ниже)

local function attachTouchHandler(portal)
	portal.Touched:Connect(function(hit)
		local character = hit:FindFirstAncestorOfClass("Model")
		if not character or character ~= player.Character then return end
		if tick() < teleportCooldownUntil then return end

		local data = portalRegistry[portal]
		if not data then return end
		local root = getCharacterRoot()
		if not root then return end

		if data.mode == "point" then
			local other = data.linkedPortal
			if not other or not portalRegistry[other] then return end
			local otherData = portalRegistry[other]
			teleportCooldownUntil = tick() + TELEPORT_COOLDOWN
			root.CFrame = CFrame.new(other.Position + otherData.normal * EXIT_OFFSET + Vector3.new(0, 1, 0))

		elseif data.mode == "player" then
			local targetPlayer = data.targetPlayer
			if not targetPlayer or not targetPlayer.Parent then return end
			local targetChar = targetPlayer.Character
			if not targetChar then return end
			local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
			if not targetRoot then return end
			teleportCooldownUntil = tick() + TELEPORT_COOLDOWN
			root.CFrame = CFrame.new(targetRoot.Position + Vector3.new(EXIT_OFFSET, 1, 0))

		elseif data.mode == "place" then
			teleportCooldownUntil = tick() + TELEPORT_COOLDOWN
			local ok, err = pcall(function()
				TeleportService:Teleport(data.placeId, player)
			end)
			if not ok then
				warn("Teleport to place failed: " .. tostring(err))
			end
		end
	end)
end

local function getMuzzleInfo()
	local handle = tool and tool:FindFirstChild("Handle")
	if not handle or not handle:IsA("BasePart") then return nil end

	-- Ищем деталь пушки, которая находится дальше всего по направлению дула.
	local forward = handle.CFrame.LookVector
	local muzzlePart = nil
	local bestProjection = -math.huge

	for _, obj in ipairs(tool:GetDescendants()) do
		if obj:IsA("BasePart") and obj ~= handle then
			local projection = (obj.Position - handle.Position):Dot(forward)
			if projection > bestProjection then
				bestProjection = projection
				muzzlePart = obj
			end
		end
	end

	if not muzzlePart then
		muzzlePart = handle
	end

	local muzzlePosition = muzzlePart.Position + forward * 0.12
	return muzzlePosition, forward
end

local function firePortalFluid(targetPosition)
	local muzzlePosition, forward = getMuzzleInfo()
	if not muzzlePosition or not forward then return end

	-- Эффект имеет смысл только когда сама пушка находится у персонажа.
	if not tool:IsDescendantOf(player.Character or workspace) then return end

	local target = targetPosition or (muzzlePosition + forward * 6)
	local direction = target - muzzlePosition
	if direction.Magnitude < 0.05 then
		direction = forward * 6
	end

	local distance = direction.Magnitude
	local travelTime = math.clamp(distance / PORTAL_SHOT_SPEED, 0.08, PORTAL_SHOT_TIME)
	direction = direction.Unit

	local shotFolder = Instance.new("Folder")
	shotFolder.Name = "RickPortalFluidShot"
	shotFolder.Parent = workspace

	local core = Instance.new("Part")
	core.Name = "GreenFluid"
	core.Shape = Enum.PartType.Ball
	core.Size = Vector3.new(PORTAL_SHOT_SIZE, PORTAL_SHOT_SIZE, PORTAL_SHOT_SIZE)
	core.Material = Enum.Material.Neon
	core.Color = Color3.fromRGB(0, 255, 40)
	core.Anchored = true
	core.CanCollide = false
	core.CanTouch = false
	core.CanQuery = false
	core.CastShadow = false
	core.CFrame = CFrame.new(muzzlePosition)
	core.Parent = shotFolder

	local light = Instance.new("PointLight")
	light.Color = Color3.fromRGB(0, 255, 40)
	light.Brightness = 2
	light.Range = 4
	light.Parent = core

	local attachment = Instance.new("Attachment")
	attachment.Parent = core

	local emitter = Instance.new("ParticleEmitter")
	emitter.Texture = "rbxassetid://243098098"
	emitter.Color = ColorSequence.new(Color3.fromRGB(0, 255, 40))
	emitter.LightEmission = 1
	emitter.LightInfluence = 0
	emitter.Rate = 0
	emitter.Lifetime = NumberRange.new(0.08, 0.18)
	emitter.Speed = NumberRange.new(1, 3)
	emitter.SpreadAngle = Vector2.new(35, 35)
	emitter.Size = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.11),
		NumberSequenceKeypoint.new(1, 0)
	})
	emitter.Parent = attachment
	emitter:Emit(7)

	local tween = TweenService:Create(
		core,
		TweenInfo.new(travelTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{CFrame = CFrame.new(muzzlePosition + direction * distance), Transparency = 0.15}
	)
	tween:Play()

	for n = 1, PORTAL_SHOT_DROPLETS do
		local drop = Instance.new("Part")
		drop.Name = "FluidDrop"
		drop.Shape = Enum.PartType.Ball
		local size = PORTAL_SHOT_SIZE * (0.45 + math.random() * 0.35)
		drop.Size = Vector3.new(size, size, size)
		drop.Material = Enum.Material.Neon
		drop.Color = Color3.fromRGB(25, 255, 55)
		drop.Anchored = true
		drop.CanCollide = false
		drop.CanTouch = false
		drop.CanQuery = false
		drop.CastShadow = false
		drop.CFrame = CFrame.new(muzzlePosition)
		drop.Parent = shotFolder

		local side = Vector3.new(
			(math.random() - 0.5) * 0.22,
			(math.random() - 0.5) * 0.22,
			(math.random() - 0.5) * 0.22
		)
		local dropTarget = muzzlePosition + direction * (distance * (0.55 + math.random() * 0.35)) + side
		TweenService:Create(
			drop,
			TweenInfo.new(travelTime * (0.65 + math.random() * 0.3), Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{CFrame = CFrame.new(dropTarget), Transparency = 1, Size = Vector3.new(0.02, 0.02, 0.02)}
		):Play()
	end

	task.delay(travelTime + 0.08, function()
		if shotFolder then shotFolder:Destroy() end
	end)
end

local function createPortalAtSurface(position, normal, mode, extra)
	local portal, rotateConn = spawnPortalVisual(position, normal, extra and extra.slotLabel)

	local data = {
		rotateConn = rotateConn,
		mode = mode,
		normal = normal,
	}
	if extra then
		for k, v in pairs(extra) do
			data[k] = v
		end
	end
	portalRegistry[portal] = data
	attachTouchHandler(portal)

	task.delay(PORTAL_LIFETIME, function()
		if portalRegistry[portal] then
			removePortal(portal)
			if refreshPointsTab then refreshPointsTab() end
		end
	end)

	return portal
end

-- ------------------------------------------------------------
-- ГЛАВНАЯ ЛОГИКА КЛИКА (без кнопок в GUI)
-- ------------------------------------------------------------

-- Ставит очередной портал A/B: первый клик = A, второй = B, дальше по очереди.
local function placePointPortal(position, normal)
	local slot = nextPointSlot
	local old = pointPortals[slot]
	if old then removePortal(old) end

	local otherSlot = (slot == "A") and "B" or "A"
	local otherPortal = pointPortals[otherSlot]

	local newPortal = createPortalAtSurface(position, normal, "point", {slotLabel = slot})
	pointPortals[slot] = newPortal

	if otherPortal and portalRegistry[otherPortal] then
		portalRegistry[newPortal].linkedPortal = otherPortal
		portalRegistry[otherPortal].linkedPortal = newPortal
	end

	nextPointSlot = otherSlot
	if refreshPointsTab then refreshPointsTab() end
end

-- Мгновенный телепорт к игроку, по которому кликнули
local function teleportToPlayer(targetPlayer)
	if not targetPlayer or targetPlayer == player then return end
	if not targetPlayer.Parent then return end
	if tick() < teleportCooldownUntil then return end
	local root = getCharacterRoot()
	if not root then return end
	local targetChar = targetPlayer.Character
	if not targetChar then return end
	local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
	if not targetRoot then return end
	teleportCooldownUntil = tick() + TELEPORT_COOLDOWN
	root.CFrame = CFrame.new(targetRoot.Position + Vector3.new(EXIT_OFFSET, 1, 0))
end

-- Поднимаемся по иерархии от попадания луча, чтобы понять, чей это персонаж
local function getPlayerFromHit(instance)
	local current = instance
	while current do
		if current:IsA("Model") then
			local plr = Players:GetPlayerFromCharacter(current)
			if plr then return plr end
		end
		current = current.Parent
	end
	return nil
end

local function handleWorldClick(screenPoint)
	if not isToolEquipped() then return end
	local camera = workspace.CurrentCamera
	if not camera then return end
	local unitRay = camera:ScreenPointToRay(screenPoint.X, screenPoint.Y)

	local params = RaycastParams.new()
	local filterList = {}
	if player.Character then filterList[1] = player.Character end
	params.FilterDescendantsInstances = filterList
	params.FilterType = Enum.RaycastFilterType.Exclude

	local result = workspace:Raycast(unitRay.Origin, unitRay.Direction * CLICK_MAX_DISTANCE, params)
	if not result then return end

	firePortalFluid(result.Position)

	-- 1) Если через GUI выбран особый режим (портал к игроку по нику / портал на Place ID) —
	--    следующий клик ставит именно этот портал.
	if pendingPlacement then
		local pending = pendingPlacement
		pendingPlacement = nil
		if pending.mode == "player" then
			if playerPortal then removePortal(playerPortal) end
			playerPortal = createPortalAtSurface(result.Position, result.Normal, "player", pending.extra)
		elseif pending.mode == "place" then
			if placePortal then removePortal(placePortal) end
			placePortal = createPortalAtSurface(result.Position, result.Normal, "place", pending.extra)
		end
		if pending.onDone then pending.onDone() end
		return
	end

	-- 2) Клик по другому игроку — мгновенный телепорт к нему.
	local targetPlayer = getPlayerFromHit(result.Instance)
	if targetPlayer and targetPlayer ~= player then
		teleportToPlayer(targetPlayer)
		return
	end

	-- 3) Обычный клик по полу/стене/потолку — порталы A и B по очереди.
	placePointPortal(result.Position, result.Normal)
end

-- Мышь: ставим сразу по нажатию ЛКМ.
-- Тач: только короткий тап, чтобы свайпы камеры не ставили порталы.
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		handleWorldClick(Vector2.new(input.Position.X, input.Position.Y))

	elseif input.UserInputType == Enum.UserInputType.Touch then
		activeTaps[input] = {
			pos = Vector2.new(input.Position.X, input.Position.Y),
			time = tick(),
		}
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType ~= Enum.UserInputType.Touch then return end
	local start = activeTaps[input]
	activeTaps[input] = nil
	if not start then return end
	if tick() - start.time > TAP_MAX_TIME then return end
	local delta = Vector2.new(input.Position.X, input.Position.Y) - start.pos
	if delta.Magnitude > TAP_MAX_DIST then return end
	handleWorldClick(start.pos)
end)

-- ================== GUI ==================
local screenGui
local mainFrame
local toggleButton
local tabs = {}
local instructionLabel

local function clearChildren(instance, keepClass)
	for _, child in ipairs(instance:GetChildren()) do
		if not (keepClass and child:IsA(keepClass)) then
			child:Destroy()
		end
	end
end

local function styleButton(btn)
	btn.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
	btn.TextColor3 = Color3.fromRGB(0, 255, 0)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 16
	btn.BorderSizePixel = 0
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn
end

local function styleDeleteButton(btn)
	btn.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
	btn.TextColor3 = Color3.fromRGB(255, 80, 80)
	btn.Font = Enum.Font.GothamBold
	btn.BorderSizePixel = 0
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 6)
	corner.Parent = btn
end

-- Одна и та же функция открывает и закрывает GUI (кнопка ◀/▶ и клавиша).
local function setGuiVisible(visible)
	if mainFrame then
		mainFrame.Visible = visible
	end
	if toggleButton then
		toggleButton.Text = visible and "◀" or "▶"
	end
end

local function buildGui()
	local playerGui = player:WaitForChild("PlayerGui")

	-- Удаляем старую копию, если LocalScript был запущен повторно.
	local oldGui = playerGui:FindFirstChild("RickPrimeTeleportGui")
	if oldGui then
		oldGui:Destroy()
	end

	screenGui = Instance.new("ScreenGui")
	screenGui.Name = "RickPrimeTeleportGui"
	screenGui.ResetOnSpawn = false
	screenGui.IgnoreGuiInset = true
	screenGui.DisplayOrder = 10000
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui.Enabled = true
	screenGui.Parent = playerGui

	mainFrame = Instance.new("Frame")
	mainFrame.Name = "Main"
	mainFrame.Size = UDim2.new(0, 300, 0, 400)
	mainFrame.Position = UDim2.new(1, -320, 0.5, -200)
	mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
	mainFrame.BorderSizePixel = 0
	mainFrame.ZIndex = 50
	mainFrame.Parent = screenGui
	local mainCorner = Instance.new("UICorner")
	mainCorner.CornerRadius = UDim.new(0, 10)
	mainCorner.Parent = mainFrame

	-- Круглая кнопка: та же самая кнопка закрывает и открывает меню.
	toggleButton = Instance.new("TextButton")
	toggleButton.Name = "ToggleGui"
	toggleButton.Size = UDim2.new(0, 48, 0, 48)
	toggleButton.Position = UDim2.new(1, -58, 0.5, -24)
	toggleButton.Text = "▶"
	toggleButton.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
	toggleButton.TextColor3 = Color3.fromRGB(0, 255, 40)
	toggleButton.Font = Enum.Font.GothamBold
	toggleButton.TextSize = 22
	toggleButton.BorderSizePixel = 0
	toggleButton.ZIndex = 100
	toggleButton.Visible = true
	toggleButton.Parent = screenGui
	local toggleCorner = Instance.new("UICorner")
	toggleCorner.CornerRadius = UDim.new(1, 0)
	toggleCorner.Parent = toggleButton

	toggleButton.Activated:Connect(function()
		setGuiVisible(not mainFrame.Visible)
	end)

	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 30)
	title.BackgroundTransparency = 1
	title.Text = "RickPrime Teleport"
	title.TextColor3 = Color3.fromRGB(0, 255, 0)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 18
	title.Parent = mainFrame

	local hotkeyHint = Instance.new("TextLabel")
	hotkeyHint.Size = UDim2.new(1, -20, 0, 26)
	hotkeyHint.Position = UDim2.new(0, 10, 0, 30)
	hotkeyHint.BackgroundTransparency = 1
	hotkeyHint.Text = "ЛКМ по миру = портал A/B, ЛКМ по игроку = ТП. "
		.. GUI_TOGGLE_KEY.Name .. " — скрыть меню."
	hotkeyHint.TextColor3 = Color3.fromRGB(140, 200, 140)
	hotkeyHint.Font = Enum.Font.Gotham
	hotkeyHint.TextSize = 11
	hotkeyHint.TextWrapped = true
	hotkeyHint.TextXAlignment = Enum.TextXAlignment.Left
	hotkeyHint.Parent = mainFrame

	instructionLabel = Instance.new("TextLabel")
	instructionLabel.Size = UDim2.new(1, -20, 0, 20)
	instructionLabel.Position = UDim2.new(0, 10, 0, 58)
	instructionLabel.BackgroundTransparency = 1
	instructionLabel.Text = ""
	instructionLabel.TextColor3 = Color3.fromRGB(255, 220, 100)
	instructionLabel.Font = Enum.Font.Gotham
	instructionLabel.TextSize = 13
	instructionLabel.TextWrapped = true
	instructionLabel.Parent = mainFrame

	local tabBar = Instance.new("Frame")
	tabBar.Size = UDim2.new(1, -20, 0, 32)
	tabBar.Position = UDim2.new(0, 10, 0, 82)
	tabBar.BackgroundTransparency = 1
	tabBar.Parent = mainFrame

	local tabLayout = Instance.new("UIListLayout")
	tabLayout.FillDirection = Enum.FillDirection.Horizontal
	tabLayout.Padding = UDim.new(0, 6)
	tabLayout.Parent = tabBar

	local contentFrame = Instance.new("Frame")
	contentFrame.Size = UDim2.new(1, -20, 1, -130)
	contentFrame.Position = UDim2.new(0, 10, 0, 120)
	contentFrame.BackgroundTransparency = 1
	contentFrame.Parent = mainFrame

	local tabNames = {"Points", "Players", "Place ID"}
	local tabButtons, tabFrames = {}, {}

	local function selectTab(name)
		pendingPlacement = nil
		if instructionLabel then instructionLabel.Text = "" end
		for tabName, frame in pairs(tabFrames) do
			frame.Visible = (tabName == name)
		end
		for tabName, btn in pairs(tabButtons) do
			btn.BackgroundColor3 = (tabName == name) and Color3.fromRGB(0, 90, 0) or Color3.fromRGB(30, 30, 34)
		end
	end

	for _, name in ipairs(tabNames) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0, 90, 1, 0)
		btn.Text = name
		styleButton(btn)
		btn.Parent = tabBar
		btn.MouseButton1Click:Connect(function() selectTab(name) end)
		tabButtons[name] = btn

		local frame = Instance.new("ScrollingFrame")
		frame.Size = UDim2.new(1, 0, 1, 0)
		frame.BackgroundTransparency = 1
		frame.ScrollBarThickness = 6
		frame.AutomaticCanvasSize = Enum.AutomaticSize.Y
		frame.CanvasSize = UDim2.new(0, 0, 0, 0)
		frame.Visible = false
		frame.Parent = contentFrame

		local layout = Instance.new("UIListLayout")
		layout.Padding = UDim.new(0, 6)
		layout.Parent = frame

		tabFrames[name] = frame
	end

	tabs.Points   = tabFrames["Points"]
	tabs.Players  = tabFrames["Players"]
	tabs.PlaceId  = tabFrames["Place ID"]

	selectTab("Points")
end

-- --------------- Points tab (статус и удаление — ставятся порталы кликом) ---------------

refreshPointsTab = function()
	if not tabs.Points then return end
	clearChildren(tabs.Points, "UIListLayout")

	local info = Instance.new("TextLabel")
	info.Size = UDim2.new(1, -6, 0, 44)
	info.BackgroundTransparency = 1
	info.TextWrapped = true
	info.TextColor3 = Color3.fromRGB(160, 160, 165)
	info.Font = Enum.Font.Gotham
	info.TextSize = 12
	info.TextXAlignment = Enum.TextXAlignment.Left
	info.TextYAlignment = Enum.TextYAlignment.Top
	info.Text = "Порталы ставятся кликом по миру с пушкой в руках: 1-й клик — A, 2-й — B, дальше по очереди. Зайди в один — телепортируешься к другому."
	info.Parent = tabs.Points

	local function makeStatusRow(label, portalKey)
		local row = Instance.new("Frame")
		row.Size = UDim2.new(1, -6, 0, 34)
		row.BackgroundTransparency = 1
		row.Parent = tabs.Points

		local placed = pointPortals[portalKey] ~= nil

		local status = Instance.new("TextLabel")
		status.Size = UDim2.new(placed and 0.75 or 1, placed and -4 or -6, 1, 0)
		status.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
		status.TextColor3 = placed and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(140, 140, 145)
		status.Font = Enum.Font.GothamBold
		status.TextSize = 14
		status.BorderSizePixel = 0
		status.Text = placed and ("Портал " .. label .. ": поставлен ✓") or ("Портал " .. label .. ": не поставлен")
		status.Parent = row
		local sc = Instance.new("UICorner"); sc.CornerRadius = UDim.new(0, 6); sc.Parent = status

		if placed then
			local delBtn = Instance.new("TextButton")
			delBtn.Size = UDim2.new(0.25, 0, 1, 0)
			delBtn.Position = UDim2.new(0.75, 4, 0, 0)
			delBtn.Text = "X"
			delBtn.TextSize = 16
			styleDeleteButton(delBtn)
			delBtn.Parent = row
			delBtn.MouseButton1Click:Connect(function()
				removePortal(pointPortals[portalKey])
				refreshPointsTab()
			end)
		end
	end

	makeStatusRow("A", "A")
	makeStatusRow("B", "B")

	if pointPortals.A or pointPortals.B then
		local clearBtn = Instance.new("TextButton")
		clearBtn.Size = UDim2.new(1, -6, 0, 30)
		clearBtn.Text = "Убрать оба портала"
		clearBtn.TextSize = 14
		styleDeleteButton(clearBtn)
		clearBtn.Parent = tabs.Points
		clearBtn.MouseButton1Click:Connect(function()
			if pointPortals.A then removePortal(pointPortals.A) end
			if pointPortals.B then removePortal(pointPortals.B) end
			nextPointSlot = "A"
			refreshPointsTab()
		end)
	end

	local hint = Instance.new("TextLabel")
	hint.Size = UDim2.new(1, -6, 0, 34)
	hint.BackgroundTransparency = 1
	hint.TextWrapped = true
	hint.TextColor3 = Color3.fromRGB(160, 160, 165)
	hint.Font = Enum.Font.Gotham
	hint.TextSize = 12
	hint.TextXAlignment = Enum.TextXAlignment.Left
	hint.TextYAlignment = Enum.TextYAlignment.Top
	hint.Text = "Каждый портал живёт 25 секунд. Клик по игроку — мгновенный телепорт к нему."
	hint.Parent = tabs.Points
end

-- --------------- Players tab ---------------

local function refreshPlayersTab()
	if not tabs.Players then return end
	clearChildren(tabs.Players, "UIListLayout")

	local hintTop = Instance.new("TextLabel")
	hintTop.Size = UDim2.new(1, -6, 0, 30)
	hintTop.BackgroundTransparency = 1
	hintTop.TextWrapped = true
	hintTop.TextColor3 = Color3.fromRGB(160, 160, 165)
	hintTop.Font = Enum.Font.Gotham
	hintTop.TextSize = 12
	hintTop.TextXAlignment = Enum.TextXAlignment.Left
	hintTop.TextYAlignment = Enum.TextYAlignment.Top
	hintTop.Text = "Проще всего — кликнуть по игроку с пушкой в руках: сразу тепнешься к нему."
	hintTop.Parent = tabs.Players

	local nameBox = Instance.new("TextBox")
	nameBox.Size = UDim2.new(1, -6, 0, 34)
	nameBox.PlaceholderText = "Ник игрока..."
	nameBox.Text = ""
	nameBox.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
	nameBox.TextColor3 = Color3.fromRGB(255, 255, 255)
	nameBox.Font = Enum.Font.Gotham
	nameBox.TextSize = 14
	nameBox.BorderSizePixel = 0
	nameBox.Parent = tabs.Players
	local nc = Instance.new("UICorner"); nc.CornerRadius = UDim.new(0, 6); nc.Parent = nameBox

	local goBtn = Instance.new("TextButton")
	goBtn.Size = UDim2.new(1, -6, 0, 34)
	goBtn.Text = playerPortal and "Портал поставлен ✓ (поставить заново)" or "Поставить портал к этому игроку"
	goBtn.TextSize = 14
	styleButton(goBtn)
	goBtn.Parent = tabs.Players

	local errorLabel = Instance.new("TextLabel")
	errorLabel.Size = UDim2.new(1, -6, 0, 20)
	errorLabel.BackgroundTransparency = 1
	errorLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
	errorLabel.Font = Enum.Font.Gotham
	errorLabel.TextSize = 12
	errorLabel.Text = ""
	errorLabel.Parent = tabs.Players

	goBtn.MouseButton1Click:Connect(function()
		local query = nameBox.Text
		if query == "" then
			errorLabel.Text = "Введи ник игрока."
			return
		end
		local found = nil
		for _, other in ipairs(Players:GetPlayers()) do
			if other.Name:lower() == query:lower() or other.DisplayName:lower() == query:lower() then
				found = other
				break
			end
		end
		if not found then
			errorLabel.Text = "Игрок с таким ником не найден."
			return
		end
		errorLabel.Text = ""
		instructionLabel.Text = "Кликни по полу/стене/потолку — поставится портал к " .. found.Name
		pendingPlacement = {
			mode = "player",
			extra = {targetPlayer = found},
			onDone = function()
				instructionLabel.Text = ""
				refreshPlayersTab()
			end,
		}
	end)

	if playerPortal then
		local delBtn = Instance.new("TextButton")
		delBtn.Size = UDim2.new(1, -6, 0, 30)
		delBtn.Text = "Убрать портал к игроку"
		delBtn.TextSize = 14
		styleDeleteButton(delBtn)
		delBtn.Parent = tabs.Players
		delBtn.MouseButton1Click:Connect(function()
			removePortal(playerPortal)
			refreshPlayersTab()
		end)
	end

	local listTitle = Instance.new("TextLabel")
	listTitle.Size = UDim2.new(1, -6, 0, 22)
	listTitle.BackgroundTransparency = 1
	listTitle.Text = "Быстрый телепорт (без портала):"
	listTitle.TextColor3 = Color3.fromRGB(0, 255, 0)
	listTitle.Font = Enum.Font.GothamBold
	listTitle.TextSize = 13
	listTitle.TextXAlignment = Enum.TextXAlignment.Left
	listTitle.Parent = tabs.Players

	local othersCount = 0
	for _, other in ipairs(Players:GetPlayers()) do
		if other ~= player then
			othersCount += 1
			local row = Instance.new("Frame")
			row.Size = UDim2.new(1, -6, 0, 30)
			row.BackgroundTransparency = 1
			row.Parent = tabs.Players

			local nameLbl = Instance.new("TextLabel")
			nameLbl.Size = UDim2.new(0.68, -4, 1, 0)
			nameLbl.BackgroundTransparency = 1
			nameLbl.TextXAlignment = Enum.TextXAlignment.Left
			nameLbl.Text = other.DisplayName .. " (@" .. other.Name .. ")"
			nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
			nameLbl.Font = Enum.Font.Gotham
			nameLbl.TextSize = 13
			nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
			nameLbl.Parent = row

			local tpBtn = Instance.new("TextButton")
			tpBtn.Size = UDim2.new(0.32, 0, 1, 0)
			tpBtn.Position = UDim2.new(0.68, 4, 0, 0)
			tpBtn.Text = "ТП"
			tpBtn.TextSize = 14
			styleButton(tpBtn)
			tpBtn.Parent = row
			tpBtn.MouseButton1Click:Connect(function()
				teleportToPlayer(other)
			end)
		end
	end

	if othersCount == 0 then
		local alone = Instance.new("TextLabel")
		alone.Size = UDim2.new(1, -6, 0, 20)
		alone.BackgroundTransparency = 1
		alone.Text = "Ты один на сервере."
		alone.TextColor3 = Color3.fromRGB(140, 140, 145)
		alone.Font = Enum.Font.Gotham
		alone.TextSize = 12
		alone.TextXAlignment = Enum.TextXAlignment.Left
		alone.Parent = tabs.Players
	end
end

-- --------------- Place ID tab ---------------

local function refreshPlaceIdTab()
	if not tabs.PlaceId then return end
	clearChildren(tabs.PlaceId, "UIListLayout")

	local idBox = Instance.new("TextBox")
	idBox.Size = UDim2.new(1, -6, 0, 34)
	idBox.PlaceholderText = "Place ID..."
	idBox.Text = ""
	idBox.BackgroundColor3 = Color3.fromRGB(30, 30, 34)
	idBox.TextColor3 = Color3.fromRGB(255, 255, 255)
	idBox.Font = Enum.Font.Gotham
	idBox.TextSize = 14
	idBox.BorderSizePixel = 0
	idBox.Parent = tabs.PlaceId
	local ic = Instance.new("UICorner"); ic.CornerRadius = UDim.new(0, 6); ic.Parent = idBox

	local goBtn = Instance.new("TextButton")
	goBtn.Size = UDim2.new(1, -6, 0, 34)
	goBtn.Text = placePortal and "Портал поставлен ✓ (поставить заново)" or "Поставить портал на это место"
	goBtn.TextSize = 14
	styleButton(goBtn)
	goBtn.Parent = tabs.PlaceId

	local errorLabel = Instance.new("TextLabel")
	errorLabel.Size = UDim2.new(1, -6, 0, 20)
	errorLabel.BackgroundTransparency = 1
	errorLabel.TextColor3 = Color3.fromRGB(255, 90, 90)
	errorLabel.Font = Enum.Font.Gotham
	errorLabel.TextSize = 12
	errorLabel.Text = ""
	errorLabel.Parent = tabs.PlaceId

	goBtn.MouseButton1Click:Connect(function()
		local id = tonumber(idBox.Text)
		if not id then
			errorLabel.Text = "Введи корректный Place ID (число)."
			return
		end
		errorLabel.Text = ""
		instructionLabel.Text = "Кликни по полу/стене/потолку — поставится портал на место " .. tostring(id)
		pendingPlacement = {
			mode = "place",
			extra = {placeId = id},
			onDone = function()
				instructionLabel.Text = ""
				refreshPlaceIdTab()
			end,
		}
	end)

	if placePortal then
		local delBtn = Instance.new("TextButton")
		delBtn.Size = UDim2.new(1, -6, 0, 30)
		delBtn.Text = "Убрать портал"
		delBtn.TextSize = 14
		styleDeleteButton(delBtn)
		delBtn.Parent = tabs.PlaceId
		delBtn.MouseButton1Click:Connect(function()
			removePortal(placePortal)
			refreshPlaceIdTab()
		end)
	end
end

-- ------------------------------------------------------------
-- Запуск GUI + клавиша скрыть/показать
-- ------------------------------------------------------------

buildGui()
refreshPointsTab()
refreshPlayersTab()
refreshPlaceIdTab()
setGuiVisible(GUI_STARTS_OPEN)

-- Дополнительная страховка: GUI должен быть включён и находиться в PlayerGui.
task.defer(function()
	local playerGui = player:WaitForChild("PlayerGui")
	if screenGui and screenGui.Parent ~= playerGui then
		screenGui.Parent = playerGui
	end
	if screenGui then
		screenGui.Enabled = true
	end
	if toggleButton then
		toggleButton.Visible = true
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	if input.KeyCode == GUI_TOGGLE_KEY then
		setGuiVisible(not mainFrame.Visible)
	end
end)

Players.PlayerAdded:Connect(function()
	refreshPlayersTab()
end)
Players.PlayerRemoving:Connect(function()
	task.wait()
	refreshPlayersTab()
end)

-- Состояние пушки на GUI не влияет: меню живёт своей жизнью,
-- но порталы кликом ставятся только когда пушка в руках.
