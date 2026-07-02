// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ResGroup_generationHelper {

  static function get(obj: other): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["groups"] != null) {
      obj["__value"] = Groups(obj["groups"]);
      return Groups(obj["groups"]);
    }
    if (obj["overrides"] != null) {
      obj["__value"] = Overrides(obj["overrides"]);
      return Overrides(obj["overrides"]);
    }
    return null;
  }
}

