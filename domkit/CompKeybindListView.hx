// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompKeybindListView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompKeybindListView;

  static function __constructor__(_: domkit.CompKeybindListView) {
    // closure : <none>@24418
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.KeybindListView@16131(parent);
    } == null) {
    } else {
      // closure : <none>@24419
    }
    // __constructor__@3837
    __constructor__(this, "keybind-list-view", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.menu.KeybindListView@16131(parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.menu.$KeybindListView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

