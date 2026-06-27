class Quote {
  final String text;
  final String author;

  const Quote({
    required this.text,
    required this.author,
  });

  /// Factory constructor to create a Quote from JSON if needed in the future.
  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: json['text'] as String,
      author: json['author'] as String,
    );
  }

  /// Converts a Quote instance into a Map.
  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'author': author,
    };
  }
}
