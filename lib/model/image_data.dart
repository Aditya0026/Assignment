class ImageData {
  final String title;
  final String url;
  final String description;
  final int width;
  final int height;

  ImageData({
    required this.title,
    required this.url,
    required this.description,
    required this.width,
    required this.height,
  });

  factory ImageData.fromJson(Map<String, dynamic> json) {
    return ImageData(
      title: json["author"] ?? "",
      url: json["url"] ?? "",
      description: json["description"] ?? "",
      width: json["width"] ?? "",
      height: json["height"] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "author": title,
      "url": url,
      "description": description,
      "width": width,
      "height": height,
    };
  }
}
