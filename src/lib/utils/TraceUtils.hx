// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class lib.utils.$TraceUtils extends hl.Class {
  var ESCAPE_SEQUENCE_PREFIX: <none>;
  var FOREGROUND_CODE: <none>;
  var BACKGROUND_CODE: <none>;
  var BOLD_CODE: <none>;
  var COLOR_CODE: hl.types.ArrayObj;

  dynamic function warning(): <none> {
    // string@388
    // color@28515
    return color(string(s), [unknown enum variant], null, true);
  }

  dynamic function info(): <none> {
    // string@388
    // color@28515
    return color(string(s), [unknown enum variant], null, null);
  }

  dynamic function color(textColor: other, bgColor: other, bold: other): <none> {
    return s;
  }

  dynamic function bad(): <none> {
    // string@388
    // color@28515
    return color(string(s), [unknown enum variant], null, true);
  }
}

