import 'package:flutter/material.dart';

class OrderDetailsModel {
  int? _id;
  int? _productId;
  int? _orderId;
  double? _price;
  ProductDetails? _productDetails;
  List<Variation>? _variation;
  double? _discountOnProduct;
  String? _discountType;
  int? _quantity;
  double? _taxAmount;
  String? _createdAt;
  String? _updatedAt;
  String? _variant;
  String? _colorCode;
  String? _variantImage;
  bool? _isVatInclude;
  Map<String, dynamic>? _formattedVariation;
  String? _sellerName;


  OrderDetailsModel(
      {int? id,
        int? productId,
        int? orderId,
        double? price,
        ProductDetails? productDetails,
        List<Variation>? variation,
        double? discountOnProduct,
        String? discountType,
        int? quantity,
        double? taxAmount,
        String? createdAt,
        String? updatedAt,
        String? variant,
        String? colorCode,
        String? variantImage,
        bool? isVatInclude,
        Map<String, dynamic>? formattedVariation,
      }) {
    _id = id;
    _productId = productId;
    _orderId = orderId;
    _price = price;
    _productDetails = productDetails;
    _variation = variation;
    _discountOnProduct = discountOnProduct;
    _discountType = discountType;
    _quantity = quantity;
    _taxAmount = taxAmount;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _variant = variant;
    _colorCode = colorCode;
    _variantImage = variantImage;
    _isVatInclude = isVatInclude;
    _formattedVariation = formattedVariation;
  }

  int? get id => _id;
  int? get productId => _productId;
  int? get orderId => _orderId;
  double? get price => _price;
  ProductDetails? get productDetails => _productDetails;
  List<Variation>? get variation => _variation;
  double? get discountOnProduct => _discountOnProduct;
  String? get discountType => _discountType;
  int? get quantity => _quantity;
  double? get taxAmount => _taxAmount;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  String? get variant => _variant;
  String? get colorCode => _colorCode;
  String? get variantImage => _variantImage;
  bool? get isVatInclude => _isVatInclude;
  Map<String, dynamic>? get modifiedVariation => _formattedVariation;
  String? get sellerName => _sellerName;

  String? get resolvedImage {
    if (_variantImage != null && _variantImage!.trim().isNotEmpty && _variantImage != 'null') {
      return _variantImage!.trim();
    }
    if (_productDetails?.image?.isNotEmpty ?? false) {
      return _productDetails!.image!.first;
    }
    return null;
  }

  OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    _id = json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '');
    _productId = json['product_id'] is int ? json['product_id'] : int.tryParse(json['product_id']?.toString() ?? '');
    _orderId = json['order_id'] is int ? json['order_id'] : int.tryParse(json['order_id']?.toString() ?? '');
    _price = double.tryParse(json['price']?.toString() ?? '') ?? 0.0;
    if (json['product_details'] != null && json['product_details'] is Map) {
      try {
        _productDetails = ProductDetails.fromJson(Map<String, dynamic>.from(json['product_details']));
      } catch (e) {
        debugPrint('Error parsing product_details: $e');
      }
    }
    if (json['variation'] != null && json['variation'] is List) {
      _variation = [];
      for (var v in json['variation']) {
        if (v != null && v is Map) {
          try {
            _variation!.add(Variation.fromJson(Map<String, dynamic>.from(v)));
          } catch (e) {
            debugPrint('Error parsing variation: $e');
          }
        }
      }
    }
    _discountOnProduct = double.tryParse(json['discount_on_product']?.toString() ?? '') ?? 0.0;
    _discountType = json['discount_type']?.toString();
    _quantity = int.tryParse(json['quantity']?.toString() ?? '') ?? 1;
    _taxAmount = double.tryParse(json['tax_amount']?.toString() ?? '') ?? 0.0;
    _createdAt = json['created_at']?.toString();
    _updatedAt = json['updated_at']?.toString();
    _variant = json['variant']?.toString();
    _colorCode = json['color_code']?.toString();
    _variantImage = json['variant_image']?.toString();
    _isVatInclude = '${json['vat_status']}' == 'included';
    if (json['formatted_variation'] is Map) {
      _formattedVariation = Map<String, dynamic>.from(json['formatted_variation']);
    }
    _sellerName = json['seller_name']?.toString() ?? json['product_details']?['seller_name']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = _id;
    data['product_id'] = _productId;
    data['seller_name'] = _sellerName;
    data['order_id'] = _orderId;
    data['price'] = _price;
    if (_productDetails != null) {
      data['product_details'] = _productDetails!.toJson();
    }
    if (_variation != null) {
      data['variation'] = _variation!.map((v) => v.toJson()).toList();
    }
    data['discount_on_product'] = _discountOnProduct;
    data['discount_type'] = _discountType;
    data['quantity'] = _quantity;
    data['tax_amount'] = _taxAmount;
    data['created_at'] = _createdAt;
    data['updated_at'] = _updatedAt;
    data['variant'] = _variant;
    data['color_code'] = _colorCode;
    data['variant_image'] = _variantImage;
    data['included'] = _isVatInclude;
    data['formatted_variation'] = _formattedVariation;
    return data;
  }
}

class ProductDetails {
  int? _id;
  String? _name;
  String? _description;
  List<String>? _image;
  double? _price;
  List<Variations>? _variations;
  double? _tax;
  String? _availableTimeStarts;
  String? _availableTimeEnds;
  int? _status;
  String? _createdAt;
  String? _updatedAt;
  List<String>? _attributes;
  List<CategoryIds>? _categoryIds;
  List<ChoiceOptions>? _choiceOptions;
  double? _discount;
  String? _discountType;
  String? _taxType;

  ProductDetails(
      {int? id,
        String? name,
        String? description,
        List<String>? image,
        double? price,
        List<Variations>? variations,
        double? tax,
        String? availableTimeStarts,
        String? availableTimeEnds,
        int? status,
        String? createdAt,
        String? updatedAt,
        List<String>? attributes,
        List<CategoryIds>? categoryIds,
        List<ChoiceOptions>? choiceOptions,
        double? discount,
        String? discountType,
        String? taxType}) {
    _id = id;
    _name = name;
    _description = description;
    _image = image;
    _price = price;
    _variations = variations;
    _tax = tax;
    _availableTimeStarts = availableTimeStarts;
    _availableTimeEnds = availableTimeEnds;
    _status = status;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _attributes = attributes;
    _categoryIds = categoryIds;
    _choiceOptions = choiceOptions;
    _discount = discount;
    _discountType = discountType;
    _taxType = taxType;
  }

  int? get id => _id;
  String? get name => _name;
  String? get description => _description;
  List<String>? get image => _image;
  double? get price => _price;
  List<Variations>? get variations => _variations;
  double? get tax => _tax;
  String? get availableTimeStarts => _availableTimeStarts;
  String? get availableTimeEnds => _availableTimeEnds;
  int? get status => _status;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  List<String>? get attributes => _attributes;
  List<CategoryIds>? get categoryIds => _categoryIds;
  List<ChoiceOptions>? get choiceOptions => _choiceOptions;
  double? get discount => _discount;
  String? get discountType => _discountType;
  String? get taxType => _taxType;

  ProductDetails.fromJson(Map<String, dynamic> json) {
    _id = json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '');
    _name = json['name']?.toString();
    _description = json['description']?.toString();
    if (json['image'] != null && json['image'] is List) {
      _image = List<String>.from(json['image'].map((e) => e.toString()));
    } else {
      _image = [];
    }

    _price = double.tryParse(json['price']?.toString() ?? '') ?? 0.0;
    if (json['variations'] != null && json['variations'] is List) {
      _variations = [];
      for (var v in json['variations']) {
        if (v != null && v is Map) {
          try {
            _variations!.add(Variations.fromJson(Map<String, dynamic>.from(v)));
          } catch (e) {
            debugPrint('Error parsing variations: $e');
          }
        }
      }
    }
    _tax = double.tryParse(json['tax']?.toString() ?? '') ?? 0.0;
    _availableTimeStarts = json['available_time_starts']?.toString();
    _availableTimeEnds = json['available_time_ends']?.toString();
    _status = json['status'] is int ? json['status'] : int.tryParse(json['status']?.toString() ?? '');
    _createdAt = json['created_at']?.toString();
    _updatedAt = json['updated_at']?.toString();
    if (json['attributes'] != null && json['attributes'] is List) {
      _attributes = List<String>.from(json['attributes'].map((e) => e.toString()));
    } else {
      _attributes = [];
    }
    if (json['category_ids'] != null && json['category_ids'] is List) {
      _categoryIds = [];
      for (var v in json['category_ids']) {
        if (v != null && v is Map) {
          try {
            _categoryIds!.add(CategoryIds.fromJson(Map<String, dynamic>.from(v)));
          } catch (e) {
            debugPrint('Error parsing category_ids: $e');
          }
        }
      }
    }
    if (json['choice_options'] != null && json['choice_options'] is List) {
      _choiceOptions = [];
      for (var v in json['choice_options']) {
        if (v != null && v is Map) {
          try {
            _choiceOptions!.add(ChoiceOptions.fromJson(Map<String, dynamic>.from(v)));
          } catch (e) {
            debugPrint('Error parsing choice_options: $e');
          }
        }
      }
    }
    _discount = double.tryParse(json['discount']?.toString() ?? '') ?? 0.0;
    _discountType = json['discount_type']?.toString();
    _taxType = json['tax_type']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = _id;
    data['name'] = _name;
    data['description'] = _description;
    data['image'] = _image;
    data['price'] = _price;
    if (_variations != null) {
      data['variations'] = _variations!.map((v) => v.toJson()).toList();
    }
    data['tax'] = _tax;
    data['available_time_starts'] = _availableTimeStarts;
    data['available_time_ends'] = _availableTimeEnds;
    data['status'] = _status;
    data['created_at'] = _createdAt;
    data['updated_at'] = _updatedAt;
    data['attributes'] = _attributes;
    if (_categoryIds != null) {
      data['category_ids'] = _categoryIds!.map((v) => v.toJson()).toList();
    }
    if (_choiceOptions != null) {
      data['choice_options'] =
          _choiceOptions!.map((v) => v.toJson()).toList();
    }
    data['discount'] = _discount;
    data['discount_type'] = _discountType;
    data['tax_type'] = _taxType;
    return data;
  }
}

class Variations {
  String? _type;
  double? _price;

  Variations({String? type, double? price}) {
    _type = type;
    _price = price;
  }

  String? get type => _type;
  double? get price => _price;

  Variations.fromJson(Map<String, dynamic> json) {
    _type = json['type']?.toString();
    _price = double.tryParse(json['price']?.toString() ?? '') ?? 0.0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = _type;
    data['price'] = _price;
    return data;
  }
}

class CategoryIds {
  String? _id;
  int? _position;

  CategoryIds({String? id, int? position}) {
    _id = id;
    _position = position;
  }

  String? get id => _id;
  int? get position => _position;

  CategoryIds.fromJson(Map<String, dynamic> json) {
    _id = json['id']?.toString();
    _position = json['position'] is int ? json['position'] : int.tryParse(json['position']?.toString() ?? '');
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = _id;
    data['position'] = _position;
    return data;
  }
}

class ChoiceOptions {
  String? _name;
  String? _title;
  List<String>? _options;

  ChoiceOptions({String? name, String? title, List<String>? options}) {
    _name = name;
    _title = title;
    _options = options;
  }

  String? get name => _name;
  String? get title => _title;
  List<String>? get options => _options;

  ChoiceOptions.fromJson(Map<String, dynamic> json) {
    _name = json['name']?.toString();
    _title = json['title']?.toString();
    if (json['options'] != null && json['options'] is List) {
      _options = List<String>.from(json['options'].map((e) => e.toString()));
    } else {
      _options = [];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = _name;
    data['title'] = _title;
    data['options'] = _options;
    return data;
  }
}

class Variation {
  String? _type;
  double? _price;

  Variation({String? type, double? price}) {
    _type = type;
    _price = price;
  }

  String? get type => _type;
  double? get price => _price;

  Variation.fromJson(Map<String, dynamic> json) {
    _type = json['type']?.toString();
    try {
      if (json.values.isNotEmpty) {
        _type = json.values.first?.toString();
      }
    } catch (error) {
      _type = json['type']?.toString();
      debugPrint('variation error --> $error');
    }
    _price = double.tryParse(json['price']?.toString() ?? '') ?? 0.0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['type'] = _type;
    data['price'] = _price;
    return data;
  }
}
