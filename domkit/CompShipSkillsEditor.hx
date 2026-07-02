// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.CompShipSkillsEditor extends domkit.Component {
  var parser: lib.CssParser;
  static var inst: domkit.CompShipSkillsEditor;

  static function __constructor__(_: domkit.CompShipSkillsEditor) {
    // closure : <none>@26840
    if ((_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ShipSkillsEditor@2936(parent);
    } == null) {
    } else {
      // closure : <none>@26841
    }
    // __constructor__@3837
    __constructor__(this, "ship-skills-editor", (_: hl.types.ArrayDyn, parent: h2d.Object) -> {
      return new ui.win.ship.ShipSkillsEditor@2936(parent);
    }.<none>, domkit.$CompElement.inst);
    this.classValue = ui.win.ship.$ShipSkillsEditor;
    this.parser = domkit.$CompElement.inst.parser;
  }
}

