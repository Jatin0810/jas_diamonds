class DiamondDetailsModel {
  String? status;
  String? message;
  String? pCt;
  String? name;
  String? shape;
  String? weight;
  String? color;
  String? clarity;
  String? cutGrade;
  String? polish;
  String? videoUrl;
  String? diamondImage;
  String? priceTotal;
  String? rap;
  String? certComments;
  String? remarks;
  String? symmetry;
  String? lab;
  String? pavilionDepth;
  String? pavilionAngle;
  String? crownheight;
  String? crownAngle;
  String? fluoresence;
  String? table;
  String? depth;
  String? ratio;
  String? measurements;
  String? girdel;
  String? matchingNum;
  String? markupPrice;
  String? certificateNum;

  DiamondDetailsModel(
      {this.status,
      this.message,
      this.pCt,
      this.name,
      this.shape,
      this.weight,
      this.color,
      this.clarity,
      this.cutGrade,
      this.polish,
      this.videoUrl,
      this.diamondImage,
      this.priceTotal,
      this.rap,
      this.certComments,
      this.remarks,
      this.symmetry,
      this.lab,
      this.pavilionDepth,
      this.pavilionAngle,
      this.crownheight,
      this.crownAngle,
      this.fluoresence,
      this.table,
      this.depth,
      this.ratio,
      this.measurements,
      this.girdel,
      this.matchingNum,
      this.markupPrice,
      this.certificateNum});

  DiamondDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    pCt = json['p/ct'];
    name = json['name'];
    shape = json['shape'];
    weight = json['weight'];
    color = json['color'];
    clarity = json['clarity'];
    cutGrade = json['cut-grade'];
    polish = json['polish'];
    videoUrl = json['video-url'];
    diamondImage = json['diamond-image'];
    priceTotal = json['priceTotal'];
    rap = json['rap'].toString();
    certComments = json['cert-comments'];
    remarks = json['remarks'];
    symmetry = json['symmetry'];
    lab = json['lab'];
    pavilionDepth = json['pavilion-depth'];
    pavilionAngle = json['pavilion-angle'];
    crownheight = json['crownheight'];
    crownAngle = json['crown-angle'];
    fluoresence = json['fluoresence'];
    table = json['table'];
    depth = json['depth'];
    ratio = json['ratio'];
    measurements = json['measurements'];
    girdel = json['girdel'];
    matchingNum = json['matching-num'];
    markupPrice = json['markupPrice'];
    certificateNum = json['certificate-num'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    data['p/ct'] = pCt;
    data['name'] = name;
    data['shape'] = shape;
    data['weight'] = weight;
    data['color'] = color;
    data['clarity'] = clarity;
    data['cut-grade'] = cutGrade;
    data['polish'] = polish;
    data['video-url'] = videoUrl;
    data['diamond-image'] = diamondImage;
    data['priceTotal'] = priceTotal;
    data['rap'] = rap;
    data['cert-comments'] = certComments;
    data['remarks'] = remarks;
    data['symmetry'] = symmetry;
    data['lab'] = lab;
    data['pavilion-depth'] = pavilionDepth;
    data['pavilion-angle'] = pavilionAngle;
    data['crownheight'] = crownheight;
    data['crown-angle'] = crownAngle;
    data['fluoresence'] = fluoresence;
    data['table'] = table;
    data['depth'] = depth;
    data['ratio'] = ratio;
    data['measurements'] = measurements;
    data['girdel'] = girdel;
    data['matching-num'] = matchingNum;
    data['markupPrice'] = markupPrice;
    data['certificate-num'] = certificateNum;
    return data;
  }
}
