// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSpaceLocation extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSpaceLocation;

  static function __constructor__(_: domkit.CompSpaceLocation) {
    // closure : <none>@27243
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SpaceLocation@19346(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@27244
    }
    // __constructor__@3837
    __constructor__(this, "space-location", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.SpaceLocation@19346(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$SpaceLocation;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

