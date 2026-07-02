// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class Farm_enrichments_condHelper {

  static function get(obj: other): other {
    if (obj != null) {
      if (obj["__value"] != null) {
        return obj["__value"];
      }
    }
    if (obj["light"] != null) {
      obj["__value"] = Light(obj["light"]);
      return Light(obj["light"]);
    }
    if (obj["temperature"] != null) {
      obj["__value"] = Temperature(obj["temperature"]);
      return Temperature(obj["temperature"]);
    }
    if (obj["supplements"] != null) {
      obj["__value"] = Supplements(obj["supplements"]);
      return Supplements(obj["supplements"]);
    }
    if (obj["yesNeighborBioTag"] != null) {
      obj["__value"] = YesNeighborBioTag(obj["yesNeighborBioTag"]);
      return YesNeighborBioTag(obj["yesNeighborBioTag"]);
    }
    return null;
  }
}

