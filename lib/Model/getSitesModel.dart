 

import 'dart:convert';

GetSites getSitesFromJson(String str) => GetSites.fromJson(json.decode(str));

String getSitesToJson(GetSites data) => json.encode(data.toJson());

class GetSites {
    bool status;
    String message;
    List<Datum> data;

    GetSites({
        required this.status,
        required this.message,
        required this.data,
    });

    factory GetSites.fromJson(Map<String, dynamic> json) => GetSites(
        status: json["status"],
        message: json["message"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class Datum {
    int id;
    int userId;
    String siteName;
    String description;
    String price;
    int isPaid;
    String locationAddress;
    String latitude;
    String longitude;
    int categoryId;
    List<String> subCategories;
    List<String> amenities;
    String? videoTitle;
    String? youtubeLink;
    String? phone;
    String? email;
    String? website;
    List<String>? directionInstructions;
    int isAdminApproved;
    DateTime createdAt;
    DateTime updatedAt;
    List<Media> media;
    Category category;
    String mapIcon;
    CatColor catColor;

    Datum({
        required this.id,
        required this.userId,
        required this.siteName,
        required this.description,
        required this.price,
        required this.isPaid,
        required this.locationAddress,
        required this.latitude,
        required this.longitude,
        required this.categoryId,
        required this.subCategories,
        required this.amenities,
        required this.videoTitle,
        required this.youtubeLink,
        required this.phone,
        required this.email,
        required this.website,
        required this.directionInstructions,
        required this.isAdminApproved,
        required this.createdAt,
        required this.updatedAt,
        required this.media,
        required this.category,
        required this.mapIcon,
        required this.catColor,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        userId: json["user_id"],
        siteName: json["site_name"],
        description: json["description"],
        price: json["price"],
        isPaid: json["is_paid"],
        locationAddress: json["location_address"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        categoryId: json["category_id"],
        subCategories: List<String>.from(json["sub_categories"].map((x) => x)),
        amenities: List<String>.from(json["amenities"].map((x) => x)),
        videoTitle: json["video_title"],
        youtubeLink: json["youtube_link"],
        phone: json["phone"],
        email: json["email"],
        website: json["website"],
        directionInstructions: json["direction_instructions"] == null ? [] : List<String>.from(json["direction_instructions"]!.map((x) => x)),
        isAdminApproved: json["is_admin_approved"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        media: List<Media>.from(json["media"].map((x) => Media.fromJson(x))),
        category: Category.fromJson(json["category"]),
        mapIcon: json["map_icon"],
        catColor: catColorValues.map[json["cat_color"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "site_name": siteName,
        "description": description,
        "price": price,
        "is_paid": isPaid,
        "location_address": locationAddress,
        "latitude": latitude,
        "longitude": longitude,
        "category_id": categoryId,
        "sub_categories": List<dynamic>.from(subCategories.map((x) => x)),
        "amenities": List<dynamic>.from(amenities.map((x) => x)),
        "video_title": videoTitle,
        "youtube_link": youtubeLink,
        "phone": phone,
        "email": email,
        "website": website,
        "direction_instructions": directionInstructions == null ? [] : List<dynamic>.from(directionInstructions!.map((x) => x)),
        "is_admin_approved": isAdminApproved,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "media": List<dynamic>.from(media.map((x) => x.toJson())),
        "category": category.toJson(),
        "map_icon": mapIcon,
        "cat_color": catColorValues.reverse[catColor],
    };
}

enum CatColor {
    B97_B91,
    THE_4_D90_D4,
    THE_8_FD34_C
}

final catColorValues = EnumValues({
    "#B97B91\n\n": CatColor.B97_B91,
    "#4D90D4\n\n": CatColor.THE_4_D90_D4,
    "#8FD34C": CatColor.THE_8_FD34_C
});

class Category {
    int id;
    CatName catName;
    CatColor catColor;
    dynamic catIcon;

    Category({
        required this.id,
        required this.catName,
        required this.catColor,
        required this.catIcon,
    });

    factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json["id"],
        catName: catNameValues.map[json["cat_name"]]!,
        catColor: catColorValues.map[json["cat_color"]]!,
        catIcon: json["cat_icon"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "cat_name": catNameValues.reverse[catName],
        "cat_color": catColorValues.reverse[catColor],
        "cat_icon": catIcon,
    };
}

enum CatName {
    ATTRACTIONS,
    CAMP_PREFERENCE,
    PUBLIC_UTILITIES
}

final catNameValues = EnumValues({
    "ATTRACTIONS": CatName.ATTRACTIONS,
    "CAMP PREFERENCE": CatName.CAMP_PREFERENCE,
    "PUBLIC UTILITIES": CatName.PUBLIC_UTILITIES
});

class Media {
    int id;
    int siteId;
    String filePath;
    String fileName;
    FileType fileType;
    int fileSize;
    DateTime createdAt;
    DateTime updatedAt;

    Media({
        required this.id,
        required this.siteId,
        required this.filePath,
        required this.fileName,
        required this.fileType,
        required this.fileSize,
        required this.createdAt,
        required this.updatedAt,
    });

    factory Media.fromJson(Map<String, dynamic> json) => Media(
        id: json["id"],
        siteId: json["site_id"],
        filePath: json["file_path"],
        fileName: json["file_name"],
        fileType: fileTypeValues.map[json["file_type"]]!,
        fileSize: json["file_size"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "site_id": siteId,
        "file_path": filePath,
        "file_name": fileName,
        "file_type": fileTypeValues.reverse[fileType],
        "file_size": fileSize,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
    };
}

enum FileType {
    APPLICATION_OCTET_STREAM
}

final fileTypeValues = EnumValues({
    "application/octet-stream": FileType.APPLICATION_OCTET_STREAM
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}
