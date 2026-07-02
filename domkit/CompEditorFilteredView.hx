// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompEditorFilteredView extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompEditorFilteredView;

  static function __constructor__(_: domkit.CompEditorFilteredView) {
    // closure : <none>@22807
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.EditorFilteredView@2933(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22808
    }
    // __constructor__@3837
    __constructor__(this, "editor-filtered-view", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.EditorFilteredView@2933(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompFilteredView.inst);
    this.classValue = ui.win.editor.comp.$EditorFilteredView;
    this.parser = domkit.$CompFilteredView.inst.parser;
  }
}

