// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompItemSceneViewer extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompItemSceneViewer;

  static function __constructor__(_: domkit.CompItemSceneViewer) {
    // closure : <none>@24376
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemSceneViewer@2915(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@24377
    }
    // __constructor__@3837
    __constructor__(this, "item-scene-viewer", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.ItemSceneViewer@2915(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$ItemSceneViewer;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseFloat@8586
    if (this.parser.parseFloat == null) {
    } else {
      // closure : <none>@18411
    }
    // closure : <none>@24378
    if ((o: ui.comp.ItemSceneViewer, v: Float) -> {
      // set_zoom@15674
    } == null) {
    } else {
      // closure : <none>@24379
    }
    if (null == null) {
    } else {
      // closure : <none>@18414
    }
    // addHandler@3834
  }
}

