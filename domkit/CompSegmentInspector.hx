// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompSegmentInspector extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompSegmentInspector;

  static function __constructor__(_: domkit.CompSegmentInspector) {
    // closure : <none>@26748
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SegmentInspector@11771(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@26749
    }
    // __constructor__@3837
    __constructor__(this, "segment-inspector", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.galaxy.SegmentInspector@11771(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.menu.galaxy.$SegmentInspector;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

