// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompTabs extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompTabs;

  static function __constructor__(_: domkit.CompTabs) {
    // closure : <none>@27404
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Tabs@2926(parent);
    } == null) {
    } else {
      // closure : <none>@27405
    }
    // __constructor__@3837
    __constructor__(this, "tabs", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.comp.Tabs@2926(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.comp.$Tabs;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

