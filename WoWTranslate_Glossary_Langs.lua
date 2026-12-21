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
    -- Vanilla / Classic / Turtle WoW expansion
    ["XT"] = "야탱",
    ["能拉"] = "소환 가능",
    ["本地"] = "근처",
    ["XY团"] = "소원팟 (SR)",
    ["许愿团"] = "소원팟 (SR)",
    ["H翡翠"] = "에메랄드 성소",
    ["母猴"] = "나무구렁 요새",
    ["木喉"] = "나무구렁 요새",
    ["小树林"] = "초승달 숲",
    ["菜市场"] = "증오의 용광로",
    ["菜刀队"] = "밀리 클리브 파티",
    ["法刀队"] = "캐스터 광역 파티",
    ["爆本了"] = "인던 횟수 초과",
    ["爆本"] = "인던 제한",
    ["卡视角"] = "시야 꺾기 (LoS)",
    ["跳怪"] = "패스",
    ["卡脱战"] = "전투 풀기",
    ["黑CD"] = "귀속 망함",
    ["染CD"] = "인던 귀속됨",
    ["重置副本"] = "인던 초기화",
    ["清小怪"] = "쫄 정리",
    ["三大本"] = "3대 인던",
    ["三大毕业"] = "레이드 준비 졸업",
    ["完美贡品"] = "혈장 북쪽 공물",
    ["破甲"] = "방어구 가르기",
    ["冰箱"] = "얼음 방패",
    ["战复"] = "전투 부활",
    ["激活"] = "정신 자극",
    ["干涉"] = "성스러운 중재",
    ["假死"] = "죽은 척하기",
    ["风怒图腾"] = "질풍 토템",
    ["风怒"] = "질풍",
    ["圣疗"] = "신의 축복",
    ["化石合剂"] = "석화의 영약",
    ["自由行动"] = "자유 의지 물약",
    ["世界祝福"] = "월드 버프",
    ["赞达拉之魂"] = "잔달라의 영혼",
    ["轻歌花"] = "노래꽃",
    ["国家队"] = "고정 전장팀",
    ["野队"] = "막공",
    ["守尸"] = "시체 지키기",
    ["蹲尸"] = "시체 지키기",
    -- Vanilla / Classic PvP & Battleground callouts
    ["扛旗"] = "깃발 운반",
    ["护旗"] = "깃수 호위",
    ["打旗"] = "적 깃수 점사",
    ["交旗"] = "깃발 반납",
    ["中场"] = "중앙",
    ["旗室"] = "깃방",
    ["压墓地"] = "무덤 압박",
    ["伐木场"] = "제재소",
    ["矿洞"] = "광산",
    ["兽栏"] = "마구간",
    ["铁匠铺"] = "대장간",
    ["农场"] = "농장",
    ["开旗"] = "거점 점령",
    ["守点"] = "거점 수비",
    ["偷点"] = "몰래 점령",
    ["回防"] = "복귀 수비",
    ["告急"] = "지원 요청",
    ["烧塔"] = "경비탑 파괴",
    ["开塔"] = "경비탑 점령",
    ["对冲"] = "맞달리기",
    ["集火"] = "점사",
    ["转火"] = "타겟 전환",
    ["控奶"] = "힐러 메즈",
    ["卡柱子"] = "기둥 시야 차단",
    ["交章"] = "급장 빠짐",
    ["无章"] = "급장 없음",
    ["递减"] = "점감",
    ["残血"] = "딸피",
    ["丝血"] = "개피",
    ["骗打断"] = "훼이크 시전",
    ["铁皮手雷"] = "철제 수류탄",
    ["潮汐咒符"] = "조수의 부적",
    ["火箭靴"] = "로켓 장화",
    -- Vanilla / Classic & Turtle WoW full audit sync
    ["点名"] = "대상 지정",
    ["分摊"] = "데미지 분산",
    ["放慢"] = "딜 컷",
    ["猛抽"] = "극딜",
    ["爆发"] = "쿨기 극딜",
    ["斩杀阶段"] = "마무리 단계",
    ["断条"] = "시전 차단",
    ["背对人群"] = "본진 반대쪽 고정",
    ["躲AOE"] = "광역기 회피",
    ["转阶段"] = "페이즈 전환",
    ["吃喝"] = "탐(음식/물)",
    ["拉糖"] = "생명석 소환",
    ["绑灵魂石"] = "영혼석",
    ["宁神"] = "평정의 사격",
    ["拉一波"] = "몰이 풀링",
    ["A怪"] = "광역 몰이",
    ["OT了"] = "어글 튐",
    ["倒T"] = "탱커 사망",
    ["虚弱复活"] = "무덤 부활",
    ["黑暗符文"] = "어둠의 룬",
    ["猫鼬"] = "살쾡이의 비약",
    ["大火抗"] = "상급 화염 보호 물약",
    ["大自抗"] = "상급 자연 보호 물약",
    ["大冰抗"] = "상급 냉기 보호 물약",
    ["大暗抗"] = "상급 암흑 보호 물약",
    ["无敌药水"] = "제한된 무적 물약",
    ["代工费"] = "제작비",
    ["自带材料"] = "재료 지참",
    ["点奥金"] = "아케이나이트 변환",
    ["洗月布"] = "달빛옷감 쿨",
    ["卖CD"] = "전문기술 쿨 판매",
    ["千金马"] = "빠른 탈것(100%)",
    ["黑手"] = "똥손",
    ["红手"] = "금손",
    ["摸尸体"] = "룻하기",
    ["顶价"] = "가격 올리기",
    ["分金"] = "골드 분배",
    ["黑装备"] = "닌자(템 먹튀)",
    ["速推"] = "스피드런",
    ["坐牢"] = "트라이 지옥",
    ["跳车"] = "탈주",
    ["门任务"] = "입장 퀘스트",
    ["换位面"] = "위상 이동",
    ["炉石"] = "귀환석",
    ["帐篷"] = "텐트(휴식 경험치)",
    ["搭帐篷"] = "텐트 설치",
    ["一命"] = "하드코어",
    ["吃席"] = "사망(RIP)",
    ["双倍经验"] = "휴식 경험치",
    ["幻化"] = "형상변환",
    ["双天赋"] = "이중 특성",
    ["跨阵营"] = "진영 통합",
    ["决斗"] = "결투",
    ["刷荣誉"] = "명예작",
    ["战场节日"] = "전장 주간",
    ["火箭头"] = "고블린 로켓 투구",
    ["副本刷牙"] = "그림자송곳니 성채 파밍",
    ["刷牙队"] = "그림자송곳니 성채 팟",
    ["带刷牙"] = "그림자송곳니 성채 버스",
    ["刷影牙"] = "그림자송곳니 성채 파밍",
    ["银行"] = "은행",
    ["硬核"] = "하드코어",
    ["血色武器库"] = "수도원 무기고",
    ["STSM后门"] = "스트라솔름 후문(언데드)",
    ["STSM前门"] = "스트라솔름 정문(십자군)",
    ["拍卖行"] = "경매장",
    ["奶茶"] = "밀크티",
    ["酸奶"] = "요거트",
    ["贴奶"] = "힐러 마크",
    ["求奶"] = "힐러 구함",
    ["缺奶"] = "힐러 구함",
    ["缺T"] = "탱커 구함",
    ["缺人"] = "파티원 구함",
    ["牛奶"] = "우유",
    ["奶奶"] = "할머니",
    ["奶补"] = "힐러 보조금",
    ["自由行动药水"] = "자유 의지 물약",
    ["秘银矿"] = "미스릴 광석",
    ["瑟银矿"] = "토륨 광석",
    ["毕业装备"] = "졸업템",
    ["黑手饰物"] = "블랙핸드의 장신구",
    ["雷德黑手"] = "렌드 블랙핸드 (검첨)",
    ["太黑手"] = "드랍운 최악",
    ["真黑手"] = "드랍운 최악",
    ["手黑"] = "똥손",
    -- Deep-search CN -> KO expansion: Raid Bosses & Naxx Wings
    ["嘉顿男爵"] = "남작 게돈 (화심)",
    ["嘉顿"] = "게돈 (화심)",
    ["老狗"] = "마그마다르 (화심)",
    ["小红龙"] = "벨라스트라즈 (검둥)",
    ["多彩狗"] = "크로마구스 (검둥)",
    ["七狗"] = "크로마구스 (검둥)",
    ["老奈"] = "네파리안 (검둥)",
    ["黑龙妹妹"] = "오닉시아",
    ["黑龙公主"] = "오닉시아",
    ["虎王"] = "대사제 데칼 (줄구룹)",
    ["血领主"] = "혈군주 만도키르 (줄구룹)",
    ["豹女"] = "대여사제 알로크 (줄구룹)",
    ["蛇女"] = "대사제 베녹시스 (줄구룹)",
    ["鱼王"] = "가즈란카 (줄구룹)",
    ["无疤者"] = "무적의 오시리안 (안퀴20)",
    ["奥斯里安"] = "오시리안 (안퀴20)",
    ["三宝"] = "벌레 3형제 (안퀴40)",
    ["哈霍兰"] = "공주 후후란 (안퀴40)",
    ["软泥"] = "비시디우스 (안퀴40)",
    ["双子"] = "쌍둥이 제왕 (안퀴40)",
    ["帕维"] = "패치워크 (낙스)",
    ["小强"] = "아눕레칸 (낙스)",
    ["黑女巫"] = "귀부인 팰리나 (낙스)",
    ["大蜘蛛"] = "맥스나 (낙스)",
    ["收割者"] = "영혼 착취자 고딕 (낙스)",
    ["瘟疫使者"] = "역병술사 노스 (낙스)",
    ["诺斯"] = "노스 (낙스)",
    ["希尔盖"] = "부정의 헤이건 (낙스)",
    ["跳舞男"] = "헤이건 (낙스)",
    ["孢子男"] = "로데브 (낙스)",
    ["电男"] = "타디우스 (낙스)",
    ["狗王"] = "글루스 (낙스)",
    ["4DK"] = "4기사단 (낙스)",
    ["冰龙"] = "사피론 (낙스)",
    ["四绿龙"] = "악몽의 용 (필드보스)",
    ["蜘蛛区"] = "거미 지구 (낙스)",
    ["瘟疫区"] = "역병 지구 (낙스)",
    ["军事区"] = "군사 지구 (낙스)",
    ["构造区"] = "누더기골렘 지구 (낙스)",
    ["血色狗男女"] = "모그레인/화이트메인 (수도원)",
    -- Cities, Zones, Portals & Turtle WoW Instances
    ["暴风城"] = "스톰윈드",
    ["铁炉堡"] = "아이언포지",
    ["达纳苏斯"] = "다르나서스",
    ["奥格瑞玛"] = "오그리마",
    ["雷霆崖"] = "썬더 블러프",
    ["幽暗城"] = "언더시티",
    ["藏宝海湾"] = "무법항",
    ["棘齿城"] = "톱니항",
    ["加基森"] = "가젯잔",
    ["永望镇"] = "눈망루 마을",
    ["热砂港"] = "스팀휘들 항구",
    ["荆棘谷"] = "가시덤불 골짜기",
    ["冬泉谷"] = "여명의 설원",
    ["东瘟疫"] = "동부 역병지대",
    ["西瘟疫"] = "서부 역병지대",
    ["费伍德"] = "악령의 숲",
    ["环形山"] = "운고로 분화구",
    ["希利苏斯"] = "실리더스",
    ["艾萨拉"] = "아즈샤라",
    ["灼热峡谷"] = "이글거리는 협곡",
    ["燃烧平原"] = "불타는 평원",
    ["诅咒之地"] = "저주받은 땅",
    ["暮色森林"] = "그늘숲",
    ["赤脊山"] = "붉은마루 산맥",
    ["西部荒野"] = "서부 몰락지대",
    ["湿地"] = "저습지",
    ["阿拉希高地"] = "아라시 고원",
    ["希尔斯布莱德"] = "힐스브래드 구릉지",
    ["银松森林"] = "은빛소나무 숲",
    ["贫瘠之地"] = "불모의 땅",
    ["千针石林"] = "버섯구름 봉우리",
    ["灰谷"] = "잿빛 골짜기",
    ["黑海岸"] = "어둠의 해안",
    ["菲拉斯"] = "페랄라스",
    ["辛特兰"] = "동부 내륙지",
    ["悲伤沼泽"] = "슬픔의 늪",
    ["尘泥沼泽"] = "먼지진흙 습지대",
    ["荒芜之地"] = "황야의 땅",
    ["凄凉之地"] = "잊혀진 땅",
    ["逆风小径"] = "저승바람 고개",
    ["暴风门"] = "스톰윈드 포탈",
    ["铁炉堡门"] = "아이언포지 포탈",
    ["达纳苏斯门"] = "다르나서스 포탈",
    ["奥格门"] = "오그리마 포탈",
    ["幽暗门"] = "언더시티 포탈",
    ["雷霆崖门"] = "썬더 블러프 포탈",
    ["卡40"] = "카라잔 40인",
    ["大监狱"] = "스톰윈드 지하금고",
    ["KLZ墓穴"] = "카라잔 지하납골당",
    ["风角峡谷"] = "바람뿔 협곡",
    ["霜鬃谷"] = "서리갈기 골짜기",
    ["龙爪居所"] = "용아귀 은신처",
    -- Consumables, Flasks, Enchants & Materials
    ["泰坦合剂"] = "티탄의 영약",
    ["超能合剂"] = "강력한 마력의 영약",
    ["精炼智慧"] = "순수한 지혜의 영약",
    ["巨人药剂"] = "거인의 비약",
    ["冬泉火酒"] = "겨울눈 화주",
    ["火酒"] = "겨울눈 화주",
    ["魂能之力"] = "주주 힘",
    ["魂能之击"] = "주주 전투력",
    ["大奥抗"] = "상급 비전 보호 물약",
    ["滋补药剂"] = "복원의 물약",
    ["强效奥法"] = "상급 신비의 비약",
    ["暗影之力"] = "암흑 강화의 비약",
    ["屠魔药剂"] = "악마 사냥의 비약",
    ["迅捷药水"] = "신속의 물약",
    ["隐形药水"] = "투명 물약",
    ["夜龙之息"] = "어둠용의 숨결",
    ["恶魔符文"] = "악마의 룬",
    ["蓝瓶"] = "마나 물약",
    ["大蓝"] = "일급 마나 물약",
    ["大红"] = "일급 치유 물약",
    ["十字军"] = "성전사 마부",
    ["30法伤"] = "주문력 +30 마부",
    ["55治疗"] = "치유량 +55 마부",
    ["22智力"] = "지능 +22 마부",
    ["20精神"] = "정신력 +20 마부",
    ["15敏"] = "민첩 +15 마부",
    ["25敏"] = "민첩 +25 마부",
    ["4属性"] = "올스탯 +4 마부",
    ["灼热武器"] = "불타는 무기 마부",
    ["冰寒"] = "빙결 마부",
    ["生命偷取"] = "생명력 흡수 마부",
    ["祖格附魔"] = "줄구룹 마부",
    ["银色黎明附魔"] = "은빛 여명회 어깨 마부",
    ["头腿附魔"] = "머리/다리 마부",
    ["肩部附魔"] = "어깨 마부",
    ["奥金锭"] = "아케이나이트 주괴",
    ["强效不灭精华"] = "상급 영원의 정수",
    ["大块魔光碎片"] = "큰 눈부신 결정",
    ["铜矿"] = "구리 광석",
    ["银矿"] = "은 광석",
    ["秘银"] = "미스릴",
    ["银色黎明"] = "은빛 여명회",
    -- Combat, CC, World Buffs, Attunements & GDKP/Loot
    ["停手"] = "딜 중지",
    ["慢打"] = "딜 컷",
    ["嘲讽"] = "도발",
    ["群嘲"] = "광역 도발",
    ["破胆"] = "위협의 외침",
    ["变羊"] = "양변",
    ["闷棍"] = "혼절시키기",
    ["致盲"] = "실명",
    ["凿击"] = "후려치기",
    ["肾击"] = "급소 가격",
    ["偷袭"] = "비열한 습격",
    ["冰环"] = "얼음 회오리",
    ["冰霜新星"] = "얼음 회오리",
    ["反制"] = "마법 차단",
    ["沉默"] = "침묵",
    ["地震术"] = "대지 충격",
    ["解诅咒"] = "저주 해제",
    ["解毒"] = "독 해제",
    ["解病"] = "질병 해제",
    ["驱散"] = "해제",
    ["风筝"] = "드리블",
    ["贴墙"] = "벽 붙기",
    ["卡墙角"] = "모서리 시야 차단",
    ["软狂暴"] = "소프트 광폭화",
    ["要糖"] = "생석 요청",
    ["给糖"] = "생석 주세요",
    ["空蓝"] = "엠없음 (OOM)",
    ["满蓝"] = "만엠",
    ["回满蓝"] = "만엠 채우기",
    ["马戏团Buff"] = "다크문 버프",
    ["存Buff"] = "버프 저장",
    ["炸Buff"] = "월드 버프 테러",
    ["黑龙门"] = "오닉시아 입장 퀘",
    ["MC门"] = "화심 입장 퀘",
    ["BWL门"] = "검둥 입장 퀘",
    ["NAXX门"] = "낙스 입장 퀘",
    ["包风脸"] = "우레폭풍 족쇄 예약",
    ["包橙锤"] = "설퍼라스의 눈 예약",
    ["TN补"] = "탱/힐 보조금",
    ["T补"] = "탱커 보조금",
    ["N补"] = "힐러 보조금",
    ["DPS第一"] = "딜 1등",
    ["烂尸体"] = "뽀각/유찰",
    ["梭哈"] = "올인 입찰",
    ["罚款"] = "벌금",
    ["毛会"] = "닌자 길드",
    ["修理费"] = "수리비",
    ["重组"] = "재구성",
    ["进本"] = "인던 입장",
    ["离队"] = "파티 탈퇴",
    ["祈福"] = "축복 (사제 지팡이)",
    ["咒逐"] = "저주 (사제 지팡이)",
    ["龟速"] = "느린 성장 모드",
    ["慢速"] = "느린 성장 모드",
    ["龟币"] = "터틀 토큰",
    ["亡灵贼"] = "언데드 도적",
    ["出血贼"] = "출혈 도적",
    ["输出贼"] = "딜 도적",
    -- PvP / BG / Engineering
    ["拔旗"] = "깃발 뽑기",
    ["屋顶"] = "지붕",
    ["二楼"] = "2층 발코니",
    ["堵门"] = "입구 봉쇄",
    ["压家"] = "본진 압박",
    ["丢点"] = "거점 뺏김",
    ["压点"] = "거점 압박",
    ["5点"] = "5거점 올점령",
    ["大桥"] = "알방 다리",
    ["石炉墓地"] = "돌난로 무덤",
    ["石炉"] = "돌난로",
    ["冰翼"] = "얼음날개",
    ["丹巴达尔"] = "던 발다르",
    ["雷矛墓地"] = "스톰파이크 무덤",
    ["雷矛"] = "스톰파이크",
    ["霜狼墓地"] = "서리늑대 무덤",
    ["霜狼"] = "서리늑대",
    ["冰血墓地"] = "얼음피 무덤",
    ["冰雪墓地"] = "눈사태 무덤",
    ["哨塔"] = "경비탑/참호",
    ["急救站"] = "구호소",
    ["中场对推"] = "중앙 힘싸움",
    ["坑洞战"] = "장기전 (거북이)",
    ["交护甲"] = "방어구 조각 반납",
    ["大德"] = "숲군주 이부스",
    ["冰雪之王"] = "얼음군주 로크홀라",
    ["范达尔"] = "반다르 스톰파이크",
    ["德雷克塔尔"] = "드렉타르",
    ["切奶"] = "힐러 타겟 전환",
    ["没章"] = "급장 없음",
    ["徽章"] = "계급장 (급장)",
    ["屠城"] = "수장 레이드",
    ["反杀"] = "역관광",
    ["大招"] = "주요 쿨기",
    ["交技能"] = "쿨기 사용",
    ["骗反"] = "훼이크 시전",
    ["地精火箭靴"] = "고블린 로켓 장화",
    ["火箭头盔"] = "고블린 로켓 투구",
    ["暗影反射器"] = "암흑 반사기",
    ["冰霜反射器"] = "냉기 반사기",
    ["火焰反射器"] = "화염 반사기",
    ["死亡射线"] = "노움 죽음의 광선",
    ["缩小射线"] = "노움 축소 광선",
    ["地精网"] = "자동 그물 발사기",
    ["奥山节"] = "알방 주간",
    ["战歌节"] = "노래방 주간",
    ["阿拉希节"] = "아라시 주간",
    ["铁门口插旗"] = "아이언포지 앞 결투",
    ["奥格门口插旗"] = "오그리마 앞 결투",
    ["荣誉击杀"] = "명예 승수",
    ["非荣誉击杀"] = "불명예 승수",
    ["大元帅"] = "최고 사령관 (R14)",
    ["高督"] = "대장군 (R14)",
    ["元帅"] = "사령관 (R12)",
    ["督军"] = "장군 (R13)",
    ["熊t"] = "야탱",
    ["来熊"] = "야탱 구함",
    ["缺熊"] = "야탱 구함",
    ["招熊"] = "야탱 모집",
    ["求熊"] = "야탱 구함",
    ["带熊"] = "야탱 포함",
    ["熊奶"] = "야탱/힐러",
    ["报装等"] = "템렙 링크",
    ["发装等"] = "템렙 링크",
    ["贴装等"] = "템렙 링크",
    ["看装等"] = "템렙 확인",
    ["装等"] = "템렙",
    ["报等"] = "템렙 보고",
    ["报装"] = "장비 링크",
    ["报职业天赋"] = "직업/특성 귓",
    ["报职业"] = "직업 귓",
    ["报天赋"] = "특성 귓",
    ["报名"] = "지원",
    ["T2头"] = "T2 머리",
    ["单许"] = "1인 단독 SR",
    ["双许"] = "2개 SR",
    ["没人许"] = "SR한 사람 없음",
    ["无人许"] = "SR한 사람 없음",
    ["不过2"] = "최대 2명",
    ["不过3"] = "최대 3명",
    ["包除外"] = "가방 제외",
    -- Real-world Turtle WoW CN World/Raid slang (mined from live logs)
    ["来TND"] = "탱/힐/딜 구함",
    ["来TDN"] = "탱/힐/딜 구함",
    ["来TN"] = "탱/힐 구함",
    ["来TD"] = "탱/딜 구함",
    ["来DN"] = "힐/딜 구함",
    ["来1T"] = "탱 1명 구함",
    ["来2T"] = "탱 2명 구함",
    ["来T"] = "탱 구함",
    ["来t"] = "탱 구함",
    ["来N"] = "힐 구함",
    ["来D"] = "딜 구함",
    ["来各职业"] = "전 클래스 구함",
    ["报位置"] = "역할 귓",
    ["开打"] = "곧 출발",
    ["来的M"] = "참가 귓",
    ["来的m"] = "참가 귓",
    ["要的M"] = "구매/관심 귓",
    ["要的m"] = "구매/관심 귓",
    ["需要的M"] = "필요하면 귓",
    ["需要的m"] = "필요하면 귓",
    ["卖的M"] = "판매 귓",
    ["卖的m"] = "판매 귓",
    ["支持邮寄"] = "우편 거래 가능",
    ["时光5+2"] = "검은늪 5+2",
    ["时光声望"] = "검은늪 평판",
    ["时光队"] = "검은늪 파티",
    ["时光本"] = "검은늪",
    ["龙虎金"] = "줄구룹 랩터+호랑이+진도",
    ["斜眼"] = "진도의 악마의 눈",
    ["邪眼"] = "진도의 악마의 눈",
    ["双小药"] = "도핑 2종",
    ["材料全R"] = "재료 올주사위",
    ["土脸"] = "가르 족쇄",
    ["脸满"] = "족쇄 마감",
    ["镰刀满"] = "낫 마감",
    ["弩满"] = "석궁 마감",
    ["包满"] = "가방 마감",
    ["跳火大帝"] = "용암점프 제왕런",
    ["跳火"] = "용암점프",
    ["牵马"] = "남작 마런",
    ["尾团"] = "막차 공대",
    ["尾CD"] = "막차 귀속",
    ["空CD"] = "미귀속",
    ["有CD"] = "귀속 있음",
    ["声望队"] = "평판 파티",
    ["声望团"] = "평판 공대",
    ["国际惯例"] = "표준 룰",
    ["反对者已需"] = "무쇠적수 예약됨",
    ["有杰德"] = "제드 젠",
    ["后二"] = "막넴 2보스",
    ["头腿FM"] = "머리/다리 마부",
    -- Guild/Raid addon announcements & high-frequency slang (mined from 89MB guild log)
    ["正在召唤"] = "소환 중",
    ["请协助点击一下门"] = "소환문 클릭 부탁드립니다",
    ["请协助点击"] = "클릭 부탁드립니다",
    ["拾取报告"] = "루팅 보고",
    ["队长拾取大师"] = "담당자 획득",
    ["当前剩余分数"] = "현재 잔여 DKP",
    ["来的带装等"] = "템렙/장비 귓",
    ["来的报装等"] = "템렙/장비 귓",
    ["带装等XY"] = "템렙+선입 귓",
    ["带装等M"] = "템렙 귓",
    ["带装等"] = "템렙 첨부",
    ["带名片M"] = "직업/장비 귓",
    ["带名片"] = "직업/장비 첨부",
    ["极品不过2"] = "졸업템 최대 2선입",
    ["极品不过3"] = "졸업템 최대 3선입",
    ["龙吼居所"] = "용아귀 은신처",
    ["门童"] = "열쇠/문따개",
    ["独苗"] = "단독 클래스 (경쟁없음)",
    ["满不回"] = "마감시 무답",
    ["带XY"] = "선입 귓",
    ["m我"] = "귓주세요",
    ["清CD"] = "귀속 정리",
    ["求FM"] = "마부 구함",
    ["牵马队"] = "남작 마런 파티",
    ["杀狗+王子"] = "혈장 서쪽 개+왕자",
    ["只杀狗"] = "혈장 서쪽 개만",
    ["来熊T"] = "야탱 구함",
    ["来TNDPS"] = "탱/힐/딜 구함",
    ["来d"] = "딜 구함",
    ["来n"] = "힐 구함",
    ["摸马"] = "남작 마런",
    ["摸宝珠"] = "정의의 보주 파밍",
    ["奥金CD"] = "아케이나이트 변환 쿨",
    ["奥金cd"] = "아케이나이트 변환 쿨",
    ["来老板"] = "손님 구함",
    ["头腿1急速"] = "머리/다리 가속 1%",
    ["1急速"] = "가속 1%",
    ["空cd"] = "미귀속",
    ["有cd"] = "귀속 있음",
    ["尾cd"] = "막차 귀속",
    ["清cd"] = "귀속 정리",
    -- Greater Protection Potion full forms & cross-audit Turtle WoW slang
    ["强效火焰防护药水"] = "상급 화염 보호 물약",
    ["强效自然防护药水"] = "상급 자연 보호 물약",
    ["强效暗影防护药水"] = "상급 암흑 보호 물약",
    ["强效冰霜防护药水"] = "상급 냉기 보호 물약",
    ["强效奥术防护药水"] = "상급 비전 보호 물약",
    ["龙虎金豹"] = "줄구룹 랩터+호랑이+진도+표범",
    ["SST"] = "흑마 탱",
    ["要求赞扎"] = "잔자 필수",
    ["双药"] = "풀도핑",
    ["禁止双开"] = "멀티클라 금지",
    ["眼神团"] = "마이크 없는 공대",
    ["三龙"] = "검둥 3용",
    ["高速车"] = "고속 파티",
    ["效率团"] = "효율 공대",
    ["效率"] = "효율/빠른",
    ["不限"] = "제한 없음",
    ["一需多贪"] = "1입찰 다그리드 (MS>OS)",
    ["摸珠子"] = "정의의 보주 파밍",
    ["时光3+2"] = "검은늪 3+2",
    ["时光4+3"] = "검은늪 4+3",
    ["时光沙子"] = "검은늪 모래",
    ["+1吸血"] = "흡혈 +1%",
    ["1吸血"] = "흡혈 +1%",
    ["来1N"] = "힐 1명 구함",
    ["来1D"] = "딜 1명 구함",
    ["来FT"] = "부탱 구함",
    ["来DPS"] = "딜러 구함",
    -- AtlasLoot v4.2.3 curated Boss/Set/Event proper nouns
    ["塞尔德林"] = "텔드렌",
    ["黑色宝库"] = "검은 금고",
    ["暗炉持火者"] = "어둠괴철로단 불꽃지기",
    ["魔藤碎片"] = "악령덩쿨 조각",
    ["天灾入侵"] = "스컬지 침공",
    ["杜安的保险箱"] = "도안의 금고",
    ["玛洛尔的保险箱"] = "말로의 금고",
    ["艾瑞克"] = "날쌘돌이 에릭",
    ["奥拉夫"] = "올라프",
    ["巴尔洛戈的箱子"] = "밸로그의 괴짝",
    ["艾斯卡达尔之魂"] = "에스칸다르의 영혼",
    ["哈卡莱双刃"] = "학카리 쌍검",
    ["原始祝福"] = "원시 축복",
    ["传奇物品"] = "전설급 아이템",
    ["君王板甲"] = "황제의 갑옷",
    ["黑暗之魂"] = "검은 영혼의 손아귀",
    ["血魂的拥抱"] = "붉은영혼의 손아귀",
    ["原始蝙蝠皮套装"] = "원시 박쥐가죽",
    ["绿龙锁甲"] = "녹색용 쇠사슬 갑옷",
    ["蓝龙锁甲"] = "푸른용 쇠사슬 갑옷",
    ["黑龙锁甲"] = "검은용 쇠사슬 갑옷",
    ["需要兑换的奖励"] = "휘장",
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
    ["血色墓地"] = "Monasterio Escarlata Cementerio",
    ["血色图书馆"] = "Monasterio Escarlata Biblioteca",
    ["血色军械库"] = "Monasterio Escarlata Armería",
    ["血色教堂"] = "Monasterio Escarlata Catedral",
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
    -- Vanilla / Classic / Turtle WoW expansion
    ["XT"] = "Druida Oso Tanque",
    ["能拉"] = "puedo invocar",
    ["本地"] = "cerca",
    ["XY团"] = "Raid SR (Deseos)",
    ["许愿团"] = "Raid SR (Deseos)",
    ["H翡翠"] = "Sagrario Esmeralda",
    ["母猴"] = "Bastión Fauces de Madera",
    ["木喉"] = "Bastión Fauces de Madera",
    ["小树林"] = "Arboleda Creciente",
    ["菜市场"] = "Cantera Forjaodio",
    ["菜刀队"] = "Grupo Melee Cleave",
    ["法刀队"] = "Grupo Spell Cleave",
    ["爆本了"] = "bloqueo de instancia (5/h)",
    ["爆本"] = "bloqueo de instancia",
    ["卡视角"] = "línea de visión (LoS)",
    ["跳怪"] = "saltar mobs",
    ["卡脱战"] = "salir de combate",
    ["黑CD"] = "ID de raid arruinado",
    ["染CD"] = "guardado en ID",
    ["重置副本"] = "reiniciar instancia",
    ["清小怪"] = "limpiar trash",
    ["三大本"] = "Mazmorras Pre-raid",
    ["三大毕业"] = "Pre-raid BiS",
    ["完美贡品"] = "Tributo de La Masacre",
    ["破甲"] = "Hender armadura",
    ["冰箱"] = "Bloque de hielo",
    ["战复"] = "Resurrección en combate",
    ["激活"] = "Estimular",
    ["干涉"] = "Intervención divina",
    ["假死"] = "Fingir muerte",
    ["风怒图腾"] = "Tótem Viento Furioso",
    ["风怒"] = "Viento Furioso",
    ["圣疗"] = "Imposición de manos",
    ["化石合剂"] = "Frasco de petrificación",
    ["自由行动"] = "Poción de acción libre",
    ["世界祝福"] = "World Buffs",
    ["赞达拉之魂"] = "Espíritu de Zandalar",
    ["轻歌花"] = "Flor de Cantaviento",
    ["国家队"] = "Grupo premade",
    ["野队"] = "PUG",
    ["守尸"] = "campeando cadáver",
    ["蹲尸"] = "campeando cadáver",
    -- Vanilla / Classic PvP & Battleground callouts
    ["扛旗"] = "llevar bandera (FC)",
    ["护旗"] = "escoltar FC",
    ["打旗"] = "matar EFC",
    ["交旗"] = "entregar bandera",
    ["中场"] = "medio",
    ["旗室"] = "sala de bandera",
    ["压墓地"] = "campear cementerio",
    ["伐木场"] = "Aserradero",
    ["矿洞"] = "Mina de Oro",
    ["兽栏"] = "Establos",
    ["铁匠铺"] = "Herrería",
    ["农场"] = "Granja",
    ["开旗"] = "capturar base",
    ["守点"] = "defender base",
    ["偷点"] = "robar base",
    ["回防"] = "volver a defender",
    ["告急"] = "ayuda urgente",
    ["烧塔"] = "quemar torre",
    ["开塔"] = "capturar torre",
    ["对冲"] = "carrera de bases",
    ["集火"] = "focus",
    ["转火"] = "cambiar de objetivo",
    ["控奶"] = "CC al healer",
    ["卡柱子"] = "cortar línea de visión (LoS)",
    ["交章"] = "usó abalorio PvP",
    ["无章"] = "sin abalorio PvP",
    ["递减"] = "rendimiento decreciente (DR)",
    ["残血"] = "poca vida",
    ["丝血"] = "a 1 de vida",
    ["骗打断"] = "amagar casteo",
    ["铁皮手雷"] = "Granada de hierro",
    ["潮汐咒符"] = "Talismán de mareas",
    ["火箭靴"] = "Botas cohete",
    -- Vanilla / Classic & Turtle WoW full audit sync
    ["点名"] = "marcado por mecánica",
    ["分摊"] = "repartir daño",
    ["放慢"] = "bajar DPS",
    ["猛抽"] = "máximo DPS",
    ["爆发"] = "burst / CDs",
    ["斩杀阶段"] = "fase de ejecutar (<20%)",
    ["断条"] = "cortar casteo",
    ["背对人群"] = "dar la espalda al grupo",
    ["躲AOE"] = "esquivar área",
    ["转阶段"] = "cambio de fase",
    ["吃喝"] = "comer y beber",
    ["拉糖"] = "dar Piedra de salud",
    ["绑灵魂石"] = "Piedra de alma",
    ["宁神"] = "Disparo tranquilizante",
    ["拉一波"] = "pull grande",
    ["A怪"] = "pull de AoE",
    ["OT了"] = "robó aggro",
    ["倒T"] = "murió el tanque",
    ["虚弱复活"] = "revivir en ángel",
    ["黑暗符文"] = "Runa oscura",
    ["猫鼬"] = "Elixir de la mangosta",
    ["大火抗"] = "Poción protección Fuego sup.",
    ["大自抗"] = "Poción protección Naturaleza sup.",
    ["大冰抗"] = "Poción protección Escarcha sup.",
    ["大暗抗"] = "Poción protección Sombras sup.",
    ["无敌药水"] = "Poción invulnerabilidad lim.",
    ["代工费"] = "propina de crafteo",
    ["自带材料"] = "tus materiales",
    ["点奥金"] = "transmutar arcanita",
    ["洗月布"] = "CD de tela lunar",
    ["卖CD"] = "vendo CD de profesión",
    ["千金马"] = "montura épica (100%)",
    ["黑手"] = "mala suerte en loot",
    ["红手"] = "buena suerte en loot",
    ["摸尸体"] = "lotear jefe",
    ["顶价"] = "subir puja",
    ["分金"] = "repartir oro",
    ["黑装备"] = "ninjear loot",
    ["速推"] = "rush rápido",
    ["坐牢"] = "atascado wipeando",
    ["跳车"] = "abandonar a medias",
    ["门任务"] = "misión de acceso",
    ["换位面"] = "cambiar de capa",
    ["炉石"] = "Piedra de hogar",
    ["帐篷"] = "tienda (XP descansada)",
    ["搭帐篷"] = "poner tienda",
    ["一命"] = "Hardcore (1 vida)",
    ["吃席"] = "murió (RIP)",
    ["双倍经验"] = "XP descansada (2x)",
    ["幻化"] = "transfiguración",
    ["双天赋"] = "doble especialización",
    ["跨阵营"] = "cross-faction",
    ["决斗"] = "duelo",
    ["刷荣誉"] = "farmear honor",
    ["战场节日"] = "fin de semana de BG",
    ["火箭头"] = "Casco cohete goblin",
    ["副本刷牙"] = "farmeo Castillo de Colmillo Oscuro (SFK)",
    ["刷牙队"] = "grupo de farmeo SFK",
    ["带刷牙"] = "boost SFK",
    ["刷影牙"] = "farmear SFK",
    ["银行"] = "banco",
    ["硬核"] = "Hardcore (HC)",
    ["血色武器库"] = "Monasterio Escarlata Armería",
    ["STSM后门"] = "Stratholme No-muertos",
    ["STSM前门"] = "Stratholme Escarlata",
    ["拍卖行"] = "Casa de Subastas",
    ["奶茶"] = "té con leche",
    ["酸奶"] = "yogur",
    ["贴奶"] = "pegarse al healer",
    ["求奶"] = "busco healer",
    ["缺奶"] = "falta healer",
    ["缺T"] = "falta tanque",
    ["缺人"] = "falta gente",
    ["牛奶"] = "leche",
    ["奶奶"] = "abuela",
    ["奶补"] = "bono healer",
    ["自由行动药水"] = "Poción de acción libre",
    ["秘银矿"] = "Mena de mitril",
    ["瑟银矿"] = "Mena de torio",
    ["毕业装备"] = "equipo BiS",
    ["黑手饰物"] = "Abalorio de Puño Negro",
    ["雷德黑手"] = "Rend Puño Negro (UBRS)",
    ["太黑手"] = "muy mala suerte en loot",
    ["真黑手"] = "muy mala suerte en loot",
    ["手黑"] = "mala suerte en loot",
    -- Deep-search CN -> ES expansion: Raid Bosses & Naxx Wings
    ["嘉顿男爵"] = "Barón Geddon (MC)",
    ["嘉顿"] = "Barón Geddon (MC)",
    ["老狗"] = "Magmadar (MC)",
    ["小红龙"] = "Vaelastrasz (BWL)",
    ["多彩狗"] = "Chromaggus (BWL)",
    ["七狗"] = "Chromaggus (BWL)",
    ["老奈"] = "Nefarian (BWL)",
    ["黑龙妹妹"] = "Onyxia",
    ["黑龙公主"] = "Onyxia",
    ["虎王"] = "Sumo Sacerdote Thekal (ZG)",
    ["血领主"] = "Señor Sangriento Mandokir (ZG)",
    ["豹女"] = "Suma Sacerdotisa Arlokk (ZG)",
    ["蛇女"] = "Sumo Sacerdote Venoxis (ZG)",
    ["鱼王"] = "Gahz'ranka (ZG)",
    ["无疤者"] = "Ossirian el Sinmarcas (AQ20)",
    ["奥斯里安"] = "Ossirian (AQ20)",
    ["三宝"] = "Trío de Bichos (AQ40)",
    ["哈霍兰"] = "Princesa Huhuran (AQ40)",
    ["软泥"] = "Viscidus (AQ40)",
    ["双子"] = "Emperadores Gemelos (AQ40)",
    ["帕维"] = "Remendejo (Naxx)",
    ["小强"] = "Anub'Rekhan (Naxx)",
    ["黑女巫"] = "Gran Viuda Faerlina (Naxx)",
    ["大蜘蛛"] = "Maexxna (Naxx)",
    ["收割者"] = "Gothik el Cosechador (Naxx)",
    ["瘟疫使者"] = "Noth el Pesteador (Naxx)",
    ["诺斯"] = "Noth (Naxx)",
    ["希尔盖"] = "Heigan el Impuro (Naxx)",
    ["跳舞男"] = "Heigan (Naxx)",
    ["孢子男"] = "Loatheb (Naxx)",
    ["电男"] = "Thaddius (Naxx)",
    ["狗王"] = "Gluth (Naxx)",
    ["4DK"] = "Cuatro Jinetes (Naxx)",
    ["冰龙"] = "Sapphiron (Naxx)",
    ["四绿龙"] = "Dragones de la Pesadilla (World Boss)",
    ["蜘蛛区"] = "Arrabal Arácnido (Naxx)",
    ["瘟疫区"] = "Arrabal de la Peste (Naxx)",
    ["军事区"] = "Arrabal Militar (Naxx)",
    ["构造区"] = "Arrabal de los Ensamblajes (Naxx)",
    ["血色狗男女"] = "Mograine y Melenablanca (SM)",
    -- Cities, Zones, Portals & Turtle WoW Instances
    ["暴风城"] = "Ventormenta",
    ["铁炉堡"] = "Forjaz",
    ["达纳苏斯"] = "Darnassus",
    ["奥格瑞玛"] = "Orgrimmar",
    ["雷霆崖"] = "Cima del Trueno",
    ["幽暗城"] = "Entrañas",
    ["藏宝海湾"] = "Bahía del Botín",
    ["棘齿城"] = "Trinquete",
    ["加基森"] = "Gadgetzan",
    ["永望镇"] = "Vista Eterna",
    ["热砂港"] = "Puerto Bonvapor",
    ["荆棘谷"] = "Vega de Tuercespina",
    ["冬泉谷"] = "Cuna del Invierno",
    ["东瘟疫"] = "Tierras de la Peste del Este",
    ["西瘟疫"] = "Tierras de la Peste del Oeste",
    ["费伍德"] = "Frondavil",
    ["环形山"] = "Cráter de Un'Goro",
    ["希利苏斯"] = "Silithus",
    ["艾萨拉"] = "Azshara",
    ["灼热峡谷"] = "La Garganta de Fuego",
    ["燃烧平原"] = "Las Estepas Ardientes",
    ["诅咒之地"] = "Las Tierras Devastadas",
    ["暮色森林"] = "Bosque del Ocaso",
    ["赤脊山"] = "Montañas Crestagrana",
    ["西部荒野"] = "Páramos de Poniente",
    ["湿地"] = "Los Humedales",
    ["阿拉希高地"] = "Tierras Altas de Arathi",
    ["希尔斯布莱德"] = "Laderas de Trabalomas",
    ["银松森林"] = "Bosque de Argénteos",
    ["贫瘠之地"] = "Los Baldíos",
    ["千针石林"] = "Las Mil Agujas",
    ["灰谷"] = "Vallefresno",
    ["黑海岸"] = "Costa Oscura",
    ["菲拉斯"] = "Feralas",
    ["辛特兰"] = "Tierras del Interior",
    ["悲伤沼泽"] = "Pantano de las Penas",
    ["尘泥沼泽"] = "Marjal Revolcafango",
    ["荒芜之地"] = "Tierras Inhóspitas",
    ["凄凉之地"] = "Desolace",
    ["逆风小径"] = "Paso de la Muerte",
    ["暴风门"] = "portal a Ventormenta",
    ["铁炉堡门"] = "portal a Forjaz",
    ["达纳苏斯门"] = "portal a Darnassus",
    ["奥格门"] = "portal a Orgrimmar",
    ["幽暗门"] = "portal a Entrañas",
    ["雷霆崖门"] = "portal a Cima del Trueno",
    ["卡40"] = "Karazhan 40",
    ["大监狱"] = "Cámara de Ventormenta",
    ["KLZ墓穴"] = "Criptas de Karazhan",
    ["风角峡谷"] = "Cañón Cuernoviento",
    ["霜鬃谷"] = "Hondonada Crinescarcha",
    ["龙爪居所"] = "Retiro Faucedraco",
    -- Consumables, Flasks, Enchants & Materials
    ["泰坦合剂"] = "Frasco de los titanes",
    ["超能合剂"] = "Frasco de poder supremo",
    ["精炼智慧"] = "Frasco de sabiduría destilada",
    ["巨人药剂"] = "Elixir de gigantes",
    ["冬泉火酒"] = "Aguardiente de Caída Invernal",
    ["火酒"] = "Aguardiente de Caída Invernal",
    ["魂能之力"] = "Poder Juju",
    ["魂能之击"] = "Fuerza Juju",
    ["大奥抗"] = "Poción protección Arcana sup.",
    ["滋补药剂"] = "Poción restauradora",
    ["强效奥法"] = "Elixir Arcano superior",
    ["暗影之力"] = "Elixir de poder de las Sombras",
    ["屠魔药剂"] = "Elixir de matanza de demonios",
    ["迅捷药水"] = "Poción de celeridad",
    ["隐形药水"] = "Poción de invisibilidad",
    ["夜龙之息"] = "Aliento de Dragón Nocturno",
    ["恶魔符文"] = "Runa demoníaca",
    ["蓝瓶"] = "Poción de maná",
    ["大蓝"] = "Poción de maná superior",
    ["大红"] = "Poción de sanación superior",
    ["十字军"] = "Cruzado (encant.)",
    ["30法伤"] = "+30 Poder de hechizos",
    ["55治疗"] = "+55 Sanación",
    ["22智力"] = "+22 Intelecto",
    ["20精神"] = "+20 Espíritu",
    ["15敏"] = "+15 Agilidad",
    ["25敏"] = "+25 Agilidad",
    ["4属性"] = "+4 Estadísticas",
    ["灼热武器"] = "Arma ígnea (encant.)",
    ["冰寒"] = "Escalofrío gélido (encant.)",
    ["生命偷取"] = "Robo de vida (encant.)",
    ["祖格附魔"] = "encantamiento de ZG",
    ["银色黎明附魔"] = "encantamiento Alba Argenta",
    ["头腿附魔"] = "encantamiento cabeza/piernas",
    ["肩部附魔"] = "encantamiento hombros",
    ["奥金锭"] = "Barra de arcanita",
    ["强效不灭精华"] = "Esencia eterna superior",
    ["大块魔光碎片"] = "Fragmento brillante grande",
    ["铜矿"] = "Mena de cobre",
    ["银矿"] = "Mena de plata",
    ["秘银"] = "Mitril",
    ["银色黎明"] = "Alba Argenta",
    -- Combat, CC, World Buffs, Attunements & GDKP/Loot
    ["停手"] = "parar DPS",
    ["慢打"] = "bajar DPS",
    ["嘲讽"] = "provocar (taunt)",
    ["群嘲"] = "taunt en área",
    ["破胆"] = "Grito intimidador",
    ["变羊"] = "polimorfia (oveja)",
    ["闷棍"] = "porrazo (sap)",
    ["致盲"] = "ceguera",
    ["凿击"] = "gubia",
    ["肾击"] = "golpe en los riñones",
    ["偷袭"] = "golpe bajo",
    ["冰环"] = "Nova de Escarcha",
    ["冰霜新星"] = "Nova de Escarcha",
    ["反制"] = "Contrahechizo",
    ["沉默"] = "silencio",
    ["地震术"] = "Choque de tierra",
    ["解诅咒"] = "quitar maldición",
    ["解毒"] = "curar veneno",
    ["解病"] = "curar enfermedad",
    ["驱散"] = "disipar",
    ["风筝"] = "kitear",
    ["贴墙"] = "pegarse a la pared",
    ["卡墙角"] = "hacer LoS en esquina",
    ["软狂暴"] = "soft enrage",
    ["要糖"] = "pido Piedra de salud",
    ["给糖"] = "da Piedra de salud",
    ["空蓝"] = "sin maná (OOM)",
    ["满蓝"] = "maná lleno",
    ["回满蓝"] = "llenar maná",
    ["马戏团Buff"] = "buff Feria de la Luna Negra",
    ["存Buff"] = "guardar World Buffs",
    ["炸Buff"] = "limpiar/grief World Buffs",
    ["黑龙门"] = "attunement de Onyxia",
    ["MC门"] = "attunement de MC",
    ["BWL门"] = "attunement de BWL",
    ["NAXX门"] = "attunement de Naxx",
    ["包风脸"] = "HR Ataduras Thunderfury",
    ["包橙锤"] = "HR Ojo de Sulfuras",
    ["TN补"] = "bono tanque/healer",
    ["T补"] = "bono tanque",
    ["N补"] = "bono healer",
    ["DPS第一"] = "top 1 DPS",
    ["烂尸体"] = "loot sin pujas",
    ["梭哈"] = "apostar todo (all-in)",
    ["罚款"] = "multa",
    ["毛会"] = "hermandad ninja",
    ["修理费"] = "reparación",
    ["重组"] = "rearmar grupo",
    ["进本"] = "entrar a instancia",
    ["离队"] = "salir del grupo",
    ["祈福"] = "Bendición (bastón)",
    ["咒逐"] = "Anatema (bastón)",
    ["龟速"] = "Lento pero Seguro (Turtle)",
    ["慢速"] = "Lento pero Seguro (Turtle)",
    ["龟币"] = "Fichas Tortuga",
    ["亡灵贼"] = "Pícaro No-muerto",
    ["出血贼"] = "Pícaro Hemorragia",
    ["输出贼"] = "Pícaro DPS",
    -- PvP / BG / Engineering
    ["拔旗"] = "coger bandera",
    ["屋顶"] = "tejado",
    ["二楼"] = "2º piso / balcón",
    ["堵门"] = "campear entrada",
    ["压家"] = "presionar base enemiga",
    ["丢点"] = "base perdida",
    ["压点"] = "presionar base",
    ["5点"] = "5 bases (5-cap)",
    ["大桥"] = "Puente (AV)",
    ["石炉墓地"] = "Cementerio Piedrahogar",
    ["石炉"] = "Piedrahogar (SH)",
    ["冰翼"] = "Ala Gélida (IW)",
    ["丹巴达尔"] = "Dun Baldar (DB)",
    ["雷矛墓地"] = "Cementerio Pico Tormenta",
    ["雷矛"] = "Pico Tormenta (SP)",
    ["霜狼墓地"] = "Cementerio Lobo Gélido",
    ["霜狼"] = "Lobo Gélido (FW)",
    ["冰血墓地"] = "Cementerio Sangre Fría",
    ["冰雪墓地"] = "Cementerio Alud",
    ["哨塔"] = "torre / búnker",
    ["急救站"] = "Puesto de Socorro",
    ["中场对推"] = "choque en medio",
    ["坑洞战"] = "partida tortuga",
    ["交护甲"] = "entregar restos de armadura",
    ["大德"] = "Ivus el Señor del Bosque",
    ["冰雪之王"] = "Lokholar el Señor del Hielo",
    ["范达尔"] = "Vanndar Pico Tormenta",
    ["德雷克塔尔"] = "Drek'Thar",
    ["切奶"] = "cambiar al healer",
    ["没章"] = "sin abalorio PvP",
    ["徽章"] = "abalorio PvP",
    ["屠城"] = "invasión de capital",
    ["反杀"] = "contraataque letal",
    ["大招"] = "CD mayor",
    ["交技能"] = "usar CDs",
    ["骗反"] = "amagar casteo",
    ["地精火箭靴"] = "Botas cohete goblin",
    ["火箭头盔"] = "Casco cohete goblin",
    ["暗影反射器"] = "Reflector de Sombras",
    ["冰霜反射器"] = "Reflector de Escarcha",
    ["火焰反射器"] = "Reflector de Fuego",
    ["死亡射线"] = "Rayo mortal gnómico",
    ["缩小射线"] = "Rayo reductor gnómico",
    ["地精网"] = "Proyector de red",
    ["奥山节"] = "fin de semana de AV",
    ["战歌节"] = "fin de semana de WSG",
    ["阿拉希节"] = "fin de semana de AB",
    ["铁门口插旗"] = "duelos fuera de Forjaz",
    ["奥格门口插旗"] = "duelos fuera de Orgrimmar",
    ["荣誉击杀"] = "Muertes con honor (HK)",
    ["非荣誉击杀"] = "Muerte sin honor (DHK)",
    ["大元帅"] = "Gran Mariscal (R14)",
    ["高督"] = "Gran Señor de la Guerra (R14)",
    ["元帅"] = "Mariscal (R12)",
    ["督军"] = "Señor de la Guerra (R13)",
    ["熊t"] = "Druida Oso Tanque",
    ["来熊"] = "necesito Druida Oso",
    ["缺熊"] = "falta Druida Oso",
    ["招熊"] = "reclutando Druida Oso",
    ["求熊"] = "busco Druida Oso",
    ["带熊"] = "con Druida Oso",
    ["熊奶"] = "Druida Oso/Healer",
    ["报装等"] = "linkear equipo/ilvl",
    ["发装等"] = "linkear equipo/ilvl",
    ["贴装等"] = "linkear equipo/ilvl",
    ["看装等"] = "revisión de equipo",
    ["装等"] = "ilvl/equipo",
    ["报等"] = "indicar ilvl",
    ["报装"] = "linkear equipo",
    ["报职业天赋"] = "susurrar clase y rama",
    ["报职业"] = "susurrar clase",
    ["报天赋"] = "susurrar rama",
    ["报名"] = "apuntarse",
    ["T2头"] = "Yelmo T2",
    ["单许"] = "máx 1 SR",
    ["双许"] = "2x SR",
    ["没人许"] = "nadie hizo SR",
    ["无人许"] = "nadie hizo SR",
    ["不过2"] = "máx 2 SR",
    ["不过3"] = "máx 3 SR",
    ["包除外"] = "bolsa excluida",
    -- Real-world Turtle WoW CN World/Raid slang (mined from live logs)
    ["来TND"] = "LF Tanque/Sanador/DPS",
    ["来TDN"] = "LF Tanque/Sanador/DPS",
    ["来TN"] = "LF Tanque/Sanador",
    ["来TD"] = "LF Tanque/DPS",
    ["来DN"] = "LF Sanador/DPS",
    ["来1T"] = "LF 1 Tanque",
    ["来2T"] = "LF 2 Tanques",
    ["来T"] = "LF Tanque",
    ["来t"] = "LF Tanque",
    ["来N"] = "LF Sanador",
    ["来D"] = "LF DPS",
    ["来各职业"] = "LF todas las clases",
    ["报位置"] = "susurrar rol",
    ["开打"] = "empezando ya",
    ["来的M"] = "susurrar para unirse",
    ["来的m"] = "susurrar para unirse",
    ["要的M"] = "susurrar si interesa",
    ["要的m"] = "susurrar si interesa",
    ["需要的M"] = "susurrar si interesa",
    ["需要的m"] = "susurrar si interesa",
    ["卖的M"] = "susurrar si vendes",
    ["卖的m"] = "susurrar si vendes",
    ["支持邮寄"] = "acepta correo/CoD",
    ["时光5+2"] = "Ciénaga Negra 5+2",
    ["时光声望"] = "rep Ciénaga Negra",
    ["时光队"] = "grupo Ciénaga Negra",
    ["时光本"] = "Ciénaga Negra",
    ["龙虎金"] = "ZG Raptor+Tigre+Jin'do",
    ["斜眼"] = "Ojo maligno de Jin'do",
    ["邪眼"] = "Ojo maligno de Jin'do",
    ["双小药"] = "doble consumibles",
    ["材料全R"] = "materiales roll libre",
    ["土脸"] = "Ataduras de Garr",
    ["脸满"] = "Ataduras llenas/HR",
    ["镰刀满"] = "Guadaña llena/HR",
    ["弩满"] = "Ballesta llena/HR",
    ["包满"] = "bolsa llena/HR",
    ["跳火大帝"] = "salto de lava Emperador",
    ["跳火"] = "salto de lava",
    ["牵马"] = "run montura Barón",
    ["尾团"] = "raid de fin de semana",
    ["尾CD"] = "ID avanzada",
    ["空CD"] = "sin ID (limpia)",
    ["有CD"] = "ya tiene ID",
    ["声望队"] = "grupo de reputación",
    ["声望团"] = "raid de reputación",
    ["国际惯例"] = "reglas estándar",
    ["反对者已需"] = "Ironfoe reservado",
    ["有杰德"] = "Jed está vivo",
    ["后二"] = "últimos 2 jefes",
    ["头腿FM"] = "encantamiento cabeza/piernas",
    -- Guild/Raid addon announcements & high-frequency slang (mined from 89MB guild log)
    ["正在召唤"] = "Invocando",
    ["请协助点击一下门"] = "por favor haz clic en el portal",
    ["请协助点击"] = "por favor ayuda a hacer clic",
    ["拾取报告"] = "Informe de botín",
    ["队长拾取大师"] = "Maestro despojador",
    ["当前剩余分数"] = "DKP restante actual",
    ["来的带装等"] = "susurrar con ilvl/equipo",
    ["来的报装等"] = "susurrar con ilvl/equipo",
    ["带装等XY"] = "susurrar ilvl y SR",
    ["带装等M"] = "susurrar con ilvl",
    ["带装等"] = "con ilvl/equipo",
    ["带名片M"] = "susurrar clase/equipo",
    ["带名片"] = "mostrar clase/equipo",
    ["极品不过2"] = "objetos BiS máx 2 SRs",
    ["极品不过3"] = "objetos BiS máx 3 SRs",
    ["龙吼居所"] = "Retiro Faucedraco",
    ["门童"] = "abridor de puerta/llave",
    ["独苗"] = "único de clase (sin competencia)",
    ["满不回"] = "sin respuesta si está lleno",
    ["带XY"] = "susurrar SR",
    ["m我"] = "susúrrame",
    ["清CD"] = "limpiar ID",
    ["求FM"] = "busco encantamiento",
    ["牵马队"] = "grupo montura Barón",
    ["杀狗+王子"] = "La Masacre Oeste Perro+Príncipe",
    ["只杀狗"] = "solo Perro (La Masacre Oeste)",
    ["来熊T"] = "LF Tanque Oso",
    ["来TNDPS"] = "LF Tanque/Sanador/DPS",
    ["来d"] = "LF DPS",
    ["来n"] = "LF Sanador",
    ["摸马"] = "run montura Barón",
    ["摸宝珠"] = "farmeo Orbes de Virtud",
    ["奥金CD"] = "CD transmutar Arcanita",
    ["奥金cd"] = "CD transmutar Arcanita",
    ["来老板"] = "LF comprador",
    ["头腿1急速"] = "cabeza/piernas +1% celeridad",
    ["1急速"] = "+1% celeridad",
    ["空cd"] = "sin ID (limpia)",
    ["有cd"] = "ya tiene ID",
    ["尾cd"] = "ID avanzada",
    ["清cd"] = "limpiar ID",
    -- Greater Protection Potion full forms & cross-audit Turtle WoW slang
    ["强效火焰防护药水"] = "Poción de Protección contra el Fuego Superior",
    ["强效自然防护药水"] = "Poción de Protección contra la Naturaleza Superior",
    ["强效暗影防护药水"] = "Poción de Protección contra las Sombras Superior",
    ["强效冰霜防护药水"] = "Poción de Protección contra la Escarcha Superior",
    ["强效奥术防护药水"] = "Poción de Protección contra lo Arcano Superior",
    ["龙虎金豹"] = "ZG Raptor+Tigre+Jin'do+Pantera",
    ["SST"] = "Brujo Tanque",
    ["要求赞扎"] = "Zanza requerido",
    ["双药"] = "consumibles completos",
    ["禁止双开"] = "sin multibox",
    ["眼神团"] = "PUG sin voz",
    ["三龙"] = "BWL 3 dracos",
    ["高速车"] = "run rápido",
    ["效率团"] = "raid eficiente",
    ["效率"] = "eficiente/rápido",
    ["不限"] = "sin requisitos",
    ["一需多贪"] = "MS>OS (1 Necesidad, resto Codicia)",
    ["摸珠子"] = "farmeo Orbes de Virtud",
    ["时光3+2"] = "Ciénaga Negra 3+2",
    ["时光4+3"] = "Ciénaga Negra 4+3",
    ["时光沙子"] = "Arena Ciénaga Negra",
    ["+1吸血"] = "+1% Vampirismo",
    ["1吸血"] = "+1% Vampirismo",
    ["来1N"] = "LF 1 Sanador",
    ["来1D"] = "LF 1 DPS",
    ["来FT"] = "LF Off-Tank",
    ["来DPS"] = "LF DPS",
    -- AtlasLoot v4.2.3 curated Boss/Set/Event proper nouns
    ["裂盾军需官"] = "Intendente del Escudo del Estigma",
    ["征服者派隆"] = "Maestro Supremo Pyron",
    ["黑色宝库"] = "La caja fuerte",
    ["暗炉持火者"] = "Vigilante de la Llama Forjatiniebla",
    ["烈焰之父"] = "Padre llama",
    ["魔藤碎片"] = "Fragmento de gangrevid",
    ["诺特·希姆加克"] = "Knot Thimblejack",
    ["天灾入侵"] = "Invasión de la Plaga",
    ["辛德拉圣职者"] = "Proveedor Shen'dralar",
    ["纳姆杜"] = "Namdo Silvabín",
    ["无名预言者"] = "El profeta sin nombre",
    ["法瑟蕾丝夫人"] = "Lady Falther'ess",
    ["阿格姆"] = "Aggem Malaespina",
    ["拉贾克斯的副官"] = "Capitanes de Rajaxx",
    ["杜安的保险箱"] = "Caja fuerte de Doan",
    ["布莱克伍德公爵"] = "Lord Bosque Negro",
    ["雷希戈尔"] = "Rethilgore",
    ["玛洛尔的保险箱"] = "Caja fuerte de Malor",
    ["马格雷甘·深影"] = "Magregan Sombraprofunda",
    ["克罗姆·粗臂的箱子"] = "Tesoro de Krom Rudebras",
    ["加勒特的宝箱"] = "Tesoro de la familia Garrett",
    ["艾瑞克"] = "Eric 'El Veloz'",
    ["巴尔洛戈的箱子"] = "Cofre de Baelog",
    ["卡尔丹·暗月"] = "Kalldan Lunavil",
    ["艾斯卡达尔之魂"] = "Espiritú de Eskhandar",
    ["哈卡莱双刃"] = "Las hojas gemelas de Hakkari",
    ["原始祝福"] = "Bendición primigenia",
    ["传奇物品"] = "Objetos legendários",
    ["君王板甲"] = "Placas imperiales",
    ["黑暗之魂"] = "El Almanegra",
    ["血魂的拥抱"] = "Abrazo de alma de sangre",
    ["原始蝙蝠皮套装"] = "Piel de murciélago primigenia",
    ["绿龙锁甲"] = "Malla de dragón verde",
    ["蓝龙锁甲"] = "Malla de dragón azul",
    ["黑龙锁甲"] = "Malla de dragón negro",
    ["深渊议会"] = "Consejo abisal",
    ["圣殿骑士"] = "Templarios",
    ["元素入侵"] = "Invasión de elementales",
    ["荆棘谷钓鱼大赛"] = "Concurso de Pesca",
    ["古拉巴什竞技场"] = "El cofre pirata de Gurubashi",
    ["需要兑换的奖励"] = "Insignes de l'Aube / Croisade",
    ["装备需求表"] = "Lista deseada",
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
    -- Deep-search KO -> EN expansion: Classes, Specs & Races
    ["보호전사"] = "Prot Warrior",
    ["분노전사"] = "Fury Warrior",
    ["무기전사"] = "Arms Warrior",
    ["전탱"] = "Warrior Tank",
    ["암흑사제"] = "Shadow Priest",
    ["신성사제"] = "Holy Priest",
    ["수양사제"] = "Disc Priest",
    ["냉기법사"] = "Frost Mage",
    ["화염법사"] = "Fire Mage",
    ["비전법사"] = "Arcane Mage",
    ["보호기사"] = "Prot Paladin",
    ["신성기사"] = "Holy Paladin",
    ["징벌기사"] = "Ret Paladin",
    ["복원주술사"] = "Resto Shaman",
    ["정기주술사"] = "Ele Shaman",
    ["고양주술사"] = "Enh Shaman",
    ["회복드루"] = "Resto Druid",
    ["야성드루"] = "Feral Druid",
    ["조화드루"] = "Balance Druid",
    ["야드"] = "Feral Druid",
    ["얼라"] = "Alliance",
    ["호드"] = "Horde",
    ["인간"] = "Human",
    ["드워프"] = "Dwarf",
    ["노움"] = "Gnome",
    ["나엘"] = "Night Elf",
    ["하이엘프"] = "High Elf",
    ["오크"] = "Orc",
    ["언데드"] = "Undead",
    ["타우렌"] = "Tauren",
    ["트롤"] = "Troll",
    ["고블린"] = "Goblin",
    -- Dungeons, Raids & Turtle WoW
    ["성난불길"] = "RFC",
    ["통곡의 동굴"] = "Wailing Caverns",
    ["죽음의 폐광"] = "Deadmines",
    ["죽폐"] = "Deadmines",
    ["그림자송곳니 성채"] = "SFK",
    ["그송"] = "SFK",
    ["검은심연 나락"] = "BFD",
    ["지하감옥"] = "Stockades",
    ["가시덩굴 우리"] = "RFK",
    ["가시덩굴 구릉"] = "RFD",
    ["놈리건"] = "Gnomeregan",
    ["붉은십자군 수도원"] = "Scarlet Monastery",
    ["수도원 묘지"] = "SM Graveyard",
    ["수도원 도서관"] = "SM Library",
    ["수도원 무기고"] = "SM Armory",
    ["수도원 예배당"] = "SM Cathedral",
    ["울다만"] = "Uldaman",
    ["줄파락"] = "Zul'Farrak",
    ["마라우돈"] = "Maraudon",
    ["아탈학카르"] = "Sunken Temple",
    ["검은바위 나락"] = "BRD",
    ["나락"] = "BRD",
    ["혈투의 전장"] = "Dire Maul",
    ["혈장 북쪽"] = "DM North",
    ["혈장 공물"] = "DM Tribute",
    ["혈장"] = "Dire Maul",
    ["스트라솔름 후문"] = "Strat UD",
    ["스트라솔름 정문"] = "Strat Live",
    ["스칼로맨스"] = "Scholomance",
    ["화산 심장부"] = "Molten Core",
    ["검은날개 둥지"] = "BWL",
    ["오닉"] = "Onyxia",
    ["안퀴라즈 폐허"] = "AQ20",
    ["안퀴라즈 사원"] = "AQ40",
    ["안퀴"] = "Ahn'Qiraj",
    ["낙스라마스"] = "Naxxramas",
    ["에메랄드"] = "Emerald Sanctum",
    ["카라잔 지하"] = "Karazhan Crypts",
    ["카라잔 40"] = "Karazhan 40",
    ["나무구렁"] = "Timbermaw Hold",
    -- Raid Bosses & Naxx Wings
    ["라그나로스"] = "Ragnaros",
    ["라그"] = "Ragnaros",
    ["게돈"] = "Baron Geddon",
    ["마그마다르"] = "Magmadar",
    ["벨라스트라즈"] = "Vaelastrasz",
    ["벨라"] = "Vaelastrasz",
    ["크로마구스"] = "Chromaggus",
    ["크로마"] = "Chromaggus",
    ["네파리안"] = "Nefarian",
    ["네파"] = "Nefarian",
    ["학카르"] = "Hakkar",
    ["만도키르"] = "Bloodlord Mandokir",
    ["데칼"] = "High Priest Thekal",
    ["오시리안"] = "Ossirian",
    ["벌레 3형제"] = "Bug Trio",
    ["쓰리버그"] = "Bug Trio",
    ["후후란"] = "Princess Huhuran",
    ["비시디우스"] = "Viscidus",
    ["쌍둥이"] = "Twin Emperors",
    ["쌍둥이 제왕"] = "Twin Emperors",
    ["패치워크"] = "Patchwerk",
    ["패치"] = "Patchwerk",
    ["아눕레칸"] = "Anub'Rekhan",
    ["아눕"] = "Anub'Rekhan",
    ["맥스나"] = "Maexxna",
    ["헤이건"] = "Heigan",
    ["로데브"] = "Loatheb",
    ["타디우스"] = "Thaddius",
    ["글루스"] = "Gluth",
    ["사피론"] = "Sapphiron",
    ["켈투자드"] = "Kel'Thuzad",
    ["켈투"] = "Kel'Thuzad",
    ["거미 지구"] = "Spider Wing",
    ["역병 지구"] = "Plague Wing",
    ["군사 지구"] = "Military Wing",
    ["누더기 지구"] = "Construct Wing",
    ["4기사단"] = "Four Horsemen",
    -- GDKP, Raid Rules, Grouping & Economy
    ["공대"] = "raid",
    ["정공"] = "guild raid",
    ["선수"] = "carry / pumper",
    ["손님"] = "buyer",
    ["골팟 선수"] = "GDKP carry",
    ["골팟 손님"] = "GDKP buyer",
    ["업손"] = "afk buyer",
    ["귀속"] = "raid lockout (ID)",
    ["인던 귀속"] = "raid lockout (ID)",
    ["공대 귀속"] = "raid lockout (ID)",
    ["착용 시 귀속"] = "BoE",
    ["착용시 귀속"] = "BoE",
    ["착귀"] = "BoE",
    ["획득 시 귀속"] = "BoP",
    ["획득시 귀속"] = "BoP",
    ["획귀"] = "BoP",
    ["보기탱"] = "Prot Paladin",
    ["신기힐"] = "Holy Paladin",
    ["탱힐"] = "Tank & Healer",
    ["부탱"] = "OT",
    ["야드탱"] = "Bear Tank",
    ["야드딜"] = "Cat DPS",
    ["입찰"] = "bid",
    ["낙찰"] = "won bid",
    ["시작가"] = "starting bid",
    ["분배"] = "gold split",
    ["올분"] = "even gold split",
    ["뽀각"] = "disenchant",
    ["무득"] = "no loot won",
    ["닌자"] = "ninja looter",
    ["먹튀"] = "scam / ninja",
    ["쌀먹"] = "gold farmer",
    ["작업장"] = "gold sellers / bots",
    ["자리 남음"] = "spots left",
    ["구인"] = "LFM",
    ["모집"] = "recruiting",
    ["인던"] = "instance",
    ["초기화"] = "reset instance",
    ["패스"] = "skip / pass",
    ["쫄 정리"] = "clear trash",
    ["스피드런"] = "speed run",
    ["트라이"] = "progression / try",
    ["헤딩"] = "progression wipe",
    ["탈주"] = "ditch / bail",
    ["보조금"] = "bonus cut",
    ["탱보조"] = "tank cut",
    ["힐보조"] = "healer cut",
    ["제작비"] = "crafting fee",
    ["재료 지참"] = "your mats",
    ["경매장"] = "Auction House",
    ["우편"] = "mail",
    ["대금 청구"] = "COD",
    ["빠른 탈것"] = "epic mount (100%)",
    ["일반 탈것"] = "60% mount",
    ["귀환석"] = "Hearthstone",
    ["위상 이동"] = "switch layer",
    ["위상"] = "layer",
    ["입장 퀘스트"] = "attunement quest",
    -- Combat, Mechanics, CC, Buffs, Consumables & Enchants
    ["어글 튐"] = "pulled aggro (OT)",
    ["어글"] = "aggro / threat",
    ["도발"] = "taunt",
    ["광역"] = "AoE",
    ["점사"] = "focus target",
    ["타겟 전환"] = "switch target",
    ["딜 컷"] = "stop/slow DPS",
    ["극딜"] = "max DPS / burn",
    ["쿨기"] = "cooldowns",
    ["칼차단"] = "instant interrupt",
    ["차단"] = "interrupt",
    ["저주 해제"] = "decurse",
    ["독 해제"] = "cure poison",
    ["질병 해제"] = "cure disease",
    ["해제"] = "dispel",
    ["메즈"] = "CC",
    ["양변"] = "polymorph (sheep)",
    ["혼절"] = "sap",
    ["실명"] = "blind",
    ["후려"] = "gouge",
    ["급가"] = "kidney shot",
    ["비습"] = "cheap shot",
    ["얼방"] = "Ice Block",
    ["무적"] = "Divine Shield",
    ["질풍 토템"] = "Windfury Totem",
    ["질풍"] = "Windfury",
    ["전투 부활"] = "battle res",
    ["전부 주세요"] = "battle res please",
    ["전부좀"] = "battle res please",
    ["자극"] = "Innervate",
    ["성중"] = "Divine Intervention",
    ["죽척"] = "Feign Death",
    ["평정"] = "Tranq Shot",
    ["영석"] = "Soulstone",
    ["월드 버프"] = "World Buffs",
    ["월벞"] = "World Buffs",
    ["용버프"] = "Ony/Nef Head Buff",
    ["잔달라"] = "Zandalar Buff",
    ["노래꽃"] = "Songflower",
    ["다크문"] = "Darkmoon Faire",
    ["살쾡이"] = "Mongoose Elixir",
    ["화보물"] = "GFPP (Fire Prot)",
    ["자보물"] = "GNPP (Nature Prot)",
    ["냉보물"] = "GFrPP (Frost Prot)",
    ["암보물"] = "GSPP (Shadow Prot)",
    ["석화"] = "Flask of Petrification",
    ["자유물약"] = "Free Action Potion",
    ["무적물약"] = "LIP",
    ["어둠의 룬"] = "Dark Rune",
    ["성전사"] = "Crusader enchant",
    ["마부"] = "enchant",
    ["마증"] = "Spell Power",
    ["치증"] = "Healing Power",
    ["아케변환"] = "Arcanite transmute",
    ["달빛옷감"] = "Mooncloth",
    ["수리"] = "repair",
    ["무덤 부활"] = "spirit rez",
    -- PvP / BG / Hardcore / Turtle WoW / Social
    ["노래방"] = "WSG",
    ["아라시"] = "Arathi Basin",
    ["알방"] = "Alterac Valley",
    ["고정 전장팀"] = "premade group",
    ["깃수"] = "flag carrier (FC)",
    ["깃발"] = "flag",
    ["깃방"] = "flag room",
    ["제재소"] = "Lumber Mill (LM)",
    ["대장간"] = "Blacksmith (BS)",
    ["광산"] = "Gold Mine (GM)",
    ["마구간"] = "Stables (ST)",
    ["농장"] = "Farm (FM)",
    ["돌난로"] = "Stonehearth (SH)",
    ["스톰파이크"] = "Stormpike (SP)",
    ["서리늑대"] = "Frostwolf (FW)",
    ["얼음피"] = "Iceblood (IB)",
    ["눈사태"] = "Snowfall (SF)",
    ["급장 빠짐"] = "used PvP trinket",
    ["급장"] = "PvP trinket",
    ["점감"] = "diminishing returns (DR)",
    ["딸피"] = "low HP",
    ["개피"] = "1 HP",
    ["시체 지키기"] = "corpse camping",
    ["결투"] = "duel",
    ["명예작"] = "honor grind",
    ["명점"] = "honor points",
    ["전장 주간"] = "BG Weekend",
    ["철제 수류탄"] = "Iron Grenade",
    ["조수의 부적"] = "Tidal Charm",
    ["로켓 장화"] = "Rocket Boots",
    ["로켓 투구"] = "Goblin Rocket Helmet",
    ["하드코어"] = "Hardcore (HC)",
    ["하코"] = "Hardcore (HC)",
    ["텐트"] = "Tent (rested XP)",
    ["휴식 경험치"] = "rested XP",
    ["형상변환"] = "Transmog",
    ["이중 특성"] = "Dual Spec",
    ["진영 통합"] = "cross-faction",
    ["수고하세요"] = "thanks / bye",
    ["감사합니다"] = "thank you",
    ["로머 조심"] = "watch out patrol",
    ["죄송합니다"] = "sorry",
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
    ["falta dps"] = "need DPS",
    ["falta 1 dps"] = "LF1M DPS",
    ["falta 1 tanque"] = "LF1M Tank",
    ["falta 1 healer"] = "LF1M Healer",
    ["falta 1 sanador"] = "LF1M Healer",
    ["faltan 2 dps"] = "LF2M DPS",
    ["nos falta tanque"] = "need Tank",
    ["nos falta healer"] = "need Healer",
    ["nos falta dps"] = "need DPS",
    ["susurrame"] = "PST",
    ["susúrrame"] = "PST",
    ["invocar"] = "summon",
    ["sin mana"] = "OOM",
    ["sin maná"] = "OOM",
    ["revivir"] = "res",
    ["vendo"] = "WTS",
    ["compro"] = "WTB",
    ["cambio por"] = "WTT for",
    ["intercambio"] = "WTT",
    -- Deep-search ES -> EN expansion: Classes, Specs & Races (accented + unaccented)
    ["guerrero armas"] = "Arms Warrior",
    ["guerrero proteccion"] = "Prot Warrior",
    ["guerrero protección"] = "Prot Warrior",
    ["mago escarcha"] = "Frost Mage",
    ["mago fuego"] = "Fire Mage",
    ["mago arcano"] = "Arcane Mage",
    ["sacerdote sagrado"] = "Holy Priest",
    ["sacerdote disciplina"] = "Disc Priest",
    ["sacer sombras"] = "Shadow Priest",
    ["sacer"] = "Priest",
    ["paladin sagrado"] = "Holy Paladin",
    ["paladín sagrado"] = "Holy Paladin",
    ["paladin reprension"] = "Ret Paladin",
    ["paladín reprensión"] = "Ret Paladin",
    ["chaman restauracion"] = "Resto Shaman",
    ["chamán restauración"] = "Resto Shaman",
    ["chaman elemental"] = "Ele Shaman",
    ["chamán elemental"] = "Ele Shaman",
    ["chaman mejora"] = "Enh Shaman",
    ["chamán mejora"] = "Enh Shaman",
    ["druida restauracion"] = "Resto Druid",
    ["druida restauración"] = "Resto Druid",
    ["druida feral"] = "Feral Druid",
    ["druida equilibrio"] = "Balance Druid",
    ["druida oso"] = "Bear Tank",
    ["druida gato"] = "Cat DPS",
    ["druida pollo"] = "Boomkin",
    ["alianza"] = "Alliance",
    ["horda"] = "Horde",
    ["no-muerto"] = "Undead",
    ["no muerto"] = "Undead",
    ["elfo de la noche"] = "Night Elf",
    ["alto elfo"] = "High Elf",
    ["gnomo"] = "Gnome",
    ["orco"] = "Orc",
    -- Dungeons, Raids & Turtle WoW (official esES / esMX names)
    ["sima ignea"] = "RFC",
    ["sima ígnea"] = "RFC",
    ["cuevas de los lamentos"] = "Wailing Caverns",
    ["minas de la muerte"] = "Deadmines",
    ["castillo de colmillo oscuro"] = "SFK",
    ["cavernas de brazanegra"] = "BFD",
    ["las mazmorras"] = "Stockades",
    ["horado rajacieno"] = "RFK",
    ["zahurda rajacieno"] = "RFD",
    ["zahúrda rajacieno"] = "RFD",
    ["monasterio escarlata"] = "Scarlet Monastery",
    ["escarlata cementerio"] = "SM Graveyard",
    ["escarlata biblioteca"] = "SM Library",
    ["escarlata armeria"] = "SM Armory",
    ["escarlata armería"] = "SM Armory",
    ["escarlata catedral"] = "SM Cathedral",
    ["templo sumergido"] = "Sunken Temple",
    ["templo de atal'hakkar"] = "Sunken Temple",
    ["profundidades de roca negra"] = "BRD",
    ["cumbre de roca negra"] = "BRS",
    ["la masacre"] = "Dire Maul",
    ["masacre norte"] = "DM North",
    ["masacre este"] = "DM East",
    ["masacre oeste"] = "DM West",
    ["tributo de la masacre"] = "DM Tribute",
    ["stratholme vivo"] = "Strat Live",
    ["stratholme muerto"] = "Strat UD",
    ["stratholme no-muertos"] = "Strat UD",
    ["stratholme escarlata"] = "Strat Live",
    ["nucleo de magma"] = "Molten Core",
    ["núcleo de magma"] = "Molten Core",
    ["guarida de onyxia"] = "Onyxia's Lair",
    ["guarida alanegra"] = "BWL",
    ["guarida de alanegra"] = "BWL",
    ["ruinas de ahn'qiraj"] = "AQ20",
    ["templo de ahn'qiraj"] = "AQ40",
    ["sagrario esmeralda"] = "Emerald Sanctum",
    ["criptas de karazhan"] = "Karazhan Crypts",
    ["karazhan inferior"] = "Lower Karazhan",
    ["bastion fauces de madera"] = "Timbermaw Hold",
    ["bastión fauces de madera"] = "Timbermaw Hold",
    ["arboleda creciente"] = "Crescent Grove",
    ["cantera forjaodio"] = "Hateforge Quarry",
    ["camara de ventormenta"] = "Stormwind Vault",
    ["cámara de ventormenta"] = "Stormwind Vault",
    -- Raid Bosses & Naxx Wings
    ["baron geddon"] = "Baron Geddon",
    ["barón geddon"] = "Baron Geddon",
    ["señor sangriento mandokir"] = "Bloodlord Mandokir",
    ["ossirian el sinmarcas"] = "Ossirian",
    ["princesa huhuran"] = "Princess Huhuran",
    ["emperadores gemelos"] = "Twin Emperors",
    ["trio de bichos"] = "Bug Trio",
    ["trío de bichos"] = "Bug Trio",
    ["remendejo"] = "Patchwerk",
    ["gran viuda faerlina"] = "Grand Widow Faerlina",
    ["gothik el cosechador"] = "Gothik the Harvester",
    ["noth el pesteador"] = "Noth the Plaguebringer",
    ["heigan el impuro"] = "Heigan the Unclean",
    ["cuatro jinetes"] = "Four Horsemen",
    ["arrabal aracnido"] = "Spider Wing",
    ["arrabal arácnido"] = "Spider Wing",
    ["arrabal de la peste"] = "Plague Wing",
    ["arrabal militar"] = "Military Wing",
    ["arrabal de los ensamblajes"] = "Construct Wing",
    -- Combat, Mechanics, CC & Spells (idiomatic Spanish WoW jargon)
    ["tirar pompa"] = "pop Divine Shield",
    ["usar pompa"] = "use Divine Shield",
    ["tiene pompa"] = "has Divine Shield",
    ["sin pompa"] = "no Divine Shield",
    ["escudo divino"] = "Divine Shield",
    ["tirar cubo"] = "pop Ice Block",
    ["en cubo"] = "in Ice Block",
    ["bloque de hielo"] = "Ice Block",
    ["meter porrazo"] = "Sap",
    ["mete porrazo"] = "Sap",
    ["dar porrazo"] = "Sap",
    ["polimorfia"] = "Polymorph",
    ["hacer oveja"] = "sheep",
    ["ceguera"] = "Blind",
    ["gubia"] = "Gouge",
    ["golpe bajo"] = "Cheap Shot",
    ["golpe en los riñones"] = "Kidney Shot",
    ["golpe en los rinones"] = "Kidney Shot",
    ["nova de escarcha"] = "Frost Nova",
    ["contrahechizo"] = "Counterspell",
    ["choque de tierra"] = "Earth Shock",
    ["cortar casteo"] = "interrupt cast",
    ["quitar maldicion"] = "Remove Curse",
    ["quitar maldición"] = "Remove Curse",
    ["curar enfermedad"] = "Cure Disease",
    ["curar veneno"] = "Cure Poison",
    ["disipar"] = "dispel",
    ["tirar provocar"] = "taunt",
    ["usar provocar"] = "taunt",
    ["hender armadura"] = "Sunder Armor",
    ["grito intimidador"] = "Intimidating Shout",
    ["fingir muerte"] = "Feign Death",
    ["trampa congelante"] = "Freezing Trap",
    ["disparo tranquilizante"] = "Tranq Shot",
    ["totem viento furioso"] = "Windfury Totem",
    ["tótem viento furioso"] = "Windfury Totem",
    ["viento furioso"] = "Windfury",
    ["res en combate"] = "battle res",
    ["resurreccion en combate"] = "battle res",
    ["resurrección en combate"] = "battle res",
    ["tirar estimular"] = "Innervate",
    ["dame estimular"] = "Innervate me",
    ["usar estimular"] = "Innervate",
    ["intervencion divina"] = "Divine Intervention",
    ["intervención divina"] = "Divine Intervention",
    ["imposicion de manos"] = "Lay on Hands",
    ["imposición de manos"] = "Lay on Hands",
    ["piedra de salud"] = "Healthstone",
    ["piedra de alma"] = "Soulstone",
    ["piedra de hogar"] = "Hearthstone",
    ["linea de vision"] = "line of sight (LoS)",
    ["línea de visión"] = "line of sight (LoS)",
    ["robar aggro"] = "pulled aggro (OT)",
    ["cambio de fase"] = "phase transition",
    ["cambio de objetivo"] = "switch target",
    ["limpiar trash"] = "clear trash",
    ["saltar mobs"] = "skip mobs",
    ["pullear"] = "pull",
    ["kitear"] = "kite",
    ["tankear"] = "tank",
    ["bufear"] = "buff",
    ["castear"] = "cast",
    ["farmear"] = "farm",
    ["rushear"] = "boost / rush",
    -- Consumables, Flasks, Enchants & Economy
    ["frasco de los titanes"] = "Flask of the Titans",
    ["frasco de poder supremo"] = "Flask of Supreme Power",
    ["frasco de sabiduria destilada"] = "Flask of Distilled Wisdom",
    ["frasco de sabiduría destilada"] = "Flask of Distilled Wisdom",
    ["frasco de petrificacion"] = "Flask of Petrification",
    ["frasco de petrificación"] = "Flask of Petrification",
    ["elixir de la mangosta"] = "Mongoose Elixir",
    ["elixir de mangosta"] = "Mongoose Elixir",
    ["elixir de gigantes"] = "Elixir of Giants",
    ["elixir arcano superior"] = "Greater Arcane Elixir",
    ["aguardiente de caida invernal"] = "Winterfall Firewater",
    ["aguardiente de caída invernal"] = "Winterfall Firewater",
    ["pocion de accion libre"] = "Free Action Potion",
    ["poción de acción libre"] = "Free Action Potion",
    ["pocion de invulnerabilidad limitada"] = "LIP",
    ["poción de invulnerabilidad limitada"] = "LIP",
    ["pocion restauradora"] = "Restorative Potion",
    ["poción restauradora"] = "Restorative Potion",
    ["pocion de celeridad"] = "Swiftness Potion",
    ["poción de celeridad"] = "Swiftness Potion",
    ["pocion de invisibilidad"] = "Invisibility Potion",
    ["poción de invisibilidad"] = "Invisibility Potion",
    ["pocion de mana superior"] = "Major Mana Potion",
    ["poción de maná superior"] = "Major Mana Potion",
    ["pocion de sanacion superior"] = "Major Healing Potion",
    ["poción de sanación superior"] = "Major Healing Potion",
    ["proteccion contra el fuego"] = "Fire Protection Potion",
    ["protección contra el fuego"] = "Fire Protection Potion",
    ["proteccion contra la naturaleza"] = "Nature Protection Potion",
    ["protección contra la naturaleza"] = "Nature Protection Potion",
    ["proteccion contra la escarcha"] = "Frost Protection Potion",
    ["protección contra la escarcha"] = "Frost Protection Potion",
    ["proteccion contra las sombras"] = "Shadow Protection Potion",
    ["protección contra las sombras"] = "Shadow Protection Potion",
    ["runa oscura"] = "Dark Rune",
    ["runa demoniaca"] = "Demonic Rune",
    ["runa demoníaca"] = "Demonic Rune",
    ["arma ignea"] = "Fiery Weapon",
    ["arma ígnea"] = "Fiery Weapon",
    ["poder de hechizos"] = "Spell Power",
    ["barra de arcanita"] = "Arcanite Bar",
    ["cristal arcano"] = "Arcane Crystal",
    ["loto negro"] = "Black Lotus",
    ["orbe de rectitud"] = "Righteous Orb",
    ["tela lunar"] = "Mooncloth",
    ["transmutar arcanita"] = "Arcanite transmute",
    ["casa de subastas"] = "Auction House",
    ["contra reembolso"] = "COD",
    ["montura epica"] = "epic mount (100%)",
    ["montura épica"] = "epic mount (100%)",
    ["abrir cerraduras"] = "lockpicking",
    ["piedra de encuentro"] = "Meeting Stone",
    ["mision de acceso"] = "attunement quest",
    ["misión de acceso"] = "attunement quest",
    ["cambiar de capa"] = "switch layer",
    ["repartir oro"] = "gold split",
    ["ninjear"] = "ninja loot",
    ["ninjeo"] = "ninja loot",
    ["revivir en angel"] = "spirit rez",
    ["revivir en ángel"] = "spirit rez",
    ["bufos del mundo"] = "World Buffs",
    ["espiritu de zandalar"] = "Spirit of Zandalar",
    ["espíritu de zandalar"] = "Spirit of Zandalar",
    ["feria de la luna negra"] = "Darkmoon Faire",
    ["falta tanque"] = "need tank",
    ["falta healer"] = "need healer",
    ["falta sanador"] = "need healer",
    -- PvP / Battlegrounds / Engineering / Turtle WoW / Hardcore
    ["garganta grito de guerra"] = "WSG",
    ["cuenca de arathi"] = "Arathi Basin",
    ["valle de alterac"] = "Alterac Valley",
    ["grupo premade"] = "premade group",
    ["portador de la bandera"] = "flag carrier (FC)",
    ["llevar bandera"] = "carry flag",
    ["escoltar bandera"] = "escort FC",
    ["sala de bandera"] = "flag room",
    ["capturar base"] = "cap node",
    ["defender base"] = "defend node",
    ["robar base"] = "ninja cap",
    ["quemar torre"] = "burn tower",
    ["carrera de bases"] = "base race",
    ["abalorio pvp"] = "PvP trinket",
    ["rendimiento decreciente"] = "diminishing returns (DR)",
    ["campeando cadaver"] = "corpse camping",
    ["campeando cadáver"] = "corpse camping",
    ["campear"] = "camp",
    ["granada de hierro"] = "Iron Grenade",
    ["talisman de mareas"] = "Tidal Charm",
    ["talismán de mareas"] = "Tidal Charm",
    ["botas cohete"] = "Rocket Boots",
    ["casco cohete goblin"] = "Goblin Rocket Helmet",
    ["rayo mortal gnomico"] = "Gnomish Death Ray",
    ["rayo mortal gnómico"] = "Gnomish Death Ray",
    ["fin de semana de bg"] = "BG Weekend",
    ["gran mariscal"] = "Grand Marshal",
    ["gran señor de la guerra"] = "High Warlord",
    ["doble especializacion"] = "Dual Spec",
    ["doble especialización"] = "Dual Spec",
    ["doble talentos"] = "Dual Spec",
    ["transfiguracion"] = "Transmog",
    ["transfiguración"] = "Transmog",
    ["xp descansada"] = "rested XP",
    ["poner tienda"] = "drop a tent",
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
local LANG_UNIT_SUFFIXES = {
    ["\231\186\167"] = true, -- 级
    ["\231\130\185"] = true, -- 点
    ["\233\135\145"] = true, -- 金
    ["\233\147\182"] = true, -- 银
    ["\233\147\156"] = true, -- 铜
    ["\228\184\170"] = true, -- 个
    ["\229\136\134"] = true, -- 分
    ["\231\160\129"] = true, -- 码
    ["\229\143\183"] = true, -- 号
    ["\229\143\145"] = true, -- 发
    ["\228\187\182"] = true, -- 件
    ["\230\138\138"] = true, -- 把
    ["\230\172\161"] = true, -- 次
    ["\228\186\186"] = true, -- 人
}

local function ReplaceLangSlangNumber(s, numStr, repl, strictCounterGuard)
    local nlen = string.len(numStr)
    local slen = string.len(s)
    if slen < nlen then return s end
    local parts = nil
    local lastEnd = 0
    local pos = 1
    while pos <= slen do
        local startPos, endPos = string.find(s, numStr, pos, true)
        if not startPos then break end
        local bBefore = startPos > 1 and string.byte(s, startPos - 1) or nil
        local bAfter  = endPos < slen and string.byte(s, endPos + 1) or nil
        local ok = true
        if (bBefore and ((bBefore >= 48 and bBefore <= 57) or (bBefore >= 65 and bBefore <= 90) or (bBefore >= 97 and bBefore <= 122) or bBefore == 47 or bBefore == 46 or bBefore == 58))
           or (bAfter and ((bAfter >= 48 and bAfter <= 57) or (bAfter >= 65 and bAfter <= 90) or (bAfter >= 97 and bAfter <= 122) or bAfter == 47 or bAfter == 46 or bAfter == 58 or bAfter == 37)) then
            ok = false
        elseif strictCounterGuard then
            if bBefore == 44 or bAfter == 44 or bAfter == 41 or (bAfter and bAfter >= 228 and bAfter <= 233) then
                ok = false
            end
        elseif bAfter and bAfter >= 228 and bAfter <= 233 then
            if LANG_UNIT_SUFFIXES[string.sub(s, endPos + 1, endPos + 3)] then
                ok = false
            end
        end
        if ok then
            if not parts then parts = {} end
            if startPos > lastEnd + 1 then
                table.insert(parts, string.sub(s, lastEnd + 1, startPos - 1))
            end
            table.insert(parts, repl)
            lastEnd = endPos
        end
        pos = endPos + 1
    end
    if not parts then return s end
    if lastEnd < slen then table.insert(parts, string.sub(s, lastEnd + 1)) end
    return table.concat(parts, "")
end

local ROLE_SLOT_KO = { T = "탱커 ", t = "탱커 ", H = "힐러 ", h = "힐러 ", N = "힐러 ", n = "힐러 ", D = "딜러 ", d = "딜러 " }
local ROLE_SLOT_ES = { T = " Tanque", t = " Tanque", H = " Healer", h = " Healer", N = " Healer", n = " Healer", D = " DPS", d = " DPS" }

function WoWTranslate_PreprocessForLang(text, lang)
    if not text or text == "" or not lang then return text end
    local out = text
    -- Normalize full-width ASCII (ＤＺ/ＬＲ/ＳＳ/ＦＭ/０-９) & ideographic space U+3000
    if string.find(out, "\239\188", 1, true) or string.find(out, "\239\189", 1, true) or string.find(out, "\227\128\128", 1, true) then
        out = string.gsub(out, "\227\128\128", " ")
        out = string.gsub(out, "\239\188([\129-\191])", function(c) return string.char(string.byte(c) - 96) end)
        out = string.gsub(out, "\239\189([\128-\158])", function(c) return string.char(string.byte(c) - 32) end)
    end
    if lang == "ko" then
        out = string.gsub(out, "[Xx][Yy]%+%s*(%d+)", "선입+%1")
        out = string.gsub(out, "[Xx][Yy]\229\138\160%s*(%d+)", "선입+%1")
        out = string.gsub(out, "\232\174\184%+%s*(%d+)", "선입+%1")
        local function replaceSlotKO(a, b, tail)
            local na, nb = tonumber(a), tonumber(b)
            if na and nb and na >= 1 and nb >= 1 and (na + nb) <= 40 then
                if tail and tail ~= "" then
                    if ROLE_SLOT_KO[tail] then
                        return na .. "/" .. (na + nb) .. " (" .. ROLE_SLOT_KO[tail] .. nb .. "명 구함)"
                    end
                    return na .. "/" .. (na + nb) .. " (" .. nb .. "명 구함) " .. tail
                end
                return na .. "/" .. (na + nb) .. " (" .. nb .. "명 구함)"
            end
            return a .. "=" .. b .. (tail or "")
        end
        out = string.gsub(out, "(%d+)=(%d+)([%a]*)", replaceSlotKO)
        out = string.gsub(out, "(%d+)\231\173\137(%d+)([%a]*)", replaceSlotKO)
        out = string.gsub(out, "(%d+)[Gg]([^%a])", "%1골드%2")
        out = string.gsub(out, "(%d+)[Gg]$", "%1골드")
        out = string.gsub(out, "(%d+)[Yy]([^%a])", "%1실버%2")
        out = string.gsub(out, "(%d+)[Yy]$", "%1실버")
        out = ReplaceLangSlangNumber(out, "110", " 로머 조심 ", false)
        out = ReplaceLangSlangNumber(out, "999", " 부활 부탁 ", false)
        out = ReplaceLangSlangNumber(out, "88",  " 수고하세요 ", true)
    elseif lang == "es" then
        out = string.gsub(out, "[Xx][Yy]%+%s*(%d+)", "SR+%1")
        out = string.gsub(out, "[Xx][Yy]\229\138\160%s*(%d+)", "SR+%1")
        out = string.gsub(out, "\232\174\184%+%s*(%d+)", "SR+%1")
        local function replaceSlotES(a, b, tail)
            local na, nb = tonumber(a), tonumber(b)
            if na and nb and na >= 1 and nb >= 1 and (na + nb) <= 40 then
                if tail and tail ~= "" then
                    if ROLE_SLOT_ES[tail] then
                        return na .. "/" .. (na + nb) .. " (faltan " .. nb .. ROLE_SLOT_ES[tail] .. ")"
                    end
                    return na .. "/" .. (na + nb) .. " (faltan " .. nb .. ") " .. tail
                end
                return na .. "/" .. (na + nb) .. " (faltan " .. nb .. ")"
            end
            return a .. "=" .. b .. (tail or "")
        end
        out = string.gsub(out, "(%d+)=(%d+)([%a]*)", replaceSlotES)
        out = string.gsub(out, "(%d+)\231\173\137(%d+)([%a]*)", replaceSlotES)
        out = string.gsub(out, "(%d+)[Gg]([^%a])", "%1 oro%2")
        out = string.gsub(out, "(%d+)[Gg]$", "%1 oro")
        out = string.gsub(out, "(%d+)[Yy]([^%a])", "%1 plata%2")
        out = string.gsub(out, "(%d+)[Yy]$", "%1 plata")
        out = ReplaceLangSlangNumber(out, "110", " Cuidado patrulla ", false)
        out = ReplaceLangSlangNumber(out, "999", " Revíveme por favor ", false)
        out = ReplaceLangSlangNumber(out, "88",  " Adiós ", true)
    end
    return out
end

-- ============================================================================
-- MULTI-LANGUAGE GLOSSARY MATCHER + PLACEHOLDER PROTECTION
-- ============================================================================
-- Single-CJK keys (plus 88/110 handled safely in PreprocessForLang) that remain
-- active for standalone Exact matches but are skipped during Partial scanning to
-- avoid false positives inside words like 跑出人群, 不收宠物, 拍卖行, 差距, 哪来的.
local LANG_EXACT_ONLY_PARTIAL_SKIP = {
    ["收"] = true,
    ["出"] = true,
    ["卖"] = true,
    ["买"] = true,
    ["差"] = true,
    ["来"] = true,
    ["缺"] = true,
    ["88"] = true,
    ["110"] = true,
    ["999"] = true,
    ["起来"] = true,
    ["黑手"] = true,
}

-- Ambiguous / single-syllable Korean keys in out_ko_en / out_ko_zh that remain valid
-- for standalone Exact matches, but are skipped during Partial scanning to prevent
-- everyday Korean collisions (e.g. 40야드=40 yards, 1.18 패치=patch, 보기 좋네요, 신기하다,
-- 신사적, 수사대, 힐스브래드/힐링/하이힐, 탱크, 착용 시 귀속, 쌍둥이 동생, 축구 선수, 집에 손님들).
local KO_OUT_EXACT_ONLY_PARTIAL_SKIP = {
    ["야드"] = true,
    ["패치"] = true,
    ["보기"] = true,
    ["신기"] = true,
    ["신사"] = true,
    ["수사"] = true,
    ["탱"] = true,
    ["힐"] = true,
    ["귀속"] = true,
    ["쌍둥이"] = true,
    ["선수"] = true,
    ["손님"] = true,
}

-- Allowed single-syllable and two-syllable Korean postpositional noun particles
-- (조사 / 접미사) that may immediately follow a Korean noun in an eojeol
-- (e.g. 전사가, 법사님, 화심에, 검둥으로, 흑마한테, 네파까지, 경매장보다).
-- Any other trailing Hangul syllable (e.g. 전사하신, 패치노트, 힐스브래드) is rejected.
local KO_ALLOWED_RIGHT_PARTICLES = {
    ["은"] = true, ["는"] = true, ["이"] = true, ["가"] = true,
    ["을"] = true, ["를"] = true, ["과"] = true, ["와"] = true,
    ["도"] = true, ["만"] = true, ["에"] = true, ["의"] = true,
    ["로"] = true, ["랑"] = true, ["나"] = true, ["님"] = true,
    ["들"] = true, ["요"] = true,
}

local KO_ALLOWED_RIGHT_PARTICLES_2 = {
    ["으로"] = true, ["한테"] = true, ["에게"] = true, ["까지"] = true,
    ["보다"] = true, ["부터"] = true, ["마다"] = true, ["처럼"] = true,
}

local strbyte  = string.byte
local strsub   = string.sub
local strlen   = string.len
local strchar  = string.char
local strlower = string.lower
local strfind  = string.find
local strgsub  = string.gsub
local tinsert  = table.insert
local tremove  = table.remove
local tgetn    = table.getn
local tsort    = table.sort
local tconcat  = table.concat
local twipe    = table.wipe -- ClassicAPI native C++ table.wipe fast-path (nil on stock 1.12)

-- Reusable scratch arrays & candidate slot pool (non-re-entrant, avoids per-message GC churn)
local langScratchMatches    = {}
local langScratchCandidates = {}
local langScratchCandPool   = {}
local langScratchDirect     = {}
local langScratchProt       = {}
local langPrevMatchN, langPrevCandN, langPrevDirectN, langPrevProtN = 0, 0, 0, 0

local function ResetLangScratchArray(t, prevN)
    if twipe then
        twipe(t)
    elseif prevN > 0 then
        for i = prevN, 1, -1 do t[i] = nil end
    end
end

-- Hangul syllable UTF-8 lead bytes: U+AC00..U+D7A3 -> 0xEA..0xED (234..237), 3 bytes each.
local function IsHangulLeadByte(b)
    return b and b >= 234 and b <= 237
end

local function HasHangulWordViolation(s, startPos, endPos, textLen)
    -- Left boundary: cannot start mid-word right after another Hangul syllable (e.g. 공구함, 도구함, 하이힐)
    if startPos > 3 and IsHangulLeadByte(strbyte(s, startPos - 3)) then
        return true
    end
    -- Right boundary: if followed immediately by a Hangul syllable, only allow noun particles (조사)
    if (endPos + 3) <= textLen and IsHangulLeadByte(strbyte(s, endPos + 1)) then
        local nextSyll = strsub(s, endPos + 1, endPos + 3)
        if KO_ALLOWED_RIGHT_PARTICLES[nextSyll] then
            return false
        end
        if (endPos + 6) <= textLen and IsHangulLeadByte(strbyte(s, endPos + 4)) then
            local next2Syll = strsub(s, endPos + 1, endPos + 6)
            if KO_ALLOWED_RIGHT_PARTICLES_2[next2Syll] then
                -- After a 2-syllable particle, allow end-of-eojeol or an auxiliary 1-syllable particle (e.g. 한테서, 까지는, 으로는)
                if (endPos + 9) <= textLen and IsHangulLeadByte(strbyte(s, endPos + 7)) then
                    local afterSyll = strsub(s, endPos + 7, endPos + 9)
                    if afterSyll ~= "서" and not KO_ALLOWED_RIGHT_PARTICLES[afterSyll] then
                        return true
                    end
                end
                return false
            end
        end
        return true
    end
    return false
end

local langPrefixBucketsCache = {}

local function IsAsciiAlnum(b)
    return b and ((b >= 48 and b <= 57) or (b >= 65 and b <= 90) or (b >= 97 and b <= 122))
end

local function LowerLatinAccentByte(c)
    local b = strbyte(c, 1)
    if b == 151 then return "\195" .. c end
    return "\195" .. strchar(b + 32)
end

-- Lowercase ASCII + UTF-8 Latin-1 uppercase accented letters (ÁÉÍÓÚÜÑ: 195, 128..158 -> +32, except 151 ×)
-- Preserves exact UTF-8 byte offsets so startPos/endPos map 1:1 onto original text.
local function LowerLatinUTF8(s)
    local lowered = strlower(s)
    if not strfind(lowered, "\195", 1, true) then return lowered end
    return (strgsub(lowered, "\195([\128-\158])", LowerLatinAccentByte))
end

-- True when the byte immediately preceding startPos or following endPos is an ASCII alnum
-- OR a 2-byte UTF-8 Latin-1 accented letter (e.g. prevents "mago" matching inside "estómago").
local function HasLatinWordNeighbor(s, startPos, endPos, textLen)
    local before = startPos > 1 and strbyte(s, startPos - 1) or nil
    if IsAsciiAlnum(before) then return true end
    if startPos > 2 and strbyte(s, startPos - 2) == 195 and before and before >= 128 and before <= 191 and before ~= 151 and before ~= 183 then
        return true
    end
    local after = endPos < textLen and strbyte(s, endPos + 1) or nil
    if IsAsciiAlnum(after) then return true end
    if after == 195 and (endPos + 2) <= textLen then
        local after2 = strbyte(s, endPos + 2)
        if after2 and after2 >= 128 and after2 <= 191 and after2 ~= 151 and after2 ~= 183 then
            return true
        end
    end
    return false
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

local function GetLangUTF8LeadKey(s, pos)
    local b1 = strbyte(s, pos)
    if not b1 then return nil, 1 end
    if b1 < 128 then
        return b1, 1
    elseif b1 >= 224 and b1 <= 239 then
        local b2 = strbyte(s, pos + 1) or 0
        local b3 = strbyte(s, pos + 2) or 0
        return (b1 * 65536) + (b2 * 256) + b3, 3
    elseif b1 >= 194 and b1 <= 223 then
        local b2 = strbyte(s, pos + 1) or 0
        return (b1 * 256) + b2, 2
    elseif b1 >= 240 then
        local b2 = strbyte(s, pos + 1) or 0
        local b3 = strbyte(s, pos + 2) or 0
        local b4 = strbyte(s, pos + 3) or 0
        return ((b1 * 256 + b2) * 256 + b3) * 256 + b4, 4
    end
    return b1, 1
end

local function CompareLangBucketEntry(a, b)
    if a.keyLen ~= b.keyLen then return a.keyLen > b.keyLen end
    return a.key < b.key
end

local function CompareLangCandidatePriority(a, b)
    if a.keyLen ~= b.keyLen then return a.keyLen > b.keyLen end
    if a.key ~= b.key then return a.key < b.key end
    return a.startPos < b.startPos
end

local function CompareLangMatchStartPos(a, b)
    return a.startPos < b.startPos
end

local function GetLangPrefixBuckets(tableKey, caseInsensitive)
    local tbl = WoWTranslateGlossaryByLang[tableKey]
    if not tbl then return nil, nil end
    if not langPrefixBucketsCache[tableKey] then
        local isKoSrc = (tableKey == "out_ko_en" or tableKey == "out_ko_zh")
        local buckets = {}
        for k, v in pairs(tbl) do
            local skip = ((tableKey == "ko" or tableKey == "es") and LANG_EXACT_ONLY_PARTIAL_SKIP[k])
                      or (isKoSrc and KO_OUT_EXACT_ONLY_PARTIAL_SKIP[k])
            if not skip then
                local klen = strlen(k)
                if klen > 0 then
                    local bKey, clen = GetLangUTF8LeadKey(k, 1)
                    local reqB = caseInsensitive or isKoSrc
                    if not reqB and klen <= 3 then
                        reqB = true
                        for i = 1, klen do
                            if strbyte(k, i) > 127 then
                                reqB = false
                                break
                            end
                        end
                    end
                    local bucket = buckets[bKey]
                    if not bucket then
                        bucket = {}
                        buckets[bKey] = bucket
                    end
                    local lastB = strbyte(k, klen)
                    tinsert(bucket, {
                        key       = k,
                        keyLen    = klen,
                        leadLen   = clen,
                        nextByte  = (klen > clen) and strbyte(k, clen + 1) or nil,
                        lastByte  = lastB,
                        rep       = v,
                        reqB      = reqB,
                        reqRightB = (not reqB) and (lastB <= 127) and IsAsciiAlnum(lastB),
                    })
                end
            end
        end
        for _, bucket in pairs(buckets) do
            tsort(bucket, CompareLangBucketEntry)
            local bn = tgetn(bucket)
            bucket.n = bn
            bucket.minLen = bucket[bn].keyLen
        end
        langPrefixBucketsCache[tableKey] = buckets
    end
    return langPrefixBucketsCache[tableKey], tbl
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
    local trimmed = strgsub(text, "^%s+", "")
    trimmed = strgsub(trimmed, "%s+$", "")
    local lookup = caseInsensitive and LowerLatinUTF8(trimmed) or trimmed
    local exact = tbl[lookup]
    if exact then
        return exact, "glossary_exact_" .. tk
    end
    return nil, nil
end

local function RunGlossaryMatch(text, tableKey, caseInsensitive, withItemPivot)
    local buckets, tbl = GetLangPrefixBuckets(tableKey, caseInsensitive)
    if not buckets or not tbl then return nil, nil, nil end

    local searchText = caseInsensitive and LowerLatinUTF8(text) or text
    local isKoreanSource = (tableKey == "out_ko_en" or tableKey == "out_ko_zh")
    ResetLangScratchArray(langScratchMatches, langPrevMatchN)
    ResetLangScratchArray(langScratchCandidates, langPrevCandN)
    local matches = langScratchMatches
    local matchCount = 0
    local candidates = langScratchCandidates
    local candCount = 0
    local textLen = strlen(text)

    -- Optional Chinese item-name pivot (ZH -> official EN item name so Google translates
    -- item names accurately into KO/ES instead of translating Chinese literally)
    if withItemPivot and WoWTranslate_FindItemNames then
        local items = WoWTranslate_FindItemNames(text, true)
        if items then
            for i = 1, tgetn(items) do
                local it = items[i]
                it.isItem = true
                matchCount = matchCount + 1
                matches[matchCount] = it
            end
        end
    end

    local pos = 1
    local prevWasWordChar = false
    while pos <= textLen do
        local bKey, clen = GetLangUTF8LeadKey(searchText, pos)

        -- Word-start fast skip: in Latin caseInsensitive (ES/EN) and Hangul (KO) tables,
        -- matches cannot start mid-word immediately after another word character.
        local skipMidWord = (caseInsensitive or isKoreanSource) and prevWasWordChar
        if not skipMidWord then
            local bucket = buckets[bKey]
            local remLen = textLen - pos + 1
            if bucket and remLen >= bucket.minLen then
                local nextB = (remLen > clen) and strbyte(searchText, pos + clen) or nil
                for i = 1, bucket.n do
                    local e = bucket[i]
                    local endPos = pos + e.keyLen - 1
                    if endPos <= textLen and (not e.nextByte or nextB == e.nextByte) and strbyte(searchText, endPos) == e.lastByte then
                        local ok = true
                        if e.reqB then
                            if caseInsensitive then
                                if HasLatinWordNeighbor(searchText, pos, endPos, textLen) then
                                    ok = false
                                end
                            elseif isKoreanSource then
                                if HasHangulWordViolation(searchText, pos, endPos, textLen) then
                                    ok = false
                                end
                            else
                                local before = pos > 1 and strbyte(searchText, pos - 1) or nil
                                local after  = endPos < textLen and strbyte(searchText, endPos + 1) or nil
                                if IsAsciiAlnum(before) or IsAsciiAlnum(after) then
                                    ok = false
                                end
                            end
                        elseif e.reqRightB then
                            local after = endPos < textLen and strbyte(searchText, endPos + 1) or nil
                            if IsAsciiAlnum(after) then
                                ok = false
                            end
                        end
                        if ok and (e.keyLen == e.leadLen or strsub(searchText, pos, endPos) == e.key) then
                            candCount = candCount + 1
                            local slot = langScratchCandPool[candCount]
                            if not slot then
                                slot = {}
                                langScratchCandPool[candCount] = slot
                            end
                            slot.startPos    = pos
                            slot.endPos      = endPos
                            slot.key         = e.key
                            slot.keyLen      = e.keyLen
                            slot.replacement = e.rep
                            slot.startsWide  = strbyte(text, pos) > 127
                            slot.endsWide    = strbyte(text, endPos) > 127
                            slot.isItem      = nil
                            candidates[candCount] = slot
                        end
                    end
                end
            end
        end

        if caseInsensitive then
            if clen == 1 then
                prevWasWordChar = IsAsciiAlnum(bKey)
            elseif clen == 2 and strbyte(searchText, pos) == 195 then
                local b2 = strbyte(searchText, pos + 1)
                prevWasWordChar = (b2 and b2 >= 128 and b2 <= 191 and b2 ~= 151 and b2 ~= 183) or false
            else
                prevWasWordChar = false
            end
        elseif isKoreanSource then
            prevWasWordChar = (clen == 3 and IsHangulLeadByte(strbyte(searchText, pos))) or false
        end

        pos = pos + clen
    end

    if candCount > 0 then
        if candCount > 1 then
            tsort(candidates, CompareLangCandidatePriority)
        end
        local lastAcceptedKey = nil
        local lastAcceptedEnd = 0
        for ci = 1, candCount do
            local c = candidates[ci]
            local startPos, endPos, keyLen = c.startPos, c.endPos, c.keyLen
            if c.key == lastAcceptedKey and startPos <= lastAcceptedEnd then
                -- skip self-overlap of same key
            else
                local ok = true
                local mi = 1
                while mi <= matchCount do
                    local m = matches[mi]
                    if startPos <= m.endPos and endPos >= m.startPos then
                        if m.isItem and startPos <= m.startPos and endPos >= m.endPos and keyLen > (m.endPos - m.startPos + 1) then
                            tremove(matches, mi)
                            matchCount = matchCount - 1
                        else
                            ok = false
                            break
                        end
                    else
                        mi = mi + 1
                    end
                end
                if ok then
                    lastAcceptedKey = c.key
                    lastAcceptedEnd = endPos
                    matchCount = matchCount + 1
                    matches[matchCount] = c
                end
            end
        end
    end

    langPrevCandN = candCount
    if matchCount == 0 then
        langPrevMatchN = 0
        return nil, nil, nil
    end
    langPrevMatchN = matchCount

    if matchCount > 1 then
        tsort(matches, CompareLangMatchStartPos)
    end

    ResetLangScratchArray(langScratchDirect, langPrevDirectN)
    ResetLangScratchArray(langScratchProt, langPrevProtN)
    local directParts = langScratchDirect
    local directCount = 0
    local protParts = langScratchProt
    local protCount = 0
    local placeholders = {}
    local phIndex = 0
    local lastEnd = 0
    local hasPrev = false
    local prevLastByte = nil
    local prevIsRepl = false
    local prevEndsWide = false

    for i = 1, matchCount do
        local m = matches[i]
        if m.startPos > lastEnd + 1 then
            local rawSpan = strsub(text, lastEnd + 1, m.startPos - 1)
            local rawLen = strlen(rawSpan)
            if rawLen > 0 then
                if hasPrev then
                    local ns = strbyte(rawSpan, 1)
                    if prevLastByte ~= 32 and ns ~= 32 and prevIsRepl and (IsAsciiAlnum(ns) or prevEndsWide) then
                        directCount = directCount + 1
                        directParts[directCount] = " "
                    end
                end
                hasPrev = true
                prevLastByte = strbyte(rawSpan, rawLen)
                prevIsRepl = false
                prevEndsWide = false
            end
            directCount = directCount + 1
            directParts[directCount] = rawSpan
            protCount = protCount + 1
            protParts[protCount] = rawSpan
        end

        local rep = m.replacement
        local repLen = strlen(rep)
        if repLen > 0 then
            if hasPrev then
                local ns = strbyte(rep, 1)
                if prevLastByte ~= 32 and ns ~= 32 then
                    if prevIsRepl or IsAsciiAlnum(prevLastByte) or m.startsWide then
                        directCount = directCount + 1
                        directParts[directCount] = " "
                    end
                end
            end
            hasPrev = true
            prevLastByte = strbyte(rep, repLen)
            prevIsRepl = true
            prevEndsWide = m.endsWide
        end
        directCount = directCount + 1
        directParts[directCount] = rep

        if m.isItem then
            protCount = protCount + 1
            protParts[protCount] = " " .. rep .. " "
        else
            phIndex = phIndex + 1
            placeholders[phIndex] = rep
            protCount = protCount + 1
            protParts[protCount] = " http://gl.wt/" .. phIndex .. " "
        end
        lastEnd = m.endPos
    end

    if lastEnd < textLen then
        local tail = strsub(text, lastEnd + 1)
        local tailLen = strlen(tail)
        if tailLen > 0 and hasPrev then
            local ns = strbyte(tail, 1)
            if prevLastByte ~= 32 and ns ~= 32 and prevIsRepl and (IsAsciiAlnum(ns) or prevEndsWide) then
                directCount = directCount + 1
                directParts[directCount] = " "
            end
        end
        directCount = directCount + 1
        directParts[directCount] = tail
        protCount = protCount + 1
        protParts[protCount] = tail
    end

    langPrevDirectN = directCount
    langPrevProtN = protCount
    return tconcat(directParts, "", 1, directCount), tconcat(protParts, "", 1, protCount), (phIndex > 0 and placeholders or nil)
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
-- Case-insensitive and whitespace-tolerant so Google sentence-initial capitalization ("Http://gl.wt/1")
-- or inserted spaces ("http://gl.wt/ 1", "http: //gl .wt / 1") never leak URL prefixes.
function WoWTranslate_RestoreGlossaryPlaceholders(text, placeholders, fallbackDirectText)
    if not text or not placeholders then return text end
    local expected = table.getn(placeholders)
    local restoredSet = nil
    local restoredCount = 0
    local function recordRestore(idx)
        if not restoredSet then restoredSet = {} end
        if not restoredSet[idx] then
            restoredSet[idx] = true
            restoredCount = restoredCount + 1
        end
    end

    local out = string.gsub(text, "[Hh][Tt][Tt][Pp][Ss]?%s*:%s*//%s*[Gg][Ll]%s*%.%s*[Ww][Tt]%s*/%s*(%d+)", function(idxStr)
        local idx = tonumber(idxStr)
        local val = idx and placeholders[idx]
        if val then
            recordRestore(idx)
            return val
        end
        return "http://gl.wt/" .. idxStr
    end)
    -- Fallback if translator stripped the http:// scheme
    out = string.gsub(out, "[Gg][Ll]%s*%.%s*[Ww][Tt]%s*/%s*(%d+)", function(idxStr)
        local idx = tonumber(idxStr)
        local val = idx and placeholders[idx]
        if val then
            recordRestore(idx)
            return val
        end
        return "gl.wt/" .. idxStr
    end)
    -- Fallback if Google MT inverted a following noun between gl.wt/ and the index
    -- (e.g. "http://gl.wt/3 队" -> "http://gl.wt/Team 3", "http://gl.wt/1 本" -> "http://gl.wt/version 1")
    out = string.gsub(out, "[Hh][Tt][Tt][Pp][Ss]?%s*:%s*//%s*[Gg][Ll]%s*%.%s*[Ww][Tt]%s*/%s*([%a]+)%s+(%d+)", function(word, idxStr)
        local idx = tonumber(idxStr)
        local val = idx and placeholders[idx]
        if val then
            recordRestore(idx)
            return val .. " " .. word
        end
        return "http://gl.wt/" .. word .. " " .. idxStr
    end)
    out = string.gsub(out, "[Gg][Ll]%s*%.%s*[Ww][Tt]%s*/%s*([%a]+)%s+(%d+)", function(word, idxStr)
        local idx = tonumber(idxStr)
        local val = idx and placeholders[idx]
        if val then
            recordRestore(idx)
            return val .. " " .. word
        end
        return "gl.wt/" .. word .. " " .. idxStr
    end)

    -- Dropped-placeholder collapse guard (verified on 45 collapsed messages in real Google MT logs):
    -- If Google Translate truncated the sentence and dropped >= half of the gl.wt/N placeholders,
    -- fall back to the intact direct glossary text instead of showing a single truncated fragment.
    if expected >= 2 and restoredCount * 2 <= expected and fallbackDirectText and fallbackDirectText ~= "" then
        out = fallbackDirectText
    end

    out = string.gsub(out, "%s+", " ")
    out = string.gsub(out, "^%s+", "")
    out = string.gsub(out, "%s+$", "")
    return out
end
