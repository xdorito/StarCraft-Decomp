// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.$Log extends hl.Class {

  dynamic function formatOutput(infos: other): <none> {
    // string@388
    var str = string(v);
    if (infos == null) {
      return str;
    }
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    var pstr = infos.fileName + ":" + infos.lineNumber;
    if (infos.customParams != null) {
      while (infos.customParams.get_length() > 0) {
        // get_length@552
        v = infos.customParams.array(0);
        0++;
        // string@388
        // __add__@21
        // __add__@21
        str = str + ", " + string(v);
      }
    }
    // __add__@21
    // __add__@21
    return pstr + ": " + str;
  }

  dynamic function trace(infos: other) {
    // formatOutput@14284
    var str = formatOutput(v, infos);
    // println@454
    println(str);
  }
}

class haxe.Log {

  static function formatOutput(v: Dynamic, infos: other): <none> {
    // string@388
    var str = string(v);
    if (infos == null) {
      return str;
    }
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    var pstr = infos.fileName + ":" + infos.lineNumber;
    if (infos.customParams != null) {
      while (infos.customParams.get_length() > 0) {
        // get_length@552
        v = infos.customParams.array(0);
        0++;
        // string@388
        // __add__@21
        // __add__@21
        str = str + ", " + string(v);
      }
    }
    // __add__@21
    // __add__@21
    return pstr + ": " + str;
  }

  static function trace(v: Dynamic, infos: other) {
    // formatOutput@14284
    var str = formatOutput(v, infos);
    // println@454
    println(str);
  }
}

