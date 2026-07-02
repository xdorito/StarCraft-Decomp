// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompStorage extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompStorage;

  static function __constructor__(_: domkit.CompStorage) {
    // closure : <none>@22297
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Storage@10498(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@22298
    }
    // __constructor__@3837
    __constructor__(this, "storage", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Storage@10498(args.array(0), parent);
    }.<none>, domkit.$CompItemFilteredView.inst);
    this.classValue = ui.comp.$Storage;
    this.parser = domkit.$CompItemFilteredView.inst.parser;
    // closure : parseBool@8582
    // closure : <none>@22299
    if ((o: ui.comp.Storage, v: Bool) -> {
      o.highlightChanges = v;
    } == null) {
    } else {
      // closure : <none>@22300
    }
    if (null == null) {
    } else {
      // closure : <none>@18418
    }
    // addHandler@3834
  }
}

