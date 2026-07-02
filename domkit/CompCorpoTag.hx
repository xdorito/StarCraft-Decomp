// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompCorpoTag extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompCorpoTag;

  static function __constructor__(_: domkit.CompCorpoTag) {
    // closure : <none>@21414
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CorpoTag@11794(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@21415
    }
    // __constructor__@3837
    __constructor__(this, "corpo-tag", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.CorpoTag@11794(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$CorpoTag;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

