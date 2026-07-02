// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class Text_valueHelper {

  static function get(obj: other): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["text"] != null) {
      obj["__value"] = Text(obj["text"]);
      return Text(obj["text"]);
    }
    if (obj["group"] != null) {
      obj["__value"] = Group(obj["group"]);
      return Group(obj["group"]);
    }
    if (obj["list"] != null) {
      obj["__value"] = List(obj["list"]);
      return List(obj["list"]);
    }
    return null;
  }
}

