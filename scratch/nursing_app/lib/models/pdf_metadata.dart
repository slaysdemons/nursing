class PdfMetadata {
  final String id;
  final String title;
  final String assetPath;
  final int estimatedSize;
  final bool isDownloaded;
  final DateTime? downloadDate;
  final int? actualSize;

  PdfMetadata({
    required this.id,
    required this.title,
    required this.assetPath,
    required this.estimatedSize,
    this.isDownloaded = false,
    this.downloadDate,
    this.actualSize,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'assetPath': assetPath,
      'estimatedSize': estimatedSize,
      'isDownloaded': isDownloaded,
      'downloadDate': downloadDate?.toIso8601String(),
      'actualSize': actualSize,
    };
  }

  factory PdfMetadata.fromJson(Map<String, dynamic> json) {
    return PdfMetadata(
      id: json['id'],
      title: json['title'],
      assetPath: json['assetPath'],
      estimatedSize: json['estimatedSize'],
      isDownloaded: json['isDownloaded'] ?? false,
      downloadDate: json['downloadDate'] != null
          ? DateTime.parse(json['downloadDate'])
          : null,
      actualSize: json['actualSize'],
    );
  }

  PdfMetadata copyWith({
    String? id,
    String? title,
    String? assetPath,
    int? estimatedSize,
    bool? isDownloaded,
    DateTime? downloadDate,
    int? actualSize,
  }) {
    return PdfMetadata(
      id: id ?? this.id,
      title: title ?? this.title,
      assetPath: assetPath ?? this.assetPath,
      estimatedSize: estimatedSize ?? this.estimatedSize,
      isDownloaded: isDownloaded ?? this.isDownloaded,
      downloadDate: downloadDate ?? this.downloadDate,
      actualSize: actualSize ?? this.actualSize,
    );
  }

  String get sizeFormatted {
    final size = actualSize ?? estimatedSize;
    if (size < 1024 * 1024) {
      return '${(size / 1024).toStringAsFixed(1)} KB';
    } else {
      return '${(size / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
  }
}
