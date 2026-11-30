local Module = {}
function Module:GetMon(MyLevel)
  if MyLevel >= 0 and MyLevel <= 9 then
    return {
      QuestName = "BanditQuest1",
      QuestLevel = 1,
      QuestTitle = "Defeat 5 Bandits",
      QuestCFrame = CFrame.new(1054.04968, 14.8068714, 1553.323, -0.928394914, -6.62100206e-08, 0.371595085, -8.79542057e-08, 1, -4.15673398e-08, -0.371595085, -7.12742576e-08, -0.928394914),
      MonCFrame = CFrame.new(1045.41174, 72.8298569, 1609.47424, 0.844322562, 1.46325148e-08, -0.535835266, -6.86517296e-08, 1, -8.0867558e-08, 0.535835266, 1.05064323e-07, 0.844322562),
      MonName = "Bandit"
    }
  elseif MyLevel >= 10 and MyLevel <= 14 then
    return {
      QuestName = "JungleQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 6 Monkeys",
      QuestCFrame = CFrame.new(-1684.35083, 50.0839424, 174.501541, -0.102880262, -1.175877e-08, -0.994693756, -4.92555188e-08, 1, -6.72704514e-09, 0.994693756, 4.8302077e-08, -0.102880262),
      MonCFrame = CFrame.new(-1685.49292, 53.0046806, 153.61412, -0.954835117, 2.27732659e-08, 0.297136098, 2.19921823e-08, 1, -5.97153438e-09, -0.297136098, 8.32840408e-10, -0.954835117),
      MonName = "Monkey"
    }
  elseif MyLevel >= 15 and MyLevel <= 29 then
    return {
      QuestName = "JungleQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 8 Gorillas",
      QuestCFrame = CFrame.new(-1684.35083, 50.0839424, 174.501541, -0.102880262, -1.175877e-08, -0.994693756, -4.92555188e-08, 1, -6.72704514e-09, 0.994693756, 4.8302077e-08, -0.102880262),
      MonCFrame = CFrame.new(-1408.54639, 26.6425018, -510.006226, 0.270421386, 1.3805681e-08, -0.96274209, 1.56684354e-09, 1, 1.47800634e-08, 0.96274209, -5.50531132e-09, 0.270421386),
      MonName = "Gorilla"
    }
  elseif MyLevel >= 30 and MyLevel <= 39 then
    return {
      QuestName = "BuggyQuest1",
      QuestLevel = 1,
      QuestTitle = "Defeat 8 Pirates",
      QuestCFrame = CFrame.new(-1150.63599, 17.3089924, 3858.5542, -0.98744756, 2.54645407e-08, 0.157947183, 2.6892419e-08, 1, 6.90302482e-09, -0.157947183, 1.10639569e-08, -0.98744756),
      MonCFrame = CFrame.new(-1216.83472, 39.6823883, 4014.42798, 0.986065984, -4.24446256e-09, -0.166354835, 3.76103637e-09, 1, -3.22102078e-09, 0.166354835, 2.5504725e-09, 0.986065984),
      MonName = "Pirate"
    }
  elseif MyLevel >= 40 and MyLevel <= 59 then
    return {
      QuestName = "BuggyQuest1",
      QuestLevel = 2,
      QuestTitle = "Defeat 8 Brutes",
      QuestCFrame = CFrame.new(-1150.63599, 17.3089924, 3858.5542, -0.98744756, 2.54645407e-08, 0.157947183, 2.6892419e-08, 1, 6.90302482e-09, -0.157947183, 1.10639569e-08, -0.98744756),
      MonCFrame = CFrame.new(-1209.59839, 32.7910347, 4351.46436, -0.772964776, 1.22627721e-08, -0.634448946, 8.29626234e-09, 1, 9.22068466e-09, 0.634448946, 1.86370963e-09, -0.772964776),
      MonName = "Brute"
    }
  elseif MyLevel >= 60 and MyLevel <= 74 then
    return {
      QuestName = "DesertQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 8 Desert Bandits",
      QuestCFrame = CFrame.new(918.621643, 5.97015429, 4205.06396, 0.460304826, 3.51166527e-08, -0.887760937, -9.5817585e-09, 1, 3.45882789e-08, 0.887760937, -7.41484163e-09, 0.460304826),
      MonCFrame = CFrame.new(849.709167, 24.5362835, 4492.87354, -0.396440089, -1.30420768e-08, -0.918060601, 2.91968205e-09, 1, -1.54669042e-08, 0.918060601, -8.81214568e-09, -0.396440089),
      MonName = "Desert Bandit"
    }
  elseif MyLevel >= 75 and MyLevel <= 89 then
    return {
      QuestName = "DesertQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 6 Desert Officers",
      QuestCFrame = CFrame.new(918.621643, 5.97015429, 4205.06396, 0.460304826, 3.51166527e-08, -0.887760937, -9.5817585e-09, 1, 3.45882789e-08, 0.887760937, -7.41484163e-09, 0.460304826),
      MonCFrame = CFrame.new(1604.82422, 32.2997437, 4084.09985, -0.695431113, 1.08753611e-08, 0.718592763, -2.8935343e-09, 1, -1.79345179e-08, -0.718592763, -1.45514951e-08, -0.695431113),
      MonName = "Desert Officer"
    }
  elseif MyLevel >= 90 and MyLevel <= 99 then
    return {
      QuestName = "SnowQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 7 Snow Bandits",
      QuestCFrame = CFrame.new(1397.05127, 78.1017609, -1308.61316, 0.613278389, 6.19385716e-08, -0.789866865, -2.07908162e-08, 1, 6.22738057e-08, 0.789866865, -2.17691998e-08, 0.613278389),
      MonCFrame = CFrame.new(1409.28931, 98.235733, -1345.54419, 0.685011029, -6.11849416e-08, 0.728532732, 2.63858557e-09, 1, 8.15028329e-08, -0.728532732, -5.39080425e-08, 0.685011029),
      MonName = "Snow Bandit"
    }
  elseif MyLevel >= 100 and MyLevel <= 119 then
    return {
      QuestName = "SnowQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 8 Snowmans",
      QuestCFrame = CFrame.new(1397.05127, 78.1017609, -1308.61316, 0.613278389, 6.19385716e-08, -0.789866865, -2.07908162e-08, 1, 6.22738057e-08, 0.789866865, -2.17691998e-08, 0.613278389),
      MonCFrame = CFrame.new(1204.96814, 111.984756, -1577.62793, 0.744608521, -7.05700529e-08, 0.66750145, 4.07791205e-08, 1, 6.02329422e-08, -0.66750145, -1.76298407e-08, 0.744608521),
      MonName = "Snowman"
    }
  elseif MyLevel >= 120 and MyLevel <= 149 then
    return {
      QuestName = "MarineQuest2",
      QuestLevel = 1,
      QuestTitle = "Defeat 8 Chief Petty Officers",
      QuestCFrame = CFrame.new(-4698.49756, 5.95408297, 4223.32764, -0.984895825, 9.75294956e-10, 0.173147887, 1.73589931e-09, 1, 4.24137481e-09, -0.173147887, 4.4778794e-09, -0.984895825),
      MonCFrame = CFrame.new(-4827.93311, 25.3921242, 4274.28955, 0.534880698, -2.95744484e-10, -0.844927609, -3.3768941e-09, 1, -2.48776333e-09, 0.844927609, 4.18388746e-09, 0.534880698),
      MonName = "Chief Petty Officer"
    }
  elseif MyLevel >= 150 and MyLevel <= 174 then
    return {
      QuestName = "SkyQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 7 Sky Bandits",
      QuestCFrame = CFrame.new(-5402.5625, 410.802032, -696.504333, -0.656015694, -5.43260725e-08, 0.754747272, -3.72416338e-08, 1, 3.96092545e-08, -0.754747272, -2.12372986e-09, -0.656015694),
      MonCFrame = CFrame.new(-5119.0459, 375.269836, -1089.03052, -0.99984628, -2.55593626e-08, 0.0175328515, -2.47454786e-08, 1, 4.6637421e-08, -0.0175328515, 4.61963943e-08, -0.99984628),
      MonName = "Sky Bandit"
    }
  elseif MyLevel >= 175 and MyLevel <= 189 then
    return {
      QuestName = "SkyQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 8 Dark Masters",
      QuestCFrame = CFrame.new(-5402.5625, 410.802032, -696.504333, -0.656015694, -5.43260725e-08, 0.754747272, -3.72416338e-08, 1, 3.96092545e-08, -0.754747272, -2.12372986e-09, -0.656015694),
      MonCFrame = CFrame.new(-5399.53662, 510.711365, -279.90683, 0.567566276, -1.5923689e-08, -0.82332772, -1.15979903e-09, 1, -2.01401598e-08, 0.82332772, 1.23857697e-08, 0.567566276),
      MonName = "Dark Master"
    }
  elseif MyLevel >= 190 and MyLevel <= 209 then
    return {
      QuestName = "PrisonerQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 8 Prisoners",
      QuestCFrame = CFrame.new(5203.16406, 19.6239586, 736.721924, 0.0288513508, -2.17757847e-08, -0.999583721, 5.35497779e-09, 1, -2.16302904e-08, 0.999583721, -4.72868544e-09, 0.0288513508),
      MonCFrame = CFrame.new(5165.35059, 85.4458008, 500.826111, 0.437378407, -2.05616431e-08, -0.899277568, 2.36835209e-08, 1, -1.13457537e-08, 0.899277568, -1.63356706e-08, 0.437378407),
      MonName = "Prisoner"
    }
  elseif MyLevel >= 210 and MyLevel <= 249 then
    return {
      QuestName = "PrisonerQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 8 Dangerous Prisoners",
      QuestCFrame = CFrame.new(5203.16406, 19.6239586, 736.721924, 0.0288513508, -2.17757847e-08, -0.999583721, 5.35497779e-09, 1, -2.16302904e-08, 0.999583721, -4.72868544e-09, 0.0288513508),
      MonCFrame = CFrame.new(5422.4248, 52.5919495, 1002.87952, 0.685022712, -2.83732216e-09, 0.728521705, -6.56876296e-08, 1, 6.56601458e-08, -0.728521705, -9.28335524e-08, 0.685022712),
      MonName = "Dangerous Prisoner"
    }
  elseif MyLevel >= 250 and MyLevel <= 274 then
    return {
      QuestName = "ColosseumQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 7 Toga Warriors",
      QuestCFrame = CFrame.new(-1343.02209, 12.55336, -2924.4126, 0.97120893, -1.63282579e-08, -0.23822929, 3.20847882e-08, 1, 6.22626004e-08, 0.23822929, -6.8113529e-08, 0.97120893),
      MonCFrame = CFrame.new(-1708.90271, 21.6818638, -2814.16919, -0.999842107, 9.371945e-09, 0.0177696608, 9.98724303e-09, 1, 3.45375675e-08, -0.0177696608, 3.47095863e-08, -0.999842107),
      MonName = "Toga Warrior"
    }
  elseif MyLevel >= 275 and MyLevel <= 299 then
    return {
      QuestName = "ColosseumQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 8 Gladiators",
      QuestCFrame = CFrame.new(-1343.02209, 12.55336, -2924.4126, 0.97120893, -1.63282579e-08, -0.23822929, 3.20847882e-08, 1, 6.22626004e-08, 0.23822929, -6.8113529e-08, 0.97120893),
      MonCFrame = CFrame.new(-1179.01538, 54.9697762, -3074.84888, 0.928976715, 6.60290951e-08, -0.370138079, -6.10441973e-08, 1, 2.51810093e-08, 0.370138079, -7.97789612e-10, 0.928976715),
      MonName = "Gladiator"
    }
  elseif MyLevel >= 300 and MyLevel <= 324 then
    return {
      QuestName = "MagmaQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 7 Military Soldiers",
      QuestCFrame = CFrame.new(-5313.1416, 18.5422745, 8484.71875, 0.493041694, 3.00389313e-09, -0.870005667, 7.43131352e-08, 1, 4.5566793e-08, 0.870005667, -8.71191759e-08, 0.493041694),
      MonCFrame = CFrame.new(-5317.36572, 62.9792328, 8550.07422, 0.11366263, -6.56342181e-08, -0.993519425, 6.7992957e-08, 1, -5.82836748e-08, 0.993519425, -6.09276469e-08, 0.11366263),
      MonName = "Military Soldier"
    }
  elseif MyLevel >= 325 and MyLevel <= 374 then
    return {
      QuestName = "MagmaQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 8 Military Spys",
      QuestCFrame = CFrame.new(-5313.1416, 18.5422745, 8484.71875, 0.493041694, 3.00389313e-09, -0.870005667, 7.43131352e-08, 1, 4.5566793e-08, 0.870005667, -8.71191759e-08, 0.493041694),
      MonCFrame = CFrame.new(-5787.94189, 100.981094, 8747.40332, -0.759232938, 5.84986033e-08, 0.650819004, -2.32886403e-08, 1, -1.17052679e-07, -0.650819004, -1.04026938e-07, -0.759232938),
      MonName = "Military Spy"
    }
  elseif MyLevel >= 375 and MyLevel <= 399 then
    return {
      QuestName = "FishmanQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 8 Fishman Warriors",
      QuestCFrame = CFrame.new(61402.957, 25.0056324, 1631.37268, 0.838616729, -3.76368661e-08, -0.544721901, -1.98249186e-08, 1, -9.9614816e-08, 0.544721901, 9.43377216e-08, 0.838616729),
      MonCFrame = CFrame.new(60848.1211, 82.9013596, 1590.26123, 0.9150455, 9.01949093e-08, -0.403350562, -6.90594177e-08, 1, 6.69452263e-08, 0.403350562, -3.34027739e-08, 0.9150455),
      MonName = "Fishman Warrior"
    }
  elseif MyLevel >= 400 and MyLevel <= 449 then
    return {
      QuestName = "FishmanQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 7 Fishman Commandos",
      QuestCFrame = CFrame.new(61402.957, 25.0056324, 1631.37268, 0.838616729, -3.76368661e-08, -0.544721901, -1.98249186e-08, 1, -9.9614816e-08, 0.544721901, 9.43377216e-08, 0.838616729),
      MonCFrame = CFrame.new(61822.9062, 45.3073006, 1223.73218, -0.588109851, -1.3187873e-08, -0.808781028, -3.04829584e-08, 1, 5.85999871e-09, 0.808781028, 2.81003629e-08, -0.588109851),
      MonName = "Fishman Commando"
    }
  elseif MyLevel >= 450 and MyLevel <= 474 then
    return {
      QuestName = "SkyExp1Quest",
      QuestLevel = 1,
      QuestTitle = "Defeat 7 God's Guards",
      QuestCFrame = CFrame.new(-4309.41602, 1087.20166, -560.876343, -0.999054611, -9.63526148e-08, -0.0434726737, -9.77174182e-08, 1, 2.92693851e-08, 0.0434726737, 3.34897514e-08, -0.999054611),
      MonCFrame = CFrame.new(-4207.20117, 1174.04932, -372.480499, 0.511245847, -4.93244201e-08, 0.859434485, -4.91501879e-08, 1, 8.6629349e-08, -0.859434485, -8.65302638e-08, 0.511245847),
      MonName = "God's Guard"
    }
  elseif MyLevel >= 475 and MyLevel <= 524 then
    return {
      QuestName = "SkyExp1Quest",
      QuestLevel = 2,
      QuestTitle = "Defeat 9 Shandas",
      QuestCFrame = CFrame.new(-5952.54883, 5469.22607, 2086.68604, 0.125621438, 5.8674658e-08, -0.992078245, -4.98328419e-08, 1, 5.28331157e-08, 0.992078245, 4.28011049e-08, 0.125621438),
      MonCFrame = CFrame.new(-6047.46094, 5515.95557, 1822.03918, 0.299879938, 1.17618214e-07, -0.953976929, -4.56736515e-08, 1, 1.08935133e-07, 0.953976929, 1.09041496e-08, 0.299879938),
      MonName = "Shanda"
    }
  elseif MyLevel >= 525 and MyLevel <= 549 then
    return {
      QuestName = "SkyExp2Quest",
      QuestLevel = 1,
      QuestTitle = "Defeat 8 Royal Squads",
      QuestCFrame = CFrame.new(-7028.48584, 5591.97119, 1353.69995, 0.0682157874, 2.66301914e-09, 0.997670591, 3.55099061e-08, 1, -5.09722886e-09, -0.997670591, 3.57748995e-08, 0.0682157874),
      MonCFrame = CFrame.new(-6936.67822, 5580.80176, 1140.03284, -0.652257681, 3.18988325e-09, -0.757997334, -4.35634284e-08, 1, 4.16946904e-08, 0.757997334, 6.02166423e-08, -0.652257681),
      MonName = "Royal Squad"
    }
  elseif MyLevel >= 550 and MyLevel <= 624 then
    return {
      QuestName = "SkyExp2Quest",
      QuestLevel = 2,
      QuestTitle = "Defeat 8 Royal Soldiers",
      QuestCFrame = CFrame.new(-7028.48584, 5591.97119, 1353.69995, 0.0682157874, 2.66301914e-09, 0.997670591, 3.55099061e-08, 1, -5.09722886e-09, -0.997670591, 3.57748995e-08, 0.0682157874),
      MonCFrame = CFrame.new(-7063.69482, 5595.85693, 1034.51941, 0.712996364, -2.82263777e-08, -0.701167762, 9.30626101e-08, 1, 5.43763221e-08, 0.701167762, -1.04022618e-07, 0.712996364),
      MonName = "Royal Soldier"
    }
  elseif MyLevel >= 625 and MyLevel <= 649 then
    return {
      QuestName = "FountainQuest",
      QuestLevel = 1,
      QuestTitle = "Defeat 8 Galley Pirates",
      QuestCFrame = CFrame.new(5259.41406, 76.1613846, 4086.8877, -0.219830021, -1.18491295e-09, -0.975538194, 5.52683517e-08, 1, -1.36689229e-08, 0.975538194, -5.69212268e-08, -0.219830021),
      MonCFrame = CFrame.new(5740.88477, 120.651031, 3896.97046, -0.97458005, -1.41659298e-08, 0.224039614, -1.78425523e-08, 1, -1.43861438e-08, -0.224039614, -1.80178876e-08, -0.97458005),
      MonName = "Galley Pirate"
    }
  elseif MyLevel >= 650 then
    return {
      QuestName = "FountainQuest",
      QuestLevel = 2,
      QuestTitle = "Defeat 9 Galley Captains",
      QuestCFrame = CFrame.new(5259.41406, 76.1613846, 4086.8877, -0.219830021, -1.18491295e-09, -0.975538194, 5.52683517e-08, 1, -1.36689229e-08, 0.975538194, -5.69212268e-08, -0.219830021),
      MonCFrame = CFrame.new(5686.43506, 152.764053, 4700.79346, -0.987511933, 3.68474993e-08, -0.157544062, 3.06759027e-08, 1, 4.16053538e-08, 0.157544062, 3.62529775e-08, -0.987511933),
      MonName = "Galley Captain"
    }
  end
  -- End
end
return Module
