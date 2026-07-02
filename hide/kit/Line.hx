// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Line extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, _: <none>) {
    this.decorationsLeft = null;
    this.full = false;
    this.multiline = false;
    // __constructor__@13463
    __constructor__(this, parent, id);
  }
}

class hide.kit.Line extends hide.kit.Element {
  var label: <none>;
  var multiline: Bool;
  var full: Bool;
  var decorationsLeft: hl.types.ArrayObj;
  var labelElement: h2d.Object;
  var multilineElement: h2d.Object;

  static function __constructor__(parent: hide.kit.Line, id: hide.kit.Element, _: <none>) {
    this.decorationsLeft = null;
    this.full = false;
    this.multiline = false;
    // __constructor__@13463
    __constructor__(this, parent, id);
  }

  function get_nativeContent(): h2d.Object {
    if (this.multilineElement != null) {
      return this.multilineElement;
    }
    return this.native;
  }

  function makeSelf() {
    if (!this.full) {
      // create@31060
      this.labelElement = create("kit-label");
      if (this.decorationsLeft != null) {
        while (this.decorationsLeft.length > 0) {
          if (this.decorationsLeft.length <= 0) {
            var deco = null;
          }
          deco = this.decorationsLeft.array[0];
          0++;
          // make@13421
          deco.make(false);
          // addChild@31062
          addChild(this.labelElement, deco.native);
          // addClass@31061
          addClass(deco.native, "deco-left");
        }
        // create@31060
        // addChild@31062
        addChild(this.labelElement, create("kit-push"));
      }
      if (this.label != null) {
        if (this.label.length > 0) {
          var span = null;
          // addChild@31062
          addChild(this.labelElement, span);
        }
      }
      if (!this.multiline) {
        // stealChildLabel@13441
        this.stealChildLabel(this.labelElement);
      }
    }
    var me = null;
    // setupPropLine@13439
    setupPropLine(this, this.labelElement, me, false, null);
    this.multilineElement = me;
  }

  function addDecorationLeft(_: hide.kit.Element) {
    if (this.decorationsLeft == null) {
      // alloc_array@333
      // <none>@334
      this.decorationsLeft = <none>(alloc_array([missing expr], 0));
    }
    // push@64
    element.parent = this;
    element.root = this.root;
  }
}

