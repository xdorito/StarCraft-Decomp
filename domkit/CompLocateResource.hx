// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompLocateResource extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompLocateResource;

  static function __constructor__(_: domkit.CompLocateResource) {
    // closure : <none>@24487
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLocateResource cannot be constructed")
    } == null) {
    } else {
      // closure : <none>@24488
    }
    // __constructor__@3837
    __constructor__(this, "locate-resource", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      // thrown@23
      throw thrown("CompLocateResource cannot be constructed")
    }.<none>, domkit.$CompWindow.inst);
    this.classValue = ui.win.elt.$LocateResource;
    this.parser = domkit.$CompWindow.inst.parser;
  }
}

