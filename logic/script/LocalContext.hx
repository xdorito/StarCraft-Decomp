// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.script.LocalContext {
  var building: ent.Building;
  var dialog: ui.win.DialogContext;
  var targetShip: ent.Ship;
  var elevatorConfig: other;

  static function __constructor__(b: logic.script.LocalContext, _: ent.Building) {
    // alloc_array@333
    // <none>@334
    // alloc_array@333
    // <none>@334
    this.elevatorConfig = {disabled: <none>(alloc_array([missing expr], 0)), hidden: <none>(alloc_array([missing expr], 0))};
    this.building = b;
  }
}

