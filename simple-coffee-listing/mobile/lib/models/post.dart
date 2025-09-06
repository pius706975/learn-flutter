class Post {
  int? id;
  String? name;
  String? image;
  String? price;
  double? rating;
  int? votes;
  bool? popular;
  bool? available;

  Post({
    this.id,
    this.name,
    this.image,
    this.price,
    this.rating,
    this.votes,
    this.popular,
    this.available,
  });

  Post.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    image = json['image'];
    price = json['price'];
    
    if (json['rating'] != null) {
      if (json['rating'] is int) {
        rating = (json['rating'] as int).toDouble();
      } else if (json['rating'] is double) {
        rating = json['rating'];
      } else if (json['rating'] is String) {
        rating = double.tryParse(json['rating']);
      }
    }

    votes = json['votes'];
    popular = json['popular'];
    available = json['available'];
  }
}
