class LocationResponse {
  final List<LocationItem> locations;

  LocationResponse({required this.locations});

  factory LocationResponse.fromJson(Map<String, dynamic> json) {
    return LocationResponse(
      locations: (json['Location'] as List)
          .map((e) => LocationItem.fromJson(e))
          .toList(),
    );
  }
}

class LocationItem {
  final String lookname;
  final String lookcode;

  LocationItem({
    required this.lookname,
    required this.lookcode,
  });

  factory LocationItem.fromJson(Map<String, dynamic> json) {
    return LocationItem(
      lookname: json['lookname'] ?? '',
      lookcode: json['lookcode'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lookname': lookname,
      'lookcode': lookcode,
    };
  }
}