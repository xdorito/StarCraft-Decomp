// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompScene extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompScene;

  static function __constructor__(_: domkit.CompScene) {
    // closure : <none>@26696
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Scene@2917(parent);
    } == null) {
    } else {
      // closure : <none>@26697
    }
    // __constructor__@3837
    __constructor__(this, "scene", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Scene@2917(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Scene;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseColor@8578
    if (this.parser.parseColor == null) {
    } else {
      // closure : <none>@20517
    }
    // closure : <none>@26698
    if ((o: ui.comp.Scene, v: other) -> {
      // set_skyColor@15687
    } == null) {
    } else {
      // closure : <none>@26699
    }
    if (null == null) {
    } else {
      // closure : <none>@18440
    }
    // addHandler@3834
  }
}

