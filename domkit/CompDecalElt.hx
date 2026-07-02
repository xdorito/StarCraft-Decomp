// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompDecalElt extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompDecalElt;

  static function __constructor__(_: domkit.CompDecalElt) {
    // closure : <none>@22354
    if ((args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.DecalElt@12676(args.array(0), args.array(1), parent);
    } == null) {
    } else {
      // closure : <none>@22355
    }
    // __constructor__@3837
    __constructor__(this, "decal-elt", (args: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.editor.comp.DecalElt@12676(args.array(0), args.array(1), parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.editor.comp.$DecalElt;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

