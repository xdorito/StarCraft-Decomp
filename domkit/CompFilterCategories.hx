// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFilterCategories extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFilterCategories;

  static function __constructor__(_: domkit.CompFilterCategories) {
    // closure : <none>@23278
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FilterCategories@2931(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@23279
    }
    // __constructor__@3837
    __constructor__(this, "filter-categories", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.FilterCategories@2931(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$FilterCategories;
    this.parser = domkit.$CompElement.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@23280
    if ((o: ui.comp.FilterCategories, v: Bool) -> {
      // set_right@15540
    } == null) {
    } else {
      // closure : <none>@23281
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

