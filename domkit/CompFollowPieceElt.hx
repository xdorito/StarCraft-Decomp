// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompFollowPieceElt extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompFollowPieceElt;

  static function __constructor__(_: domkit.CompFollowPieceElt) {
    // closure : <none>@23497
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.FollowPieceElt@12647(args.array(0), args.array(1), args.array(2), parent);
    } == null) {
    } else {
      // closure : <none>@23498
    }
    // __constructor__@3837
    __constructor__(this, "follow-piece-elt", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.FollowPieceElt@12647(args.array(0), args.array(1), args.array(2), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$FollowPieceElt;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

