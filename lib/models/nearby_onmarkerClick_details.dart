class GetNearByOnclickMarkerDetailsMain {
  final List<GetNearByOnclickMarkerDetails>?
      getnearbyonclickmarkerdetailsmainlist;

  GetNearByOnclickMarkerDetailsMain({
    this.getnearbyonclickmarkerdetailsmainlist,
  });

  factory GetNearByOnclickMarkerDetailsMain.fromJson(List<dynamic> parsedJson) {
    List<GetNearByOnclickMarkerDetails>
        getnearbyonclickmarkerdetailsmainlisttemp = [];
    getnearbyonclickmarkerdetailsmainlisttemp = parsedJson
        .map((i) => GetNearByOnclickMarkerDetails.fromJson(i))
        .toList();

    return new GetNearByOnclickMarkerDetailsMain(
        getnearbyonclickmarkerdetailsmainlist:
            getnearbyonclickmarkerdetailsmainlisttemp);
  }
}

class GetNearByOnclickMarkerDetails {
  String? category;
  String? district;
  String? contact;
  String? mithraContactNumber;

  String? longitude;
  String? latitude;
  String? name;

  GetNearByOnclickMarkerDetails(
      {this.category,
      this.district,
      this.contact,
      this.mithraContactNumber,
      this.longitude,
      this.latitude,
      this.name});

  GetNearByOnclickMarkerDetails.fromJson(Map<String, dynamic> json) {
    category = json['category'];
    district = json['district'];
    contact = json['contact'];
    mithraContactNumber = json['mithraContactNumber'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['category'] = this.category;
    data['district'] = this.district;
    data['contact'] = this.contact;
    data['mithraContactNumber'] = this.mithraContactNumber;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['name'] = this.name;
    return data;
  }
}
