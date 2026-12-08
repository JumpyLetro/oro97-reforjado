landmark: MACRO
; x, y, name
	db \1 + 8, \2 + 16
	dw \3
ENDM

Landmarks:
; entries correspond to constants/landmark_constants.asm
	dbbw       0,   0, SpecialMapName
	landmark  100, 116, SilentTownName
	landmark  92, 116, Route101Name
	landmark  84, 116, SilentHillsName
	landmark  84, 100, PagotaCityName
	landmark  83,  99, BrassTowerName
	landmark  72, 100, Route102Name
	landmark  60, 100, WestportCityName
	landmark  59,  99, RadioTowerName
	landmark  60,  84, Route103Name
	landmark  60,  68, BirdonTownName
	landmark  59,  67, SlowpokeWellName
	landmark  60,  60, Route116Name
	landmark  52,  60, Route117Name
	landmark  52,  52, EndonCaveName
	landmark  44,  60, SanskritTownName
	landmark  44,  52, RuinsOfAlphName
	landmark  50,  48, TidalGrottoName
	landmark  32,  60, Route118Name
	landmark  20,  60, SunpointCityName
	landmark  19,  59, MagmaShaftName
	landmark  20,  52, SunpointDocksName
	landmark  20,  76, Route119Name
	landmark  28,  92, BoulderMinesName
	landmark  36,  92, Route120Name
	landmark  44,  92, TeknosCityName
	landmark  44,  76, BoardwalkName
	landmark  76,  68, Route104Name
	landmark  92,  68, Route105Name
	landmark  92,  76, JadeForestName
	landmark 100,  76, Route106Name
	landmark 108,  76, AlloyCityName
	landmark 108,  64, Route107Name
	landmark 108,  52, KobanIslandName
	landmark 107,  51, DragonsMawName
	landmark 116,  76, Route108Name
	landmark 124,  68, Route109Name
	landmark 124,  60, AmpareCavernName
	landmark 128,  52, Route110Name
	landmark 140,  52, BlueForestName
	landmark 136,  46, DeepwaterPassageName
	landmark 140,  40, Route111Name
	landmark 132,  36, WhirlIslandName
	landmark 140,  28, FrostpointTownName
	landmark 140,  68, Route112Name
	landmark 140,  84, StandCityName
	landmark 132,  84, NationalParkName
	landmark 140, 100, Route113Name
	landmark 132, 116, Route114Name
	landmark 124, 116, KantoRegionName
	landmark 108, 116, Route115Name
	landmark 100, 108, CrownPassName
	landmark 100, 100, CrownCityName
	landmark  96,  96, VictoryRoadName
	landmark 100,  92, NihonLeagueName
	landmark  20, 124, RainbowIslandName
	landmark  52, 124, TropicalIslandName
	landmark  36, 112, ForkedStraitName
	landmark  36,  92, IcedCavernName
	landmark  36, 100, KumeCityName
	landmark  44, 100, KumePointName
	landmark  60, 100, KeramaStraitName
	landmark  148,  92, AppleOrchardName
	landmark  148, 100, DaitoRanchName
	landmark  116, 100, GreatEastStraitName
	landmark  84, 100, NanjoForestName
	landmark  76,  96, UrasoeTrailName
	landmark  76,  84, UrasoeParkName
	landmark  76,  76, RyukyuCityName
	landmark  92,  68, CharredSummitName
	landmark  84,  68, MeridianPathName
	landmark  44,  44, CastleMountainName
	landmark  44,  52, IeTownName
	landmark  68,  52, MotobuPathName
	landmark  84,  52, NagoVillageName
	landmark  96,  52, IsenStraitName
	landmark 112,  52, SeasidePathName
	landmark 124,  52, JouleCaveName
	landmark 148, 28,  KikaiCalderaName
	landmark 140, 36,  KikaiVillageName
	landmark 140, 44,  KikaiStraitName
	landmark 132, 44,  TatsugoPathName  
	landmark 118,  44, BattleTowerName
	landmark 116,  44, AmamiCityName
	landmark  36, 124, FastShipName
	; the formula to get these numbers from the X/Y in tilemap studio is: (X or Y) * 8 + 4

SilentTownName:            db "PUEBLO¯SILENTE@"
CrownCityName:             db "CIUDAD¯CORONA@"
PagotaCityName:            db "CIUDAD¯PAGOTA@"
BirdonTownName:            db "PUEBLO¯ERIAL@"
WestportCityName:          db "CIUDAD¯PONIENTE@"
TeknosCityName:            db "CIUDAD¯PUNTERA@"
AlloyCityName:             db "CIUDAD¯ALEAR@"
SunpointCityName:          db "CIUDAD¯CALORINA@"
SanskritTownName:          db "PUEBLO¯SÁNSCRITO@"
BlueForestName:            db "BOSQUE AZUL@"
BrassTowerName:            db "TORRE LATÓN@"
RuinsOfAlphName:           db "RUINAS ALFA@"
TidalGrottoName:           db "GRUTA¯MAREAL@"
BoulderMinesName:           db "MINA¯PEÑASCO@"
SlowpokeWellName:          db "POZO¯SLOWPOKE@"
SlowpokeWellName_ESP:      db "POZO¯FLEMOSTRUO@"
SlowpokeWellName_JPN:      db "POZO¯YADON@"
RadioTowerName:            db "TORRE¯RADIO@"
NationalParkName:          db "PARQUE¯NACIONAL@"
EndonCaveName:             db "CUEVA¯EXTREMA@"
WhirlIslandName:          db "ISLA¯REMOLINO@"
ForkedStraitName:          db "ESTRECHO¯CRUZADO@"
DragonsMawName:            db "MANDÍBULA¯DRAGÓN@"
DeepwaterPassageName:      db "PASAJE¯ABISAL@"
TropicalIslandName:        db "ISLA¯TROPICAL@"
KobanIslandName:           db "ISLA KOBAN@"
CrownPassName:             db "PASO CORONA@"
KumeCityName:              db "CIUDAD KUME@"
NagoVillageName:           db "VILLA NAGO@"
AmamiCityName:             db "PUEBLO¯AMAMI@"
KantoRegionName:           db "REGIÓN DE¯KANTO@"
RyukyuCityName:            db "CIUDAD¯RYUKYU@"
StandCityName:             db "CIUDAD¯ENHIESTA@"
FrostpointTownName:        db "PUEBLO¯ESCARCHA@"
NihonLeagueName:           db "LIGA NIHON@"
VictoryRoadName:           db "CALLE¯VICTORIA@"
UrasoeParkName:            db "PARQUE¯URASOE@"
CharredSummitName:         db "CUMBRE¯CALCINADA@"
NanjoForestName:           db "BOSQUE¯NANJO@"
Route116Name:              db "RUTA 116@"
Route117Name:              db "RUTA 117@"
Route118Name:              db "RUTA 118@"
SunpointDocksName:         db "MUELLE¯CALORINA@"
Route119Name:              db "RUTA 119@"
Route120Name:              db "RUTA 120@"
Route114Name:              db "RUTA 114@"
SeasidePathName:           db "PASEO¯LITORAL@"
UrasoeTrailName:           db "SENDA¯URASOE@"
Route121Name:              db "RUTA 121@"
KeramaStraitName:          db "ESTRECHO¯KERAMA@"
IsenStraitName:            db "ESTRECHO¯ISEN@"
Route107Name:              db "RUTA 107@"
KumePointName:             db "PUNTO KUME@"
MeridianPathName:          db "SENDA¯MERIDIONAL@"
Route115Name:              db "RUTA 115@"
Route101Name:              db "RUTA 101@"
Route105Name:              db "RUTA 105@"
Route106Name:              db "RUTA 106@"
Route112Name:              db "RUTA 112@"
Route104Name:              db "RUTA 104@"
Route113Name:              db "RUTA 113@"
Route103Name:              db "RUTA 103@"
Route102Name:              db "RUTA 102@"
SilentHillsName:           db "COLINAS¯SILENTES@"
Route108Name:              db "RUTA 108@"
Route109Name:              db "RUTA 109@"
Route110Name:              db "RUTA 110@"
Route111Name:              db "RUTA 111@"
BoardwalkName:             db "PASARELA@"
AmpareCavernName:          db "CAVERNA¯AMPERIO@"
JadeForestName:            db "BOSQUE JADE@"
MagmaShaftName:            db "EJE MAGMA@"
FastShipName:              db "FERRY@"
IcedCavernName:            db "CAVERNA¯HELADA@"
JouleCaveName:             db "CUEVA¯JULIO@"
BattleTowerName:           db "TORRE¯BATALLA@"
RainbowIslandName:         db "ISLA¯ARCOÍRIS@"
TatsugoPathName:           db "SENDA¯TATSUGO@"
KikaiStraitName:           db "ESTRECHO¯KIKAI@"
KikaiVillageName:          db "VILLA KIKAI@"
KikaiCalderaName:          db "CALDERA¯KIKAI@"
GreatEastStraitName:       db "ESTRECHO¯ORIENTAL@"
DaitoRanchName:            db "RANCHO¯DAITO@"
AppleOrchardName:          db "MANZANAR@"
MotobuPathName:            db "SENDA¯MOTOBU@"
IeTownName:                db "PUEBLO IE@"
CastleMountainName:        db "MONTAÑA¯CASTILLO@"
SpecialMapName:            db "ESPECIAL@"
