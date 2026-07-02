// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompMaterialItem extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompMaterialItem;

  static function __constructor__(_: domkit.CompMaterialItem) {
    // closure : <none>@24654
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.MaterialItem@16375(args.array(0), parent);
    } == null) {
    } else {
      // closure : <none>@24655
    }
    // __constructor__@3837
    __constructor__(this, "material-item", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.MaterialItem@16375(args.array(0), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$MaterialItem;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

