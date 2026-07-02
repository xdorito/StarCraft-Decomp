// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st._PlanetResourceManager.ResourceSummaryValue_Impl_ {

  static function setInDay(this: Int, b: Bool) {
    if (b) {
    }
  }

  static function _hx_new(): Int {
    return 0;
  }

  static function setInPOI(this: Int, poiIndex: Int, b: Bool) {
    if (0 <= poiIndex) {
    }
    if (8 <= poiIndex) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Resource summary invalid POI index " + poiIndex);
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Resource summary invalid POI index " + poiIndex, false, new dynobj@10325(), null, null);
      return;
    }
    if (b) {
    }
  }

  static function setCount(this: Int, c: Int) {
    if (0 <= c) {
    }
    if (c > 65535) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Resource summary invalid count " + c);
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Resource summary invalid count " + c, false, new dynobj@10325(), null, null);
      return;
    }
  }

  static function clearPOIs(this: Int) {}

  static function setInNight(this: Int, b: Bool) {
    if (b) {
    }
  }

  static function setOutsidePOI(this: Int, b: Bool) {
    if (b) {
    }
  }

  static function isInDay(this: Int): Bool {
    if (this && 131072 != 0) {
    }
    return false;
  }

  static function isInPOI(this: Int, poiIndex: other): Bool {
    if (poiIndex == null) {
      if (this && -16777216 != 0) {
      }
      return false;
    }
    if (poiIndex != null) {
    }
    if (0 <= poiIndex) {
    }
    if (poiIndex != null) {
      if (8 <= poiIndex) {
        if (poiIndex == null) {
        } else {
          // string@388
        }
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Resource summary invalid POI index " + string(poiIndex));
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Resource summary invalid POI index " + string(poiIndex), false, new dynobj@10325(), null, null);
        return false;
      }
    }
    if (this && 1 << 24 + poiIndex != 0) {
    }
    return false;
  }

  static function getCount(this: Int): Int {
    return this && 65535;
  }

  static function setBit(x: Int, i: Int, b: Bool): Int {
    if (b) {
      return x || 1 << i;
    }
    return x && 1 << i ^ -1;
  }

  static function isOutsidePOI(this: Int): Bool {
    if (this && 8388608 != 0) {
    }
    return false;
  }

  static function isInNight(this: Int): Bool {
    if (this && 65536 != 0) {
    }
    return false;
  }
}

