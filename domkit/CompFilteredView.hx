// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFilteredView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFilteredView;

  static function __constructor__(_: domkit.CompFilteredView) {
    // closure : <none>@22291
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FilteredView@2929(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22292
    }
    // __constructor__@3837
    __constructor__(this, "filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FilteredView@2929(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$FilteredView;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@22293
    if ((o: ui.comp.FilteredView, v: Bool) -> {
      // set_showCategories@15482
    } == null) {
    } else {
      // closure : <none>@22294
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

