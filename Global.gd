extends Control

var envdict = {"Aeternus":[0, 0, 5, 3], "Diamond":[300, 0, 4, 2], "Freedom":[600, 0, 1, 1], "Insula":[900, 0, 8, 1],
"Magmaria":[0, 200, 4, 1], "Megalopolis":[300, 200, 2, 1], "Pike":[600, 200, 8, 2], "Rook":[900, 200, 8, 2],
"Silver":[0, 400, 4, 3], "Block":[300, 400, 6, 3], "Wasteland":[600, 400, 7, 3], "Discord":[900, 400, 5, 2],
"Atlantis":[0, 600, 7, 1], "ZhuLong":[300, 600, 6, 2], "Anubis":[600, 600, 7, 3], "Wagner":[900, 600, 6, 1]}

var herdict = {"Absolute1":[0, 0, 8, 1, "Absolute2", 3], "Absolute2":[200, 0, 8, 1, "Absolute3"], "Absolute3":[0, 0, 8, 3, "Absolute4"], "Absolute4":[200, 0, 8, 3, "Absolute1"], 
"Alpha1":[0, 0, 7, 2, "Alpha2", 3], "Alpha2":[200, 0, 7, 2, "Alpha3"], "Alpha3":[400, 0, 7, 2, "Alpha4"], "Alpha4":[600, 0, 7, 2, "Alpha1"],
"Bunker1":[800, 0, 5, 1, "Bunker2", 3], "Bunker2":[1000, 0, 5, 1, "Bunker3"], "Bunker3":[800, 0, 5, 2, "Bunker4"], "Bunker4":[600, 0, 5, 3, "Bunker1"],
"Cosmic1":[0, 350, 6, 1, "Cosmic2", 2], "Cosmic2":[200, 350, 6, 1, "Cosmic3"], "Cosmic3":[1600, 0, 6, 3, "Cosmic1"],
"Chrono1":[800, 0, 6, 3, "Chrono2", 3], "Chrono2":[1000, 0, 6, 3, "Chrono3"], "Chrono3":[1200, 0, 6, 3, "Chrono4"], "Chrono4":[1400, 0, 6, 3, "Chrono1"],
"Strife1":[0, 350, 9, 3, "Strife2", 3], "Strife2":[200, 350, 9, 3, "Strife3"], "Strife3":[400, 350, 9, 3, "Strife4"], "Strife4":[600, 350, 9, 3, "Strife1"],
"Pain1":[1200, 700, 9, 3, "Pain2", 3], "Pain2":[1400, 700, 9, 3, "Pain3"], "Pain3":[1600, 700, 9, 3, "Pain4"], "Pain4":[0, 1050, 9, 3, "Pain1"],
"Expat1":[1000, 0, 4, 2, "Expat2", 3], "Expat2":[0, 350, 4, 2, "Expat3"], "Expat3":[200, 350, 4, 2, "Expat4"], "Expat4":[400, 350, 4, 2, "Expat1"],
"Fanatic1":[400, 350, 5, 1, "Fanatic2", 3], "Fanatic2":[600, 350, 5, 1, "Fanatic3"], "Fanatic3":[600, 350, 5, 2, "Fanatic4"], "Fanatic4":[800, 350, 5, 3, "Fanatic1"],
"Haka1":[800, 350, 4, 1, "Haka2", 3], "Haka2":[1000, 350, 4, 1, "Haka3"], "Haka3":[400, 700, 4, 2, "Haka4"], "Haka4":[1000, 350, 4, 3, "Haka1"],
"Knyfe1":[1200, 350, 3, 3, "Knyfe2", 3], "Knyfe2":[1400, 350, 3, 3, "Knyfe3"], "Knyfe3":[1600, 350, 3, 3, "Knyfe4"], "Knyfe4":[0, 700, 3, 3,"Knyfe1"],
"Legacy1":[0, 700, 2, 1, "Legacy2", 2], "Legacy2":[200, 700, 2, 1, "Legacy3"], "Legacy3":[200, 700, 2, 3, "Legacy1"],
"Fixer1":[800, 350, 5, 2, "Fixer2", 3], "Fixer2":[1000, 350, 5, 2, "Fixer3"], "Fixer3":[0, 700, 5, 2, "Fixer4"], "Fixer4":[200, 700, 5, 2, "Fixer1"],
"Night1":[200, 1050, 7, 2, "Night2", 3], "Night2":[400, 1050, 7, 2, "Night3"], "Night3":[600, 1050, 7, 2, "Night4"], "Night4":[800, 1050, 7, 2, "Night1"],
"Omni1":[400, 700, 8, 3, "Omni2", 3], "Omni2":[600, 700, 8, 3, "Omni3"], "Omni3":[800, 700, 8, 3, "Omni4"], "Omni4":[1000, 700, 8, 3, "Omni1"],
"Parse1":[200, 1050, 7, 3, "Parse2", 3], "Parse2":[400, 1050, 7, 3, "Parse3"], "Parse3":[600, 1050, 7, 3, "Parse4"], "Parse4":[800, 1050, 7, 3, "Parse1"],
"Ra1":[400, 700, 1, 1, "Ra2", 3], "Ra2":[600, 700, 1, 1, "Ra3"], "Ra3":[1000, 1050, 1, 2, "Ra4"], "Ra4":[1000, 1050, 1, 3, "Ra1"],
"Setback1":[0, 1400, 6, 2, "Setback2", 3], "Setback2":[200, 1400, 6, 2, "Setback3"], "Setback3":[400, 1400, 6, 2, "Setback4"], "Setback4":[600, 1400, 6, 2, "Setback1"],
"Tachyon1":[800, 700, 3, 1, "Tachyon2", 3], "Tachyon2":[1000, 700, 3, 1, "Tachyon3"], "Tachyon3":[1200, 1050, 3, 3, "Tachyon4"], "Tachyon4":[1400, 1050, 3, 3, "Tachyon1"],
"Tempest1":[0, 1050, 6, 1, "Tempest2", 3], "Tempest2":[200, 1050, 6, 1, "Tempest3"], "Tempest3":[1600, 1050, 6, 3, "Tempest4"], "Tempest4":[0, 1400, 6, 3, "Tempest1"],
"Argent1":[400, 0, 10, 1, "Argent2", 2], "Argent2":[600, 0, 10, 1, "Argent3"], "Argent3":[400, 0, 10, 3, "Argent1"],
"Harpy1":[600, 700, 9, 2, "Harpy2", 3], "Harpy2":[800, 700, 9, 2, "Harpy3"], "Harpy3":[1000, 700, 9, 2, "Harpy4"], "Harpy4":[0, 1050, 9, 2, "Harpy1"],
"Vision1":[400, 1400, 7, 3, "Vision2", 3], "Vision2":[600, 1400, 7, 3, "Vision3"], "Vision3":[800, 1400, 7, 3, "Vision4"], "Vision4":[1000, 1400, 7, 3, "Vision1"],
"Wraith1":[800, 1050, 4, 1, "Wraith2", 3], "Wraith2":[1000, 1050, 4, 1, "Wraith3"], "Wraith3":[1000, 1400, 4, 2, "Wraith4"], "Wraith4":[1200, 1400, 4, 3, "Wraith1"],
"Unity1":[400, 1050, 6, 1, "Unity2", 3], "Unity2":[600, 1050, 6, 1, "Unity3"], "Unity3":[800, 1400, 6, 2, "Unity4"], "Unity4":[200, 1400, 6, 3, "Unity1"]}

var vildict = {"Akash":[0, 0, 4, 1], "Ambuscade":[300, 0, 5, 2], "Aminia":[600, 0, 5, 3], "Apex":[900, 0, 7, 2], "Apostate":[1200, 0, 3, 3], "BaronBlade":[1500, 0, 1, 1], 
"CitizenDawn":[0, 200, 5, 1], "Gloomweaver":[300, 200, 8, 2], "Voss":[600, 200, 8, 1], "Grimm":[900, 200, 3, 3], "IronLegacy":[1200, 200, 8, 3], "Kismet":[1500, 200, 4, 2], 
"Capitan":[0, 400, 5, 3], "Necrosis":[300, 400, 4, 3], "Omnitron":[600, 400, 6, 1], "PlagueRat":[900, 400, 6, 2], "Spite":[1200, 400, 6, 2], "Terrorform":[1500, 400, 7, 2], 
"Ennead":[0, 600, 7, 3], "Organization":[300, 600, 7, 2], "Dreamer":[600, 600, 4, 3], "FeyCourt":[900, 600, 4, 2], "Matriarch":[1200, 600, 7, 1], "Ruler":[1500, 600, 8,3]}
