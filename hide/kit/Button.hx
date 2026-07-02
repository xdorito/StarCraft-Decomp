// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Button extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, label: <none>, _: <none>) {
    if (this.onClick == null) {
      // closure : onClick@24778
      this.onClick = this.onClick;
    }
    this.noUndo = false;
    this.quiet = false;
    this.huge = false;
    this.big = false;
    this.medium = false;
    this.highlight = false;
    // __constructor__@13463
    __constructor__(this, parent, id);
    this.label = label;
  }
}

class hide.kit.Button extends hide.kit.Element {
  var label: <none>;
  var highlight: Bool;
  var image: <none>;
  var medium: Bool;
  var big: Bool;
  var huge: Bool;
  var quiet: Bool;
  var noUndo: Bool;
  var button: h2d.Object;

  dynamic function onClick() {}

  static function __constructor__(parent: hide.kit.Button, id: hide.kit.Element, label: <none>, _: <none>) {
    if (this.onClick == null) {
      // closure : onClick@24778
      this.onClick = this.onClick;
    }
    this.noUndo = false;
    this.quiet = false;
    this.huge = false;
    this.big = false;
    this.medium = false;
    this.highlight = false;
    // __constructor__@13463
    __constructor__(this, parent, id);
    this.label = label;
  }

  function set_highlight(_: Bool): Bool {
    this.highlight = v;
    // syncHightlight@24782
    this.syncHightlight();
    return v;
  }

  function broadcastClick() {
    if (this.parent != null) {
      // closure : onClickChange@24780
      this.parent.<field14>({callback: this.onClickChange, isTemporaryEdit: false, recordUndo: !this.noUndo});
    }
  }

  function onClickChange() {
    // closure : <none>@31086
    this.root.doTry(this.<none>);
    // getIdPath@13422
    var idPath = this.getIdPath();
    while (this.root.editedPrefabsProperties.length > 0) {
      if (this.root.editedPrefabsProperties.length <= 0) {
        var childProperties = null;
      }
      childProperties = this.root.editedPrefabsProperties.array[0];
      0++;
      // getElementByPath@13465
      var childElement = childProperties.getElementByPath(idPath);
      // check@14
      if (hide.kit.$Button.check(childElement)) {
        var childButton = childElement;
      }
      childButton = null;
      if (childButton != null) {
        // closure capture
        <construct0>().0 = childProperties;
        // closure capture
        <construct0>().1 = childButton;
        // closure : <none>@31087
        childProperties.doTry((_: other) -> {
          reg0.1.onClick();
          if (reg0.0.prefab != null) {
            reg0.0.prefab._parent(null);
          }
        });
      }
    }
  }

  function makeSelf() {
    // setupPropLine@13439
    setupPropLine(this, null, this.button, null, null);
  }

  function syncHightlight() {}
}

static function <none>(_: hide.kit.Button) {
  reg0.onClick();
  if (reg0.root.prefab != null) {
    reg0.root.prefab._parent(null);
  }
}

static function <none>(_: other) {
  reg0.1.onClick();
  if (reg0.0.prefab != null) {
    reg0.0.prefab._parent(null);
  }
}

