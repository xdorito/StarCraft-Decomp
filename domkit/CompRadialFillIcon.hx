// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompRadialFillIcon extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompRadialFillIcon;

  static function __constructor__(_: domkit.CompRadialFillIcon) {
    // closure : <none>@26189
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.RadialFillIcon@2242(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@26190
    }
    // __constructor__@3837
    __constructor__(this, "radial-fill-icon", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.RadialFillIcon@2242(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompIcon.inst);
    this.classValue = ui.comp.$RadialFillIcon;
    this.parser = domkit.$CompIcon.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@26191
    if ((o: ui.comp.RadialFillIcon, v: Bool) -> {
      // set_invert@14088
    } == null) {
    } else {
      // closure : <none>@26192
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

