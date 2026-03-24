import 'dart:convert';

List<DashboardResponse> dashboardResponseFromJson(String str) =>
    List<DashboardResponse>.from(
        json.decode(str).map((x) => DashboardResponse.fromJson(x)));

String dashboardResponseToJson(List<DashboardResponse> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class DashboardResponse {
  final List<TopData> topData;
  final String? filter;
  final String? breedYear;
  final String? breedLocation;
  final String? embryo;
  final String? natural;
  final String? artificial;
  final int? breedTotal;
  final List<BreedingMethod> breedingMethod;
  final String? pregnancyStatus;
  final String? racingYear;
  final String? racingLocation;
  final String? racingTypes;
  final String? monthlyRaces;
  final List<RacingStatus> racingStatus;
  final List<RacingStatus> racingStatusE;
  final String? semmenYear;
  final String? semmenLocation;
  final String? semenCollection;
  final String? semenSale;
  final String? semenPurchase;
  final String? semenTransfer;
  final String? semmeData;

  DashboardResponse({
    required this.topData,
    this.filter,
    this.breedYear,
    this.breedLocation,
    this.embryo,
    this.natural,
    this.artificial,
    this.breedTotal,
    required this.breedingMethod,
    this.pregnancyStatus,
    this.racingYear,
    this.racingLocation,
    this.racingTypes,
    this.monthlyRaces,
    required this.racingStatus,
    required this.racingStatusE,
    this.semmenYear,
    this.semmenLocation,
    this.semenCollection,
    this.semenSale,
    this.semenPurchase,
    this.semenTransfer,
    this.semmeData,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) =>
      DashboardResponse(
        topData: List<TopData>.from(
            (json["topData"] ?? []).map((x) => TopData.fromJson(x))),
        filter: json["filter"],
        breedYear: json["breedYear"],
        breedLocation: json["breedLocation"],
        embryo: json["embryo"],
        natural: json["natural"],
        artificial: json["artificial"],
        breedTotal: json["breedTotal"],
        breedingMethod: List<BreedingMethod>.from(
            (json["breedingMethod"] ?? [])
                .map((x) => BreedingMethod.fromJson(x))),
        pregnancyStatus: json["pregnancyStatus"],
        racingYear: json["racingYear"],
        racingLocation: json["racingLocation"],
        racingTypes: json["racingTypes"],
        monthlyRaces: json["monthlyRaces"],
        racingStatus: List<RacingStatus>.from(
            (json["racingStatus"] ?? [])
                .map((x) => RacingStatus.fromJson(x))),
        racingStatusE: List<RacingStatus>.from(
            (json["racingStatusE"] ?? [])
                .map((x) => RacingStatus.fromJson(x))),
        semmenYear: json["semmenYear"],
        semmenLocation: json["semmenLocation"],
        semenCollection: json["semenCollection"],
        semenSale: json["semenSale"],
        semenPurchase: json["semenPurchase"],
        semenTransfer: json["semenTransfer"],
        semmeData: json["semmeData"],
      );

  Map<String, dynamic> toJson() => {
        "topData": List<dynamic>.from(topData.map((x) => x.toJson())),
        "filter": filter,
        "breedYear": breedYear,
        "breedLocation": breedLocation,
        "embryo": embryo,
        "natural": natural,
        "artificial": artificial,
        "breedTotal": breedTotal,
        "breedingMethod":
            List<dynamic>.from(breedingMethod.map((x) => x.toJson())),
        "pregnancyStatus": pregnancyStatus,
        "racingYear": racingYear,
        "racingLocation": racingLocation,
        "racingTypes": racingTypes,
        "monthlyRaces": monthlyRaces,
        "racingStatus":
            List<dynamic>.from(racingStatus.map((x) => x.toJson())),
        "racingStatusE":
            List<dynamic>.from(racingStatusE.map((x) => x.toJson())),
        "semmenYear": semmenYear,
        "semmenLocation": semmenLocation,
        "semenCollection": semenCollection,
        "semenSale": semenSale,
        "semenPurchase": semenPurchase,
        "semenTransfer": semenTransfer,
        "semmeData": semmeData,
      };
}

class TopData {
  final int? totalHorses;
  final int? uaeHorses;
  final int? franceHorses;
  final int? totalWins;
  final int? uaeWins;
  final int? franceWins;
  final int? totalBroods;
  final int? uaeBroods;
  final int? franceBroods;
  final int? totalStud;
  final int? uaeStud;
  final int? franceStud;
  final int? totalTrainers;
  final int? uaeTrainers;
  final int? franceTrainers;
  final int? totalJockeys;
  final int? uaeJockeys;
  final int? franceJockeys;
  final int? totalSemen;
  final int? uaeSemen;
  final int? franceSemen;
  final int? totalFlatRace;
  final int? flatRaceUAE;
  final int? flatRaceFrance;
  final int? flatWinners;
  final int? totalEndurance;
  final int? enduranceUAE;
  final int? enduranceFrance;
  final int? enduranceWinners;
  final int? totalFoaled;
  final int? uaeFoaled;
  final int? franceFoaled;

  TopData({
    this.totalHorses,
    this.uaeHorses,
    this.franceHorses,
    this.totalWins,
    this.uaeWins,
    this.franceWins,
    this.totalBroods,
    this.uaeBroods,
    this.franceBroods,
    this.totalStud,
    this.uaeStud,
    this.franceStud,
    this.totalTrainers,
    this.uaeTrainers,
    this.franceTrainers,
    this.totalJockeys,
    this.uaeJockeys,
    this.franceJockeys,
    this.totalSemen,
    this.uaeSemen,
    this.franceSemen,
    this.totalFlatRace,
    this.flatRaceUAE,
    this.flatRaceFrance,
    this.flatWinners,
    this.totalEndurance,
    this.enduranceUAE,
    this.enduranceFrance,
    this.enduranceWinners,
    this.totalFoaled,
    this.uaeFoaled,
    this.franceFoaled,
  });

  factory TopData.fromJson(Map<String, dynamic> json) => TopData(
        totalHorses: json["totalHorses"],
        uaeHorses: json["uaeHorses"],
        franceHorses: json["franceHorses"],
        totalWins: json["totalWins"],
        uaeWins: json["uaeWins"],
        franceWins: json["franceWins"],
        totalBroods: json["totalBroods"],
        uaeBroods: json["uaeBroods"],
        franceBroods: json["franceBroods"],
        totalStud: json["totalStud"],
        uaeStud: json["uaeStud"],
        franceStud: json["franceStud"],
        totalTrainers: json["totalTrainers"],
        uaeTrainers: json["uaeTrainers"],
        franceTrainers: json["franceTrainers"],
        totalJockeys: json["totalJockeys"],
        uaeJockeys: json["uaeJockeys"],
        franceJockeys: json["franceJockeys"],
        totalSemen: json["totalSemen"],
        uaeSemen: json["uaeSemen"],
        franceSemen: json["franceSemen"],
        totalFlatRace: json["totalFlatRace"],
        flatRaceUAE: json["flatRaceUAE"],
        flatRaceFrance: json["flatRaceFrance"],
        flatWinners: json["flatWinners"],
        totalEndurance: json["totalEndurance"],
        enduranceUAE: json["enduranceUAE"],
        enduranceFrance: json["enduranceFrance"],
        enduranceWinners: json["enduranceWinners"],
        totalFoaled: json["totalFoaled"],
        uaeFoaled: json["uaeFoaled"],
        franceFoaled: json["franceFoaled"],
      );

  Map<String, dynamic> toJson() => {
        "totalHorses": totalHorses,
        "uaeHorses": uaeHorses,
        "franceHorses": franceHorses,
        "totalWins": totalWins,
        "uaeWins": uaeWins,
        "franceWins": franceWins,
        "totalBroods": totalBroods,
        "uaeBroods": uaeBroods,
        "franceBroods": franceBroods,
        "totalStud": totalStud,
        "uaeStud": uaeStud,
        "franceStud": franceStud,
        "totalTrainers": totalTrainers,
        "uaeTrainers": uaeTrainers,
        "franceTrainers": franceTrainers,
        "totalJockeys": totalJockeys,
        "uaeJockeys": uaeJockeys,
        "franceJockeys": franceJockeys,
        "totalSemen": totalSemen,
        "uaeSemen": uaeSemen,
        "franceSemen": franceSemen,
        "totalFlatRace": totalFlatRace,
        "flatRaceUAE": flatRaceUAE,
        "flatRaceFrance": flatRaceFrance,
        "flatWinners": flatWinners,
        "totalEndurance": totalEndurance,
        "enduranceUAE": enduranceUAE,
        "enduranceFrance": enduranceFrance,
        "enduranceWinners": enduranceWinners,
        "totalFoaled": totalFoaled,
        "uaeFoaled": uaeFoaled,
        "franceFoaled": franceFoaled,
      };
}

class BreedingMethod {
  final String? count;
  final String? name;
  final String? colorKey;

  BreedingMethod({this.count, this.name, this.colorKey});

  factory BreedingMethod.fromJson(Map<String, dynamic> json) => BreedingMethod(
        count: json["count"],
        name: json["name"],
        colorKey: json["colorKey"],
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "name": name,
        "colorKey": colorKey,
      };
}

class RacingStatus {
  final String? count;
  final String? name;
  final String? colorKey;

  RacingStatus({this.count, this.name, this.colorKey});

  factory RacingStatus.fromJson(Map<String, dynamic> json) => RacingStatus(
        count: json["count"],
        name: json["name"],
        colorKey: json["colorKey"],
      );

  Map<String, dynamic> toJson() => {
        "count": count,
        "name": name,
        "colorKey": colorKey,
      };
}