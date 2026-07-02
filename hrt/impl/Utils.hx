// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.impl.Utils {

  static function copyTextureData(val: Dynamic): Dynamic {
    // typeof@15985
    if (typeof(val) == [unknown enum variant]) {
      // doParse@16689
      return new haxe.format.JsonParser@10669(null).doParse();
    }
    return val;
  }

  static function getTextureFromValue(val: Dynamic, wrap: other): h3d.mat.Texture {
    if (wrap == null) {
    }
    // isOfType@387
    if (isOfType(val, $String)) {
      // load@11797
      // toTexture@11785
      var t = hxd.res.$Loader.currentInstance.load(val).toTexture();
      // set_wrap@2624
      return t;
    }
    // typeof@15985
    if (typeof(val) == [unknown enum variant]) {
      val = val;
      if (val.type != null) {
        // isOfType@387
        if (isOfType(val.type, $String)) {
          if (val.type == "gradient") {
            // getGradientData@23894
            var gradData = getGradientData(val);
            if (gradData != null) {
              // textureFromData@25716
              t = textureFromData(gradData, null);
              // set_wrap@2624
              return t;
            }
          }
        }
      }
    }
    return null;
  }

  static function getGradientData(value: Dynamic): other {
    // getTextureType@31205
    if (getTextureType(value) == "gradient") {
      var gradientData = value["data"];
      if (gradientData.interpolation != null) {
      }
      gradientData.interpolation = "Linear";
      if (gradientData.colorMode != null) {
      }
      gradientData.colorMode = 0;
      return gradientData;
    }
    return null;
  }

  static function getTextureType(value: Dynamic): <none> {
    if (value != null) {
      // isOfType@387
    }
    if (isOfType(value, $String)) {
      return "path";
    }
    // typeof@15985
    if (typeof(value) == [unknown enum variant]) {
      if (value["type"] != null) {
        // isOfType@387
        if (isOfType(value["type"], $String)) {
          if (value["type"] == "gradient") {
            return "gradient";
          }
          return null;
        }
      }
    }
    return null;
  }
}

