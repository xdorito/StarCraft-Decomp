// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ResGroup_generation_overrides_genHelper {

  static function get(obj: other): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["res"] != null) {
      // resolve@551
      obj["__value"] = Res($Data.resource.resolve(obj["res"], null, null));
      return Res($Data.resource.resolve(obj["res"], null, null));
    }
    if (obj["group"] != null) {
      // resolve@551
      obj["__value"] = Group($Data.resGroup.resolve(obj["group"], null, null));
      return Group($Data.resGroup.resolve(obj["group"], null, null));
    }
    return null;
  }
}

