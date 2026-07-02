// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.TraceUtils {
  static var ESCAPE_SEQUENCE_PREFIX: <none>;
  static var FOREGROUND_CODE: <none>;
  static var BACKGROUND_CODE: <none>;
  static var BOLD_CODE: <none>;
  static var COLOR_CODE: hl.types.ArrayObj;

  static function warning(s: Dynamic): <none> {
    // string@388
    // color@28515
    return color(string(s), [unknown enum variant], null, true);
  }

  static function info(s: Dynamic): <none> {
    // string@388
    // color@28515
    return color(string(s), [unknown enum variant], null, null);
  }

  static function color(s: <none>, textColor: other, bgColor: other, bold: other): <none> {
    return s;
  }

  static function bad(s: Dynamic): <none> {
    // string@388
    // color@28515
    return color(string(s), [unknown enum variant], null, true);
  }
}

