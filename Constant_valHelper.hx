// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class Constant_valHelper {

  static function get(obj: other): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["float"] != null) {
      obj["__value"] = Float(obj["float"]);
      return Float(obj["float"]);
    }
    if (obj["range"] != null) {
      obj["__value"] = Range(obj["range"]);
      return Range(obj["range"]);
    }
    if (obj["color"] != null) {
      obj["__value"] = Color(obj["color"]);
      return Color(obj["color"]);
    }
    if (obj["group"] != null) {
      obj["__value"] = Group(obj["group"]);
      return Group(obj["group"]);
    }
    if (obj["floats"] != null) {
      obj["__value"] = Floats(obj["floats"]);
      return Floats(obj["floats"]);
    }
    if (obj["curve"] != null) {
      obj["__value"] = Curve(obj["curve"]);
      return Curve(obj["curve"]);
    }
    if (obj["int"] != null) {
      obj["__value"] = Int(obj["int"]);
      return Int(obj["int"]);
    }
    if (obj["list"] != null) {
      obj["__value"] = List(obj["list"]);
      return List(obj["list"]);
    }
    if (obj["file"] != null) {
      obj["__value"] = File(obj["file"]);
      return File(obj["file"]);
    }
    if (obj["files"] != null) {
      obj["__value"] = Files(obj["files"]);
      return Files(obj["files"]);
    }
    if (obj["colors"] != null) {
      obj["__value"] = Colors(obj["colors"]);
      return Colors(obj["colors"]);
    }
    if (obj["ident"] != null) {
      obj["__value"] = Ident(obj["ident"]);
      return Ident(obj["ident"]);
    }
    if (obj["gradient"] != null) {
      obj["__value"] = Gradient(obj["gradient"]);
      return Gradient(obj["gradient"]);
    }
    if (obj["ints"] != null) {
      obj["__value"] = Ints(obj["ints"]);
      return Ints(obj["ints"]);
    }
    return null;
  }
}

