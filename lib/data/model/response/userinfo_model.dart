class UserInfoModel {
  int? id;
  String? name;
  String? firstName;
  String? lastName;
  String? email;
  String? emailVerifiedAt;
  String? adresseUser;
  String? phone;
  String? avatar;
  String? typeUser;
  String? password;
  String? url;
  int? soldeEcoCoin;
  int? active;
  int? delete;
  String? telUser;
  int? quartierId;
  String? createdAt;
  String? updatedAt;

  UserInfoModel(
      {this.id,
      this.name,
      this.firstName,
      this.lastName,
      this.email,
      this.emailVerifiedAt,
      this.adresseUser,
      this.phone,
      this.avatar,
      this.typeUser,
      this.password,
      this.url,
      this.soldeEcoCoin,
      this.active,
      this.delete,
      this.telUser,
      this.quartierId,
      this.createdAt,
      this.updatedAt});

  UserInfoModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    emailVerifiedAt = json['email_verified_at'];
    adresseUser = json['adresse_user'];
    phone = json['phone'];
    avatar = json['avatar'];
    typeUser = json['type_user'];
    password = json['password'];
    url = json['url'];
    soldeEcoCoin = json['solde_eco_coin'];
    active = json['active'];
    delete = json['delete'];
    telUser = json['tel_user'];
    quartierId = json['quartier_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['first_name'] = this.firstName;
    data['last_name'] = this.lastName;
    data['email'] = this.email;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['adresse_user'] = this.adresseUser;
    data['phone'] = this.phone;
    data['avatar'] = this.avatar;
    data['type_user'] = this.typeUser;
    data['password'] = this.password;
    data['url'] = this.url;
    data['solde_eco_coin'] = this.soldeEcoCoin;
    data['active'] = this.active;
    data['delete'] = this.delete;
    data['tel_user'] = this.telUser;
    data['quartier_id'] = this.quartierId;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
