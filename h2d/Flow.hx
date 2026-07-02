// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class h2d.Flow>

class h2d.$Flow extends hl.Class {
  var PADDING_IGNORE_PARENT: Int;

  dynamic function __constructor__(_: h2d.Object) {
    if (this.onBeforeReflow == null) {
      // closure : onBeforeReflow@8353
      this.onBeforeReflow = this.onBeforeReflow;
    }
    if (this.onAfterReflow == null) {
      // closure : onAfterReflow@8354
      this.onAfterReflow = this.onAfterReflow;
    }
    this.realMinHeight = -1;
    this.realMinWidth = -1;
    this.realMaxHeight = -1;
    this.realMaxWidth = -1;
    this.constraintHeight = -1;
    this.constraintWidth = -1;
    this.contentHeight = 0;
    this.contentWidth = 0;
    this.calculatedHeight = 0;
    this.calculatedWidth = 0;
    // alloc_array@333
    // <none>@334
    this.properties = <none>(alloc_array([missing expr], 0));
    this.scrollPosY = 0;
    this.scrollWheelSpeed = 30;
    this.fillHeight = false;
    this.fillWidth = false;
    this.reverse = false;
    this.multiline = false;
    this.isInline = true;
    this.layout = [unknown enum variant];
    this.borderBottom = 0;
    this.borderTop = 0;
    this.borderRight = 0;
    this.borderLeft = 0;
    this.verticalSpacing = 0;
    this.horizontalSpacing = 0;
    this.paddingBottom = 0;
    this.paddingTop = 0;
    this.paddingRight = 0;
    this.paddingLeft = 0;
    this.overflow = [unknown enum variant];
    this.needReflow = true;
    this.tmpBounds = new h2d.col.Bounds@598();
    // __constructor__@3146
    __constructor__(this, parent);
  }
}

class h2d.$FlowProperties extends hl.Class {

  dynamic function __constructor__(_: h2d.Object) {
    this.lineBreak = false;
    this.calculatedHeight = 0;
    this.calculatedWidth = 0;
    this.offsetY = 0;
    this.offsetX = 0;
    this.isAbsolute = false;
    this.paddingBottom = 0;
    this.paddingRight = 0;
    this.paddingTop = 0;
    this.paddingLeft = 0;
    this.elt = elt;
  }
}

class h2d.FlowProperties {
  var elt: h2d.Object;
  var paddingLeft: Int;
  var paddingTop: Int;
  var paddingRight: Int;
  var paddingBottom: Int;
  var isAbsolute: Bool;
  var horizontalAlign: other;
  var verticalAlign: other;
  var offsetX: Int;
  var offsetY: Int;
  var minWidth: other;
  var minHeight: other;
  var calculatedWidth: Int;
  var calculatedHeight: Int;
  var isBreak: Bool;
  var lineBreak: Bool;
  var calcPadding: Float;
  var autoSizeWidth: other;
  var autoSizeHeight: other;

  static function __constructor__(elt: h2d.FlowProperties, _: h2d.Object) {
    this.lineBreak = false;
    this.calculatedHeight = 0;
    this.calculatedWidth = 0;
    this.offsetY = 0;
    this.offsetX = 0;
    this.isAbsolute = false;
    this.paddingBottom = 0;
    this.paddingRight = 0;
    this.paddingTop = 0;
    this.paddingLeft = 0;
    this.elt = elt;
  }

  function align(horizontal: other, _: other) {
    this.verticalAlign = vertical;
    this.horizontalAlign = horizontal;
  }

  function set_isAbsolute(_: Bool): Bool {
    if (a) {
      this.elt.<field23>(-1, -1);
      this.isBreak = false;
    }
    this.isAbsolute = a;
    return a;
  }

  function set_autoSize(_: other): other {
    this.autoSizeWidth = s;
    this.autoSizeHeight = s;
    return s;
  }
}

static function <none>(e: h2d.Flow, _: hxd.Event) {
  var cursorY = reg1.relY - e.scrollBarCursor.minHeight * 0.5;
  cursorY = 0;
  // get_scrollInnerHeight@8310
  // set_scrollPosY@8302
}

static function <none>(e: other, _: hxd.Event) {
  switch (reg1.kind.constructorIndex) {
    case 0:
      e.0(reg1);
    case 1:
      // stopCapture@3188
      e.1.stopCapture();
  }
  reg1.propagate = false;
}

static function <none>(e: other, _: hxd.Event) {
  // getScene@3101
  var scene = e.1.getScene();
  if (scene == null) {
    return;
  }
  // closure capture
  <construct0>().0 = e.0;
  // closure capture
  <construct0>().1 = scene;
  // closure : <none>@18118
  // startCapture@3759
  e.1.scrollBar.interactive.startCapture((e: other, _: hxd.Event) -> {
    switch (reg1.kind.constructorIndex) {
      case 0:
        e.0(reg1);
      case 1:
        // stopCapture@3188
        e.1.stopCapture();
    }
    reg1.propagate = false;
  }, null, null);
  e.0(reg1);
}

