// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompProgressTime extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompProgressTime;

  static function __constructor__(_: domkit.CompProgressTime) {
    // closure : <none>@26124
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressTime@14946(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26125
    }
    // __constructor__@3837
    __constructor__(this, "progress-time", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ProgressTime@14946(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ProgressTime;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

