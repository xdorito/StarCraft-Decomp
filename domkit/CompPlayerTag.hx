// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompPlayerTag extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompPlayerTag;

  static function __constructor__(_: domkit.CompPlayerTag) {
    // closure : <none>@25972
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.PlayerTag@11793(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@25973
    }
    // __constructor__@3837
    __constructor__(this, "player-tag", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.PlayerTag@11793(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$PlayerTag;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

