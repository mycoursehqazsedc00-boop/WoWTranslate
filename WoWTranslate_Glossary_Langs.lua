-- WoWTranslate_Glossary_Langs.lua
-- Target-language WoW Classic & Turtle WoW glossaries and placeholder protection:
--   ko    = Korean (ZH -> KO)
--   es    = Spanish (ZH -> ES)
--   en_es = Spanish (EN -> ES gaming abbreviations)
-- Strictly Vanilla-Safe Lua 5.0.

WoWTranslateGlossaryByLang = WoWTranslateGlossaryByLang or {}

-- ============================================================================
-- KOREAN GLOSSARY (Chinese WoW slang / Pinyin / Dungeons / Classes -> Korean)
-- ============================================================================
WoWTranslateGlossaryByLang.ko = {
    -- Classes & Specs (Chinese + Pinyin acronyms)
    ["防战"] = "방전",
    ["狂暴战"] = "분전",
    ["武器战"] = "무전",
    ["战士"] = "전사",
    ["ZST"] = "방전",
    ["KBZ"] = "분전",
    ["ZS"] = "전사",
    ["冰法"] = "냉법",
    ["火法"] = "화법",
    ["奥法"] = "비법",
    ["法师"] = "법사",
    ["FS"] = "법사",
    ["暗牧"] = "암사",
    ["神牧"] = "신사",
    ["戒律牧"] = "수사",
    ["牧师"] = "사제",
    ["AM"] = "암사",
    ["MS"] = "사제",
    ["防骑"] = "보기",
    ["奶骑"] = "신기",
    ["惩戒骑"] = "징기",
    ["圣骑士"] = "성기사",
    ["骑士"] = "성기사",
    ["QST"] = "보기",
    ["NQ"] = "신기",
    ["QS"] = "성기사",
    ["盗贼"] = "도적",
    ["DZ"] = "도적",
    ["生存猎"] = "생냥",
    ["射击猎"] = "격냥",
    ["兽王猎"] = "야냥",
    ["猎人"] = "냥꾼",
    ["开怪LR"] = "풀링 냥꾼",
    ["跳怪LR"] = "패스 냥꾼",
    ["LR"] = "냥꾼",
    ["术士"] = "흑마",
    ["SS"] = "흑마",
    ["奶萨"] = "복술",
    ["电萨"] = "정술",
    ["增强萨"] = "고술",
    ["萨满"] = "주술사",
    ["NS"] = "복술",
    ["SM"] = "주술사",
    ["奶德"] = "회드",
    ["熊T"] = "야탱",
    ["熊德"] = "야탱",
    ["猫D"] = "야딜",
    ["猫德"] = "야딜",
    ["鸟D"] = "조드",
    ["鸟德"] = "조드",
    ["平衡德"] = "조드",
    ["德鲁伊"] = "드루",
    ["小德"] = "드루",
    ["ND"] = "회드",
    ["XD"] = "드루",

    -- Roles
    ["主T"] = "메인탱",
    ["副T"] = "서브탱",
    ["肉盾"] = "탱커",
    ["坦克"] = "탱커",
    ["大奶"] = "메인힐",
    ["主奶"] = "메인힐",
    ["副奶"] = "서브힐",
    ["奶妈"] = "힐러",
    ["治疗"] = "힐러",
    ["奶"] = "힐러",
    ["远程"] = "원딜",
    ["近战"] = "근딜",
    ["法系"] = "캐스터",
    ["物理"] = "물리딜",
    ["输出"] = "딜러",
    ["RDPS"] = "원딜",
    ["MDPS"] = "근딜",
    ["T"] = "탱",
    ["N"] = "힐",

    -- Dungeons (Classic + Turtle WoW)
    ["怒焰裂谷"] = "성난불길 협곡",
    ["怒焰"] = "성협",
    ["哀嚎洞窟"] = "통곡의 동굴",
    ["哀嚎"] = "통곡",
    ["死亡矿井"] = "죽음의 폐광",
    ["死矿"] = "폐광",
    ["影牙城堡"] = "그림자송곳니 성채",
    ["影牙"] = "그송",
    ["暴风城监狱"] = "스톰윈드 지하감옥",
    ["监狱"] = "지하감옥",
    ["黑暗深渊"] = "검은심연의 나락",
    ["诺莫瑞根"] = "놈리건",
    ["矮子本"] = "놈리건",
    ["剃刀沼泽"] = "가시덩굴 우리",
    ["剃刀高地"] = "가시덩굴 구릉",
    ["血色修道院"] = "붉은십자군 수도원",
    ["血色墓地"] = "붉십 묘지",
    ["血色图书馆"] = "붉십 도서관",
    ["血色军械库"] = "붉십 무기고",
    ["血色教堂"] = "붉십 예배당",
    ["血色"] = "붉십",
    ["奥达曼"] = "울다만",
    ["祖尔法拉克"] = "줄파락",
    ["祖尔"] = "줄파락",
    ["玛拉顿"] = "마라우돈",
    ["阿塔哈卡神庙"] = "가라앉은 사원",
    ["沉没的神庙"] = "가라앉은 사원",
    ["神庙"] = "사원",
    ["黑石深渊"] = "검은바위 나락",
    ["黑石塔上层"] = "검첨 상층",
    ["黑石塔下层"] = "검첨 하층",
    ["黑石塔"] = "검첨",
    ["黑上"] = "검첨 상층",
    ["黑下"] = "검첨 하층",
    ["厄运之锤"] = "혈투의 전장",
    ["厄运东"] = "혈장 동쪽",
    ["厄运西"] = "혈장 서쪽",
    ["厄运北"] = "혈장 북쪽",
    ["厄运"] = "혈장",
    ["斯坦索姆"] = "스트라솔름",
    ["亡灵区"] = "솔름 후문",
    ["血色区"] = "솔름 정문",
    ["通灵学院"] = "스칼로맨스",
    ["通灵"] = "스칼",
    ["新月林地"] = "초승달 숲",
    ["暴风城地牢"] = "스톰윈드 금고",
    ["吉尔尼斯城"] = "길니아스 시",
    ["吉尔尼斯"] = "길니아스",
    ["风暴废墟"] = "폭풍 폐허",
    ["憎恨熔炉"] = "증오의 용광로",
    ["龙喉据点"] = "용아귀 은신처",
    ["时光之穴"] = "시간의 동굴",
    ["黑色沼泽"] = "검은 늪",
    ["卡拉赞墓穴"] = "카라잔 지하묘지",

    -- Raids (Classic + Turtle WoW)
    ["熔火之心"] = "화산 심장부",
    ["黑龙门任务"] = "오닉시아 입장 퀘스트",
    ["黑龙妹"] = "오닉시아",
    ["黑龙MM"] = "오닉시아",
    ["黑龙巢穴"] = "오닉시아 둥지",
    ["黑龙"] = "오닉시아",
    ["黑翼之巢"] = "검은날개 둥지",
    ["黑翼"] = "검둥",
    ["祖尔格拉布"] = "줄구룹",
    ["祖格"] = "줄구룹",
    ["安其拉废墟"] = "안퀴 폐허",
    ["废墟"] = "안퀴 폐허",
    ["安其拉神庙"] = "안퀴 사원",
    ["安其拉"] = "안퀴라즈",
    ["纳克萨玛斯"] = "낙스라마스",
    ["下层卡拉赞"] = "카라잔 하층",
    ["卡拉赞下层"] = "카라잔 하층",
    ["10人卡拉赞"] = "카라잔 10인",
    ["卡下"] = "카라잔 하층",
    ["卡拉赞上层"] = "카라잔 상층(40인)",
    ["40人卡拉赞"] = "카라잔 40인",
    ["卡拉赞"] = "카라잔",
    ["翡翠圣殿"] = "에메랄드 성소",
    ["翡翠"] = "에메랄드 성소",
    ["KLZ"] = "카라잔",
    ["MC"] = "화심",
    ["BWL"] = "검둥",
    ["ZG"] = "줄구룹",
    ["AQ20"] = "안퀴 폐허",
    ["AQ40"] = "안퀴 사원",
    ["NAXX"] = "낙스",
    ["LKH"] = "카라잔 하층",

    -- Bosses, World Bosses & World Buffs
    ["世界BOSS"] = "필드 보스",
    ["世界boss"] = "필드 보스",
    ["世界BUFF"] = "월드 버프",
    ["世界buff"] = "월드 버프",
    ["龙头"] = "오닉 머리 버프",
    ["哈卡心"] = "학카르 버프",
    ["风歌花"] = "노래꽃",
    ["厄运BUFF"] = "혈장 버프",
    ["克尔苏加德"] = "켈투자드",
    ["老克"] = "켈투자드",
    ["拉格纳罗斯"] = "라그나로스",
    ["大螺丝"] = "라그나로스",
    ["奈法利安"] = "네파리안",
    ["奈法"] = "네파리안",
    ["克苏恩"] = "크툰",
    ["小克"] = "크툰",
    ["缝合怪"] = "패치워크",
    ["哈卡"] = "학카르",
    ["蓝龙"] = "아주어고스",
    ["绿龙"] = "녹용",
    ["卡扎克"] = "카자크",
    ["奥妮克希亚"] = "오닉시아",

    -- LFM / Raid / Economy / Group Slang
    ["求组"] = "파티 구함",
    ["来熟练"] = "숙련자 구함",
    ["熟练工"] = "숙련자",
    ["萌新"] = "초보",
    ["来个"] = "구함:",
    ["来"] = "구함",
    ["缺"] = "구함",
    ["差"] = "자리 남음",
    ["全通"] = "올킬",
    ["速刷"] = "속팟",
    ["速通"] = "스피드런",
    ["开组"] = "모집 시작",
    ["进组"] = "초대",
    ["退组"] = "파티 탈퇴",
    ["散团"] = "공대 해산",
    ["G团"] = "골팟",
    ["Roll团"] = "주사위팟",
    ["DKP团"] = "DKP 공대",
    ["AA团"] = "주사위팟",
    ["包团"] = "올분/독식",
    ["不分G"] = "골드 미분배",
    ["分G"] = "골드 분배",
    ["均分"] = "균등 분배",
    ["补贴"] = "보조금",
    ["老板"] = "손님",
    ["打工"] = "선수",
    ["起拍"] = "시작가",
    ["一口价"] = "즉시구매가",
    ["流拍"] = "유찰",
    ["带刷"] = "버스",
    ["求带"] = "버스 구함",
    ["单刷"] = "솔플",
    ["双刷"] = "2인팟",
    ["毛人"] = "닌자",
    ["毛团"] = "닌자 공대",
    ["黑G"] = "골드 먹튀",
    ["拉人"] = "소환",
    ["求拉"] = "소환 부탁",
    ["开门"] = "포탈",
    ["求开门"] = "포탈 부탁",
    ["做水"] = "물빵",
    ["发糖"] = "생석",
    ["没蓝了"] = "엠없음",
    ["没蓝"] = "엠없음",
    ["灭团"] = "전멸",
    ["团灭"] = "전멸",
    ["灭了"] = "전멸",
    ["引怪了"] = "애드남",
    ["引怪"] = "애드",
    ["拉住了"] = "어글 잡음",
    ["拉住"] = "어글 유지",
    ["起来"] = "부활",
    ["M我"] = "귓주세요",
    ["私聊"] = "귓말",
    ["大号"] = "본캐",
    ["小号"] = "부캐",
    ["满级"] = "만렙",
    ["重登"] = "재접",
    ["联盟"] = "얼라이언스",
    ["部落"] = "호드",
    ["金币"] = "골드",
    ["附魔"] = "마부",
    ["代工"] = "제작 대행",
    ["开锁"] = "자물쇠 따기",
    ["任务"] = "퀘스트",
    ["护送"] = "호위 퀘",
    ["精英"] = "정예",
    ["收"] = "삽니다",
    ["出"] = "팝니다",
    ["卖"] = "팝니다",
    ["买"] = "삽니다",
    ["886"] = "수고하세요",
    ["88"] = "수고하세요",
    ["110"] = "로머 조심",
    ["3Q"] = "감사합니다",
    ["999"] = "부활 부탁",
    ["M"] = "귓",
}

-- ============================================================================
-- SPANISH GLOSSARY (Chinese WoW slang / Pinyin / Dungeons / Classes -> Spanish)
-- ============================================================================
WoWTranslateGlossaryByLang.es = {
    -- Classes & Specs (Chinese + Pinyin acronyms)
    ["防战"] = "Guerrero Tanque",
    ["狂暴战"] = "Guerrero Furia",
    ["武器战"] = "Guerrero Armas",
    ["战士"] = "Guerrero",
    ["ZST"] = "Guerrero Tanque",
    ["KBZ"] = "Guerrero Furia",
    ["ZS"] = "Guerrero",
    ["冰法"] = "Mago Escarcha",
    ["火法"] = "Mago Fuego",
    ["奥法"] = "Mago Arcano",
    ["法师"] = "Mago",
    ["FS"] = "Mago",
    ["暗牧"] = "Sacerdote Sombras",
    ["神牧"] = "Sacerdote Sagrado",
    ["戒律牧"] = "Sacerdote Disciplina",
    ["牧师"] = "Sacerdote",
    ["AM"] = "Sacerdote Sombras",
    ["MS"] = "Sacerdote",
    ["防骑"] = "Paladín Tanque",
    ["奶骑"] = "Paladín Heal",
    ["惩戒骑"] = "Paladín Reprensión",
    ["圣骑士"] = "Paladín",
    ["骑士"] = "Paladín",
    ["QST"] = "Paladín Tanque",
    ["NQ"] = "Paladín Heal",
    ["QS"] = "Paladín",
    ["盗贼"] = "Pícaro",
    ["DZ"] = "Pícaro",
    ["生存猎"] = "Cazador Supervivencia",
    ["射击猎"] = "Cazador Puntería",
    ["兽王猎"] = "Cazador Bestias",
    ["猎人"] = "Cazador",
    ["开怪LR"] = "Cazador Pull",
    ["跳怪LR"] = "Cazador Skip",
    ["LR"] = "Cazador",
    ["术士"] = "Brujo",
    ["SS"] = "Brujo",
    ["奶萨"] = "Chamán Heal",
    ["电萨"] = "Chamán Elemental",
    ["增强萨"] = "Chamán Mejora",
    ["萨满"] = "Chamán",
    ["NS"] = "Chamán Heal",
    ["SM"] = "Chamán",
    ["奶德"] = "Druida Heal",
    ["熊T"] = "Druida Oso Tanque",
    ["熊德"] = "Druida Oso",
    ["猫D"] = "Druida Feral",
    ["猫德"] = "Druida Feral",
    ["鸟D"] = "Druida Equilibrio",
    ["鸟德"] = "Druida Equilibrio",
    ["平衡德"] = "Druida Equilibrio",
    ["德鲁伊"] = "Druida",
    ["小德"] = "Druida",
    ["ND"] = "Druida Heal",
    ["XD"] = "Druida",

    -- Roles
    ["主T"] = "Tanque Principal",
    ["副T"] = "Off-Tanque",
    ["肉盾"] = "Tanque",
    ["坦克"] = "Tanque",
    ["大奶"] = "Heal Principal",
    ["主奶"] = "Heal Principal",
    ["副奶"] = "Segundo Heal",
    ["奶妈"] = "Healer",
    ["治疗"] = "Healer",
    ["奶"] = "Healer",
    ["远程"] = "DPS Rango",
    ["近战"] = "DPS Melé",
    ["法系"] = "Caster",
    ["物理"] = "DPS Físico",
    ["输出"] = "DPS",
    ["RDPS"] = "DPS Rango",
    ["MDPS"] = "DPS Melé",
    ["T"] = "Tank",
    ["N"] = "Heal",

    -- Dungeons (Classic + Turtle WoW)
    ["怒焰裂谷"] = "Sima Ígnea",
    ["怒焰"] = "Sima Ígnea",
    ["哀嚎洞窟"] = "Cuevas de los Lamentos",
    ["哀嚎"] = "Cuevas de los Lamentos",
    ["死亡矿井"] = "Minas de la Muerte",
    ["死矿"] = "Minas de la Muerte",
    ["影牙城堡"] = "Castillo de Colmillo Oscuro",
    ["影牙"] = "Colmillo Oscuro",
    ["暴风城监狱"] = "Las Mazmorras",
    ["监狱"] = "Las Mazmorras",
    ["黑暗深渊"] = "Cavernas de Brazanegra",
    ["诺莫瑞根"] = "Gnomeregan",
    ["矮子本"] = "Gnomeregan",
    ["剃刀沼泽"] = "Horado Rajacieno",
    ["剃刀高地"] = "Zahurda Rajacieno",
    ["血色修道院"] = "Monasterio Escarlata",
    ["血色墓地"] = "Escarlata Cementerio",
    ["血色图书馆"] = "Escarlata Biblioteca",
    ["血色军械库"] = "Escarlata Armería",
    ["血色教堂"] = "Escarlata Catedral",
    ["血色"] = "Monasterio Escarlata",
    ["奥达曼"] = "Uldaman",
    ["祖尔法拉克"] = "Zul'Farrak",
    ["祖尔"] = "Zul'Farrak",
    ["玛拉顿"] = "Maraudon",
    ["阿塔哈卡神庙"] = "Templo Sumergido",
    ["沉没的神庙"] = "Templo Sumergido",
    ["神庙"] = "Templo Sumergido",
    ["黑石深渊"] = "BRD",
    ["黑石塔上层"] = "UBRS",
    ["黑石塔下层"] = "LBRS",
    ["黑石塔"] = "Cumbre de Roca Negra",
    ["黑上"] = "UBRS",
    ["黑下"] = "LBRS",
    ["厄运之锤"] = "La Masacre",
    ["厄运东"] = "DM Este",
    ["厄运西"] = "DM Oeste",
    ["厄运北"] = "DM Norte",
    ["厄运"] = "La Masacre",
    ["斯坦索姆"] = "Stratholme",
    ["亡灵区"] = "Strat No-Muertos",
    ["血色区"] = "Strat Vivo",
    ["通灵学院"] = "Scholomance",
    ["通灵"] = "Scholo",
    ["新月林地"] = "Arboleda Creciente",
    ["暴风城地牢"] = "Bóveda de Ventormenta",
    ["吉尔尼斯城"] = "Ciudad de Gilneas",
    ["吉尔尼斯"] = "Gilneas",
    ["风暴废墟"] = "Ruinas de la Tormenta",
    ["憎恨熔炉"] = "Cantera Forjaodio",
    ["龙喉据点"] = "Retiro Faucedraco",
    ["时光之穴"] = "Cavernas del Tiempo",
    ["黑色沼泽"] = "Ciénaga Negra",
    ["卡拉赞墓穴"] = "Cripta de Karazhan",

    -- Raids (Classic + Turtle WoW)
    ["熔火之心"] = "Núcleo de Magma (MC)",
    ["黑龙门任务"] = "Cadena de Onyxia",
    ["黑龙妹"] = "Onyxia",
    ["黑龙MM"] = "Onyxia",
    ["黑龙巢穴"] = "Guarida de Onyxia",
    ["黑龙"] = "Onyxia",
    ["黑翼之巢"] = "Guarida de Alanegra (BWL)",
    ["黑翼"] = "BWL",
    ["祖尔格拉布"] = "Zul'Gurub (ZG)",
    ["祖格"] = "ZG",
    ["安其拉废墟"] = "Ruinas de Ahn'Qiraj (AQ20)",
    ["废墟"] = "AQ20",
    ["安其拉神庙"] = "Templo de Ahn'Qiraj (AQ40)",
    ["安其拉"] = "Ahn'Qiraj",
    ["纳克萨玛斯"] = "Naxxramas",
    ["下层卡拉赞"] = "Karazhan Inferior (10)",
    ["卡拉赞下层"] = "Karazhan Inferior (10)",
    ["10人卡拉赞"] = "Karazhan 10",
    ["卡下"] = "Karazhan Inferior",
    ["卡拉赞上层"] = "Karazhan Superior (40)",
    ["40人卡拉赞"] = "Karazhan 40",
    ["卡拉赞"] = "Karazhan",
    ["翡翠圣殿"] = "Sagrario Esmeralda",
    ["翡翠"] = "Sagrario Esmeralda",
    ["KLZ"] = "Karazhan",
    ["LKH"] = "Karazhan Inferior",

    -- Bosses, World Bosses & World Buffs
    ["世界BOSS"] = "Jefe de Mundo",
    ["世界boss"] = "Jefe de Mundo",
    ["世界BUFF"] = "World Buff",
    ["世界buff"] = "World Buff",
    ["龙头"] = "Buff de Onyxia",
    ["哈卡心"] = "Buff de Hakkar",
    ["风歌花"] = "Flor de Cantaviento",
    ["厄运BUFF"] = "Buffs de DM",
    ["克尔苏加德"] = "Kel'Thuzad",
    ["老克"] = "Kel'Thuzad",
    ["拉格纳罗斯"] = "Ragnaros",
    ["大螺丝"] = "Ragnaros",
    ["奈法利安"] = "Nefarian",
    ["奈法"] = "Nefarian",
    ["克苏恩"] = "C'Thun",
    ["小克"] = "C'Thun",
    ["缝合怪"] = "Remendejo",
    ["哈卡"] = "Hakkar",
    ["蓝龙"] = "Azuregos",
    ["绿龙"] = "Dragones Verdes",
    ["卡扎克"] = "Kazzak",
    ["奥妮克希亚"] = "Onyxia",

    -- LFM / Raid / Economy / Group Slang
    ["求组"] = "Busco grupo",
    ["来熟练"] = "Busco con experiencia",
    ["熟练工"] = "con experiencia",
    ["萌新"] = "novato",
    ["来个"] = "Se busca",
    ["来"] = "Se busca",
    ["缺"] = "Falta",
    ["差"] = "Falta",
    ["全通"] = "Limpieza completa",
    ["速刷"] = "Run rápida",
    ["速通"] = "Run rápida",
    ["开组"] = "Armando grupo",
    ["进组"] = "Invitar",
    ["退组"] = "Salir del grupo",
    ["散团"] = "Disolver raid",
    ["G团"] = "Raid GDKP",
    ["Roll团"] = "Raid Roll",
    ["DKP团"] = "Raid DKP",
    ["AA团"] = "Raid Roll libre",
    ["包团"] = "Carry completo",
    ["不分G"] = "sin reparto de oro",
    ["分G"] = "reparto de oro",
    ["均分"] = "reparto equitativo",
    ["补贴"] = "bono",
    ["老板"] = "comprador",
    ["打工"] = "carry",
    ["起拍"] = "puja inicial",
    ["一口价"] = "compra directa",
    ["带刷"] = "Boost",
    ["求带"] = "Busco boost",
    ["单刷"] = "Solo run",
    ["双刷"] = "Duo run",
    ["毛人"] = "Ninja",
    ["毛团"] = "Raid ninja",
    ["黑G"] = "Robo de oro",
    ["拉人"] = "Invocar",
    ["求拉"] = "Por favor invocar",
    ["开门"] = "Portal",
    ["求开门"] = "Busco portal",
    ["做水"] = "Agua",
    ["发糖"] = "Piedra de salud",
    ["没蓝了"] = "Sin maná",
    ["没蓝"] = "Sin maná",
    ["灭团"] = "Wipe",
    ["团灭"] = "Wipe",
    ["灭了"] = "Wipe",
    ["引怪了"] = "Pull accidental",
    ["引怪"] = "Pull",
    ["拉住了"] = "Tengo aggro",
    ["拉住"] = "Mantener aggro",
    ["起来"] = "Levantarse",
    ["M我"] = "Susúrrame",
    ["私聊"] = "Susurro",
    ["大号"] = "Main",
    ["小号"] = "Alter",
    ["满级"] = "nivel máximo",
    ["重登"] = "Reloguear",
    ["联盟"] = "Alianza",
    ["部落"] = "Horda",
    ["金币"] = "oro",
    ["附魔"] = "Encantamiento",
    ["代工"] = "Crafteo",
    ["开锁"] = "Abrir cerraduras",
    ["任务"] = "Misión",
    ["护送"] = "Escolta",
    ["精英"] = "Élite",
    ["收"] = "Compro",
    ["出"] = "Vendo",
    ["卖"] = "Vendo",
    ["买"] = "Compro",
    ["886"] = "Adiós",
    ["88"] = "Adiós",
    ["110"] = "Cuidado patrulla",
    ["3Q"] = "Gracias",
    ["999"] = "Revíveme por favor",
    ["M"] = "Susurro",
}

-- ============================================================================
-- ENGLISH -> KOREAN GAMING ABBREVIATIONS (case-insensitive whole-word match)
-- ============================================================================
WoWTranslateGlossaryByLang.en_ko = {
    ["lfm"]   = "파티 모집",
    ["lfg"]   = "파티 구함",
    ["wts"]   = "팝니다",
    ["wtb"]   = "삽니다",
    ["wtt"]   = "교환합니다",
    ["pst"]   = "귓말 주세요",
    ["oom"]   = "엠없음",
    ["brb"]   = "잠시 자리비움",
    ["bio"]   = "화장실 잠깐",
    ["pug"]   = "막공",
    ["sr"]    = "소프트 예약",
    ["hr"]    = "하드 예약",
    ["ms>os"] = "주특 우선",
    ["bis"]   = "졸업템",
    ["summ"]  = "소환",
    ["rez"]   = "부활",
    ["res"]   = "부활",
    ["mt"]    = "메인탱",
    ["ot"]    = "서브탱",
    ["rl"]    = "공장",
    ["ty"]    = "감사합니다",
    ["tyvm"]  = "정말 감사합니다",
    ["np"]    = "천만에요",
    ["gz"]    = "축하합니다",
    ["grats"] = "축하합니다",
    ["mb"]    = "제 실수",
    ["inv"]   = "초대 부탁",
}

-- ============================================================================
-- OUTGOING GLOSSARIES (KO -> EN/ZH and ES -> EN/ZH)
-- ============================================================================
WoWTranslateGlossaryByLang.out_ko_en = {
    ["방전"] = "Prot Warrior",
    ["분전"] = "Fury Warrior",
    ["무전"] = "Arms Warrior",
    ["전사"] = "Warrior",
    ["냉법"] = "Frost Mage",
    ["화법"] = "Fire Mage",
    ["법사"] = "Mage",
    ["암사"] = "Shadow Priest",
    ["신사"] = "Holy Priest",
    ["수사"] = "Disc Priest",
    ["사제"] = "Priest",
    ["보기"] = "Prot Paladin",
    ["신기"] = "Holy Paladin",
    ["징기"] = "Ret Paladin",
    ["성기사"] = "Paladin",
    ["도적"] = "Rogue",
    ["냥꾼"] = "Hunter",
    ["흑마"] = "Warlock",
    ["복술"] = "Resto Shaman",
    ["정술"] = "Ele Shaman",
    ["고술"] = "Enh Shaman",
    ["주술사"] = "Shaman",
    ["회드"] = "Resto Druid",
    ["야탱"] = "Bear Tank",
    ["야딜"] = "Feral Druid",
    ["조드"] = "Boomkin",
    ["드루"] = "Druid",
    ["메인탱"] = "MT",
    ["서브탱"] = "OT",
    ["탱커"] = "Tank",
    ["탱"] = "Tank",
    ["힐러"] = "Healer",
    ["힐"] = "Heal",
    ["원딜"] = "Ranged DPS",
    ["근딜"] = "Melee DPS",
    ["딜러"] = "DPS",
    ["화심"] = "MC",
    ["검둥"] = "BWL",
    ["줄구룹"] = "ZG",
    ["안퀴 폐허"] = "AQ20",
    ["안퀴 사원"] = "AQ40",
    ["낙스"] = "Naxx",
    ["오닉시아"] = "Onyxia",
    ["카라잔 하층"] = "Lower Kara",
    ["카라잔"] = "Karazhan",
    ["에메랄드 성소"] = "Emerald Sanctum",
    ["검첨 상층"] = "UBRS",
    ["검첨 하층"] = "LBRS",
    ["스칼"] = "Scholo",
    ["스트라솔름"] = "Strat",
    ["붉십"] = "SM",
    ["골팟"] = "GDKP",
    ["주사위팟"] = "Roll run",
    ["막공"] = "PUG",
    ["올킬"] = "full clear",
    ["속팟"] = "speed run",
    ["구함"] = "LFM",
    ["파티 구함"] = "LFG",
    ["귓말"] = "PST",
    ["귓주세요"] = "PST",
    ["소환"] = "summon",
    ["포탈"] = "portal",
    ["물빵"] = "water/food",
    ["생석"] = "healthstone",
    ["엠없음"] = "OOM",
    ["전멸"] = "wipe",
    ["부활"] = "res",
    ["팝니다"] = "WTS",
    ["삽니다"] = "WTB",
}

WoWTranslateGlossaryByLang.out_ko_zh = {
    ["방전"] = "防战",
    ["분전"] = "狂暴战",
    ["전사"] = "战士",
    ["법사"] = "法师",
    ["암사"] = "暗牧",
    ["사제"] = "牧师",
    ["보기"] = "防骑",
    ["신기"] = "奶骑",
    ["성기사"] = "圣骑士",
    ["도적"] = "盗贼",
    ["냥꾼"] = "猎人",
    ["흑마"] = "术士",
    ["복술"] = "奶萨",
    ["정술"] = "电萨",
    ["주술사"] = "萨满",
    ["회드"] = "奶德",
    ["야탱"] = "熊T",
    ["조드"] = "鸟D",
    ["드루"] = "德鲁伊",
    ["탱커"] = "坦克",
    ["탱"] = "T",
    ["힐러"] = "治疗",
    ["힐"] = "奶",
    ["딜러"] = "DPS",
    ["화심"] = "MC",
    ["검둥"] = "黑翼",
    ["줄구룹"] = "祖格",
    ["안퀴 폐허"] = "废墟",
    ["안퀴 사원"] = "安其拉神庙",
    ["낙스"] = "NAXX",
    ["오닉시아"] = "黑龙",
    ["카라잔 하층"] = "下层卡拉赞",
    ["카라잔"] = "卡拉赞",
    ["에메랄드 성소"] = "翡翠圣殿",
    ["검첨 상층"] = "黑上",
    ["검첨 하층"] = "黑下",
    ["스칼"] = "通灵",
    ["스트라솔름"] = "斯坦索姆",
    ["붉십"] = "血色",
    ["골팟"] = "G团",
    ["올킬"] = "全通",
    ["속팟"] = "速刷",
    ["구함"] = "来",
    ["파티 구함"] = "求组",
    ["귓말"] = "M我",
    ["소환"] = "拉人",
    ["포탈"] = "开门",
    ["물빵"] = "做水",
    ["생석"] = "发糖",
    ["엠없음"] = "没蓝了",
    ["전멸"] = "灭团",
    ["팝니다"] = "出",
    ["삽니다"] = "收",
}

WoWTranslateGlossaryByLang.out_es_en = {
    ["guerrero tanque"] = "Prot Warrior",
    ["guerrero furia"] = "Fury Warrior",
    ["guerrero"] = "Warrior",
    ["mago"] = "Mage",
    ["sacerdote sombras"] = "Shadow Priest",
    ["sacerdote"] = "Priest",
    ["paladin tanque"] = "Prot Paladin",
    ["paladín tanque"] = "Prot Paladin",
    ["paladin"] = "Paladin",
    ["paladín"] = "Paladin",
    ["picaro"] = "Rogue",
    ["pícaro"] = "Rogue",
    ["cazador"] = "Hunter",
    ["brujo"] = "Warlock",
    ["chaman"] = "Shaman",
    ["chamán"] = "Shaman",
    ["druida"] = "Druid",
    ["tanque"] = "Tank",
    ["sanador"] = "Healer",
    ["busco grupo"] = "LFG",
    ["busco gente"] = "LFM",
    ["se busca"] = "LFM",
    ["falta"] = "need",
    ["faltan"] = "need",
    ["susurrame"] = "PST",
    ["susúrrame"] = "PST",
    ["invocar"] = "summon",
    ["sin mana"] = "OOM",
    ["sin maná"] = "OOM",
    ["revivir"] = "res",
    ["vendo"] = "WTS",
    ["compro"] = "WTB",
    ["cambio"] = "WTT",
}

WoWTranslateGlossaryByLang.out_es_zh = {
    ["guerrero tanque"] = "防战",
    ["guerrero furia"] = "狂暴战",
    ["guerrero"] = "战士",
    ["mago"] = "法师",
    ["sacerdote sombras"] = "暗牧",
    ["sacerdote"] = "牧师",
    ["paladin tanque"] = "防骑",
    ["paladín tanque"] = "防骑",
    ["paladin"] = "圣骑士",
    ["paladín"] = "圣骑士",
    ["picaro"] = "盗贼",
    ["pícaro"] = "盗贼",
    ["cazador"] = "猎人",
    ["brujo"] = "术士",
    ["chaman"] = "萨满",
    ["chamán"] = "萨满",
    ["druida"] = "德鲁伊",
    ["tanque"] = "T",
    ["sanador"] = "治疗",
    ["healer"] = "治疗",
    ["busco grupo"] = "求组",
    ["busco gente"] = "来人",
    ["se busca"] = "来",
    ["falta"] = "缺",
    ["faltan"] = "缺",
    ["susurrame"] = "M我",
    ["susúrrame"] = "M我",
    ["invocar"] = "拉人",
    ["portal"] = "开门",
    ["sin mana"] = "没蓝了",
    ["sin maná"] = "没蓝了",
    ["vendo"] = "出",
    ["compro"] = "收",
}

-- ============================================================================
-- ENGLISH -> SPANISH GAMING ABBREVIATIONS (case-insensitive whole-word match)
-- ============================================================================
WoWTranslateGlossaryByLang.en_es = {
    ["lfm"]   = "Busco gente para",
    ["lfg"]   = "Busco grupo para",
    ["wts"]   = "Vendo",
    ["wtb"]   = "Compro",
    ["wtt"]   = "Cambio",
    ["pst"]   = "susúrrame",
    ["oom"]   = "sin maná",
    ["brb"]   = "vuelvo enseguida",
    ["bio"]   = "pausa rápida",
    ["pug"]   = "grupo random",
    ["sr"]    = "Soft Reserve",
    ["hr"]    = "Hard Reserve",
    ["ms>os"] = "Main Spec > Off Spec",
    ["bis"]   = "BiS",
    ["summ"]  = "invocar",
    ["rez"]   = "revivir",
    ["res"]   = "revivir",
    ["mt"]    = "Tanque Principal",
    ["ot"]    = "Off-Tanque",
    ["rl"]    = "Líder de Raid",
    ["ty"]    = "gracias",
    ["tyvm"]  = "muchas gracias",
    ["np"]    = "de nada",
    ["gz"]    = "felicidades",
    ["grats"] = "felicidades",
    ["mb"]    = "mala mía",
    ["inv"]   = "invita",
}

-- ============================================================================
-- PREPROCESSING FOR NON-ENGLISH TARGETS (X=Y party notation & currency)
-- ============================================================================
function WoWTranslate_PreprocessForLang(text, lang)
    if not text or text == "" or not lang then return text end
    local out = text
    if lang == "ko" then
        out = string.gsub(out, "(%d+)=(%d+)", function(a, b)
            local na, nb = tonumber(a), tonumber(b)
            if na and nb and na >= 1 and nb >= 1 and (na + nb) <= 40 then
                return na .. "/" .. (na + nb) .. " (" .. nb .. "명 구함)"
            end
            return a .. "=" .. b
        end)
        out = string.gsub(out, "(%d+)[Gg]", "%1골드")
        out = string.gsub(out, "(%d+)[Yy]", "%1실버")
    elseif lang == "es" then
        out = string.gsub(out, "(%d+)=(%d+)", function(a, b)
            local na, nb = tonumber(a), tonumber(b)
            if na and nb and na >= 1 and nb >= 1 and (na + nb) <= 40 then
                return na .. "/" .. (na + nb) .. " (faltan " .. nb .. ")"
            end
            return a .. "=" .. b
        end)
        out = string.gsub(out, "(%d+)[Gg]", "%1 oro")
        out = string.gsub(out, "(%d+)[Yy]", "%1 plata")
    end
    return out
end

-- ============================================================================
-- MULTI-LANGUAGE GLOSSARY MATCHER + PLACEHOLDER PROTECTION
-- ============================================================================
local langSortedKeysCache = {}

local function IsAsciiAlnum(b)
    return b and ((b >= 48 and b <= 57) or (b >= 65 and b <= 90) or (b >= 97 and b <= 122))
end

local function ResolveGlossaryTableKey(targetLang, sourceLang)
    if sourceLang == "en" and targetLang == "es" then
        return "en_es", true
    end
    if sourceLang == "en" and targetLang == "ko" then
        return "en_ko", true
    end
    if sourceLang == "ko" and targetLang == "en" then
        return "out_ko_en", false
    end
    if sourceLang == "es" and targetLang == "en" then
        return "out_es_en", true
    end
    if WoWTranslateGlossaryByLang[targetLang] then
        return targetLang, false
    end
    return nil, false
end

local function ResolveOutGlossaryTableKey(fromLang, toLang)
    if fromLang == "ko" and toLang == "en" then return "out_ko_en", false end
    if fromLang == "ko" and toLang == "zh" then return "out_ko_zh", false end
    if fromLang == "es" and toLang == "en" then return "out_es_en", true end
    if fromLang == "es" and toLang == "zh" then return "out_es_zh", true end
    return nil, false
end

local function GetLangSortedKeys(tableKey)
    local tbl = WoWTranslateGlossaryByLang[tableKey]
    if not tbl then return nil end
    if not langSortedKeysCache[tableKey] then
        local keys = {}
        for k in pairs(tbl) do
            table.insert(keys, k)
        end
        table.sort(keys, function(a, b)
            local la, lb = string.len(a), string.len(b)
            if la ~= lb then return la > lb end
            return a < b
        end)
        langSortedKeysCache[tableKey] = keys
    end
    return langSortedKeysCache[tableKey], tbl
end

function WoWTranslate_HasLangGlossary(targetLang, sourceLang)
    local tk = ResolveGlossaryTableKey(targetLang, sourceLang)
    return tk ~= nil
end

function WoWTranslate_CheckLangGlossaryExact(text, targetLang, sourceLang)
    if not text or not targetLang then return nil, nil end
    local tk, caseInsensitive = ResolveGlossaryTableKey(targetLang, sourceLang)
    if not tk then return nil, nil end
    local tbl = WoWTranslateGlossaryByLang[tk]
    if not tbl then return nil, nil end
    local trimmed = string.gsub(text, "^%s+", "")
    trimmed = string.gsub(trimmed, "%s+$", "")
    local lookup = caseInsensitive and string.lower(trimmed) or trimmed
    local exact = tbl[lookup]
    if exact then
        return exact, "glossary_exact_" .. tk
    end
    return nil, nil
end

local function RunGlossaryMatch(text, tableKey, caseInsensitive, withItemPivot)
    local sortedKeys, tbl = GetLangSortedKeys(tableKey)
    if not sortedKeys or not tbl then return nil, nil, nil end

    local searchText = caseInsensitive and string.lower(text) or text
    local matches = {}
    local textLen = string.len(text)

    -- Optional Chinese item-name pivot (ZH -> official EN item name so Google translates
    -- item names accurately into KO/ES instead of translating Chinese literally)
    if withItemPivot and WoWTranslate_FindItemNames then
        local items = WoWTranslate_FindItemNames(text, true)
        if items then
            for i = 1, table.getn(items) do
                local it = items[i]
                it.isItem = true
                table.insert(matches, it)
            end
        end
    end

    for _, key in ipairs(sortedKeys) do
        local keyLen = string.len(key)
        local requireBoundary = caseInsensitive
        if not requireBoundary and keyLen <= 3 then
            requireBoundary = true
            for i = 1, keyLen do
                if string.byte(key, i) > 127 then
                    requireBoundary = false
                    break
                end
            end
        end

        local pos = 1
        while pos <= textLen do
            local startPos, endPos = string.find(searchText, key, pos, true)
            if not startPos then break end

            local ok = true
            if requireBoundary then
                local before = startPos > 1 and string.byte(searchText, startPos - 1) or nil
                local after  = endPos < textLen and string.byte(searchText, endPos + 1) or nil
                if IsAsciiAlnum(before) or IsAsciiAlnum(after) then
                    ok = false
                end
            end

            if ok then
                for _, m in ipairs(matches) do
                    if startPos <= m.endPos and endPos >= m.startPos then
                        ok = false
                        break
                    end
                end
            end

            if ok then
                table.insert(matches, {
                    startPos    = startPos,
                    endPos      = endPos,
                    replacement = tbl[key],
                    startsWide  = string.byte(text, startPos) > 127,
                    endsWide    = string.byte(text, endPos) > 127,
                })
            end

            pos = endPos + 1
        end
    end

    if table.getn(matches) == 0 then
        return nil, nil, nil
    end

    table.sort(matches, function(a, b) return a.startPos < b.startPos end)

    local directParts = {}
    local protParts = {}
    local placeholders = {}
    local phIndex = 0
    local lastEnd = 0
    local prev = nil

    local function pushDirect(str, isRepl, startsWide, endsWide)
        if prev and str ~= "" then
            local pe = string.byte(prev.text, string.len(prev.text))
            local ns = string.byte(str, 1)
            if pe ~= 32 and ns ~= 32 then
                if (prev.isRepl and isRepl)
                   or (prev.isRepl and (IsAsciiAlnum(ns) or prev.endsWide))
                   or (isRepl and (IsAsciiAlnum(pe) or startsWide)) then
                    table.insert(directParts, " ")
                end
            end
        end
        table.insert(directParts, str)
        if str ~= "" then prev = { text = str, isRepl = isRepl, endsWide = endsWide } end
    end

    for _, m in ipairs(matches) do
        if m.startPos > lastEnd + 1 then
            local rawSpan = string.sub(text, lastEnd + 1, m.startPos - 1)
            pushDirect(rawSpan, false, false, false)
            table.insert(protParts, rawSpan)
        end
        pushDirect(m.replacement, true, m.startsWide, m.endsWide)
        if m.isItem then
            -- Let Google translate official EN item name into target language
            table.insert(protParts, " " .. m.replacement .. " ")
        else
            phIndex = phIndex + 1
            placeholders[phIndex] = m.replacement
            table.insert(protParts, " http://gl.wt/" .. phIndex .. " ")
        end
        lastEnd = m.endPos
    end
    if lastEnd < textLen then
        local tail = string.sub(text, lastEnd + 1)
        pushDirect(tail, false, false, false)
        table.insert(protParts, tail)
    end

    return table.concat(directParts, ""), table.concat(protParts, ""), (phIndex > 0 and placeholders or nil)
end

-- Returns: directText, protectedText, placeholders
function WoWTranslate_CheckLangGlossaryPartial(text, targetLang, sourceLang)
    if not text or not targetLang then return nil, nil, nil end
    local tk, caseInsensitive = ResolveGlossaryTableKey(targetLang, sourceLang)
    if not tk then return nil, nil, nil end
    local withItemPivot = (not caseInsensitive) and (targetLang == "ko" or targetLang == "es")
    return RunGlossaryMatch(text, tk, caseInsensitive, withItemPivot)
end

-- Outgoing KO/ES glossary helper (KO/ES -> EN/ZH)
function WoWTranslate_CheckOutLangGlossary(text, fromLang, toLang)
    if not text or not fromLang or not toLang then return nil, nil, nil end
    local tk, caseInsensitive = ResolveOutGlossaryTableKey(fromLang, toLang)
    if not tk then return nil, nil, nil end
    return RunGlossaryMatch(text, tk, caseInsensitive, false)
end

-- Restore "http://gl.wt/N" placeholders in Google Translate output back to exact glossary terms.
function WoWTranslate_RestoreGlossaryPlaceholders(text, placeholders)
    if not text or not placeholders then return text end
    local out = string.gsub(text, "https?://gl%.wt/(%d+)", function(idxStr)
        local val = placeholders[tonumber(idxStr)]
        return val or ("http://gl.wt/" .. idxStr)
    end)
    -- Fallback if translator stripped the http:// scheme
    out = string.gsub(out, "gl%.wt/(%d+)", function(idxStr)
        local val = placeholders[tonumber(idxStr)]
        return val or ("gl.wt/" .. idxStr)
    end)
    out = string.gsub(out, "%s+", " ")
    out = string.gsub(out, "^%s+", "")
    out = string.gsub(out, "%s+$", "")
    return out
end
