class DetailsModel {
  final int? personId;
  final int? categoryId;
  final String? categoryName;
  final String? name;
  final String? website;
  final String? photoUrl;
  final String? email;
  final String? phone;
  final String? about;
  final String? overview;
  final String? earlyLife;
  final String? companyDetails;
  final String? visionAndStrategy;
  final String? futureOutlook;
  final String? inspiration;
  final List<Quote>? listQuotes;
  final List<Milestone>? listMilestones;
  final List<PeopleAboutCompany>? listPeopleAboutCompanies;
  final List<SocialMedia>? listSocialMedias;
  final List<ModelReference>? listModelReferences;
  final List<BookRead>? listModelBookRead;
  final List<PeopleCategory>? listPeopleCategory;
  final List<Award>? awards;
  final List<Image>? images;
  final List<String>? videoLinks;
  final List<String>? articleLinks;
  final List<SimilarProfile>? similarProfile;
  final List<RelatedCompany>? relatedCompanies;

  DetailsModel({
    this.personId,
    this.categoryId,
    this.categoryName,
    this.name,
    this.website,
    this.photoUrl,
    this.email,
    this.phone,
    this.about,
    this.overview,
    this.earlyLife,
    this.companyDetails,
    this.visionAndStrategy,
    this.futureOutlook,
    this.inspiration,
    this.listQuotes,
    this.listMilestones,
    this.listPeopleAboutCompanies,
    this.listSocialMedias,
    this.listModelReferences,
    this.listModelBookRead,
    this.listPeopleCategory,
    this.awards,
    this.images,
    this.videoLinks,
    this.articleLinks,
    this.similarProfile,
    this.relatedCompanies,
  });

  factory DetailsModel.fromJson(Map<String, dynamic> json) {
    return DetailsModel(
      personId: json['personId'],
      categoryId: json['categoryId'],
      categoryName: json['categoryName'],
      name: json['name'],
      website: json['website'],
      photoUrl: json['photoUrl'],
      email: json['email'],
      phone: json['phone'],
      about: json['about'],
      overview: json['overview'],
      earlyLife: json['earlyLife'],
      companyDetails: json['companyDetails'],
      visionAndStrategy: json['visionAndStrategy'],
      futureOutlook: json['futureOutlook'],
      inspiration: json['inspiration'],
      listQuotes:
          (json['listQuotes'] as List<dynamic>?)?.map((e) => Quote.fromJson(e as Map<String, dynamic>)).toList(),
      listMilestones: (json['listMilestones'] as List<dynamic>?)
          ?.map((e) => Milestone.fromJson(e as Map<String, dynamic>))
          .toList(),
      listPeopleAboutCompanies: (json['listPeopleAboutCompanies'] as List<dynamic>?)
          ?.map((e) => PeopleAboutCompany.fromJson(e as Map<String, dynamic>))
          .toList(),
      listSocialMedias: (json['listSocialMedias'] as List<dynamic>?)
          ?.map((e) => SocialMedia.fromJson(e as Map<String, dynamic>))
          .toList(),
      listModelReferences: (json['listModelReferences'] as List<dynamic>?)
          ?.map((e) => ModelReference.fromJson(e as Map<String, dynamic>))
          .toList(),
      listModelBookRead: (json['listModelBookRead'] as List<dynamic>?)
          ?.map((e) => BookRead.fromJson(e as Map<String, dynamic>))
          .toList(),
      listPeopleCategory: (json['listPeopleCategory'] as List<dynamic>?)
          ?.map((e) => PeopleCategory.fromJson(e as Map<String, dynamic>))
          .toList(),
      awards: (json['awards'] as List<dynamic>?)?.map((e) => Award.fromJson(e as Map<String, dynamic>)).toList(),
      images: (json['images'] as List<dynamic>?)?.map((e) => Image.fromJson(e as Map<String, dynamic>)).toList(),
      videoLinks: (json['videoLinks'] as List<dynamic>?)?.map((e) => e as String).toList(),
      articleLinks: (json['articleLinks'] as List<dynamic>?)?.map((e) => e as String).toList(),
      similarProfile: (json['similarProfile'] as List<dynamic>?)
          ?.map((e) => SimilarProfile.fromJson(e as Map<String, dynamic>))
          .toList(),
      relatedCompanies: (json['relatedCompanies'] as List<dynamic>?)
          ?.map((e) => RelatedCompany.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class Quote {
  final int? quoteId;
  final int? personId;
  final String? quote;
  final bool? isPremium;

  Quote({
    this.quoteId,
    this.personId,
    this.quote,
    this.isPremium,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      quoteId: json['quoteId'],
      personId: json['personId'],
      quote: json['quote'],
      isPremium: json['isPremium'],
    );
  }
}

class Milestone {
  final int? milestoneId;
  final int? personId;
  final String? title;
  final bool? isPremium;
  final String? description;
  final String? milestoneDate;

  Milestone({
    this.milestoneId,
    this.personId,
    this.title,
    this.isPremium,
    this.description,
    this.milestoneDate,
  });

  factory Milestone.fromJson(Map<String, dynamic> json) {
    return Milestone(
      milestoneId: json['milestoneId'],
      personId: json['personId'],
      title: json['title'],
      isPremium: json['isPremium'],
      description: json['description'],
      milestoneDate: json['milestoneDate'],
    );
  }
}

class PeopleAboutCompany {
  final int? peopleAboutCompanyId;
  final int? personId;
  final String? companyName;
  final bool? isPremium;
  final String? description;

  PeopleAboutCompany({
    this.peopleAboutCompanyId,
    this.personId,
    this.companyName,
    this.isPremium,
    this.description,
  });

  factory PeopleAboutCompany.fromJson(Map<String, dynamic> json) {
    return PeopleAboutCompany(
      peopleAboutCompanyId: json['peopleAboutCompanyId'],
      personId: json['personId'],
      companyName: json['companyName'],
      isPremium: json['isPremium'],
      description: json['description'],
    );
  }
}

class SocialMedia {
  final int? socialId;
  final String? socialType;
  final String? userId;
  final String? socialPlatform;
  final String? referenceId;
  final bool? isPremium;
  final String? profileUrl;

  SocialMedia({
    this.socialId,
    this.socialType,
    this.userId,
    this.socialPlatform,
    this.referenceId,
    this.isPremium,
    this.profileUrl,
  });

  factory SocialMedia.fromJson(Map<String, dynamic> json) {
    return SocialMedia(
      socialId: json['socialId'],
      socialType: json['socialType'],
      userId: json['userId'],
      socialPlatform: json['socialPlatform'],
      referenceId: json['referenceId'],
      isPremium: json['isPremium'],
      profileUrl: json['profileUrl'],
    );
  }
}

class ModelReference {
  final int? referenceId;
  final String? referenceType;
  final bool? isPremium;
  final String? referenceDescription;

  ModelReference({
    this.referenceId,
    this.referenceType,
    this.isPremium,
    this.referenceDescription,
  });

  factory ModelReference.fromJson(Map<String, dynamic> json) {
    return ModelReference(
      referenceId: json['referenceId'],
      referenceType: json['referenceType'],
      isPremium: json['isPremium'],
      referenceDescription: json['referenceDescription'],
    );
  }
}

class BookRead {
  final int? bookReadId;
  final String? bookName;
  final bool? isPremium;

  BookRead({
    this.bookReadId,
    this.bookName,
    this.isPremium,
  });

  factory BookRead.fromJson(Map<String, dynamic> json) {
    return BookRead(
      bookReadId: json['bookReadId'],
      bookName: json['bookName'],
      isPremium: json['isPremium'],
    );
  }
}

class PeopleCategory {
  final int? categoryId;
  final String? categoryName;

  PeopleCategory({
    this.categoryId,
    this.categoryName,
  });

  factory PeopleCategory.fromJson(Map<String, dynamic> json) {
    return PeopleCategory(
      categoryId: json['categoryId'],
      categoryName: json['categoryName'],
    );
  }
}

class Award {
  final int? awardId;
  final String? awardName;
  final String? description;
  final bool? isPremium;

  Award({
    this.awardId,
    this.awardName,
    this.description,
    this.isPremium,
  });

  factory Award.fromJson(Map<String, dynamic> json) {
    return Award(
      awardId: json['awardId'],
      awardName: json['awardName'],
      description: json['description'],
      isPremium: json['isPremium'],
    );
  }
}

class Image {
  final int? mediaId;
  final String? mediaType;
  final String? attribute;
  final String? fileName;
  final String? filePath;
  final int? referenceId;
  final int? uploadedBy;
  final DateTime? uploadDate;
  final DateTime? modifiedDate;
  final int? modifiedBy;
  final bool? isPremium;
  final String? description;
  final String? title;
  final bool? isActive;

  Image({
    this.mediaId,
    this.mediaType,
    this.attribute,
    this.fileName,
    this.filePath,
    this.referenceId,
    this.uploadedBy,
    this.uploadDate,
    this.modifiedDate,
    this.modifiedBy,
    this.isPremium,
    this.description,
    this.title,
    this.isActive,
  });

  factory Image.fromJson(Map<String, dynamic> json) {
    return Image(
      mediaId: json['mediaId'],
      mediaType: json['mediaType'],
      attribute: json['attribute'],
      fileName: json['fileName'],
      filePath: json['filePath'],
      referenceId: json['referenceId'],
      uploadedBy: json['uploadedBy'],
      uploadDate: DateTime.parse(json['uploadDate']),
      modifiedDate: json['modifiedDate'] != null ? DateTime.parse(json['modifiedDate']) : null,
      modifiedBy: json['modifiedBy'],
      isPremium: json['isPremium'],
      description: json['description'],
      title: json['title'],
      isActive: json['isActive'],
    );
  }
}

class SimilarProfile {
  final String? name;
  final int? personId;
  final String? company;
  final String? designation;

  SimilarProfile({
    this.name,
    this.personId,
    this.company,
    this.designation,
  });

  factory SimilarProfile.fromJson(Map<String, dynamic> json) {
    return SimilarProfile(
      name: json['name'],
      personId: json['personId'],
      company: json['company'],
      designation: json['designation'],
    );
  }
}

class RelatedCompany {
  final String? companyName;
  final int? peopleAboutCompanyId;
  final String? companyImage;

  RelatedCompany({
    this.companyName,
    this.peopleAboutCompanyId,
    this.companyImage,
  });

  factory RelatedCompany.fromJson(Map<String, dynamic> json) {
    return RelatedCompany(
      companyName: json['companyName'],
      peopleAboutCompanyId: json['peopleAboutCompanyId'],
      companyImage: json['companyImage'],
    );
  }
}
