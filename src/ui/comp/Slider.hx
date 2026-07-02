// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.Slider extends ui.comp.BaseElement {
  var s: h2d.Slider;
  var slide: h2d.ScaleGrid;
  var tiles: hl.types.ArrayObj;
  var dragging: Bool;
  var isOver: Bool;
  var gauge: h2d.ScaleGrid;
  var step: Float;
  var canEdit: Bool;
  var width: Int;
  var height: Int;
  var border: Int;
  var tilesBg: hl.types.ArrayObj;
  var tilesBar: hl.types.ArrayObj;
  static var ref: domkit.CompSlider;

  dynamic function onPress() {}

  dynamic function onChange() {}

  dynamic function onRelease() {}

  dynamic function onOut() {}

  dynamic function onOver() {}

  static function __constructor__(width: ui.comp.Slider, height: other, parent: other, _: h2d.Object) {
    if (width == null) {
    }
    if (height == null) {
    }
    if (this.onChange == null) {
      // closure : onChange@15641
      this.onChange = this.onChange;
    }
    if (this.onOver == null) {
      // closure : onOver@15642
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@15643
      this.onOut = this.onOut;
    }
    if (this.onPress == null) {
      // closure : onPress@15644
      this.onPress = this.onPress;
    }
    if (this.onRelease == null) {
      // closure : onRelease@15645
      this.onRelease = this.onRelease;
    }
    this.border = 6;
    this.height = 10;
    this.width = 50;
    this.canEdit = true;
    this.isOver = false;
    this.dragging = false;
    // __constructor__@8366
    __constructor__(reg7, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("slider", reg7, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("slider", null);
    }
    // set_layout@8287
    // loadCache@11798
    // toTile@7803
    // split@8479
    this.tilesBg = get_loader().loadCache("ui/comps/slider/sliderBG.png", hxd.res.$Image).toTile().split(2, true, null);
    // loadCache@11798
    // toTile@7803
    // split@8479
    this.tilesBar = get_loader().loadCache("ui/comps/slider/sliderBar.png", hxd.res.$Image).toTile().split(2, true, null);
    if (this.tilesBg.length <= 0) {
    }
    this.slide = new h2d.ScaleGrid@1091(this.tilesBg.array[0], 5, 2, null, null, reg7);
    this.slide.posChanged = true;
    this.slide.y = -10 / 2;
    if (this.tilesBar.length <= 0) {
    }
    this.gauge = new h2d.ScaleGrid@1091(this.tilesBar.array[0], 5, 2, null, null, this.slide);
    // closure : <none>@27055
    // closure : <none>@27056
    this.s = new h2d.Slider@2905(50, 10, reg7);
    this.tiles = this.tilesBar;
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var t = null;
      }
      t = this.tiles.array[0];
      0++;
    }
    if (this.tiles.length <= 0) {
    }
    // closure : <none>@27057
    // closure : <none>@27058
    // closure : <none>@27059
    // closure : <none>@27060
    // closure : <none>@27061
  }

  function set_canEdit(_: Bool): Bool {
    this.canEdit = v;
    this.s.cancelEvents = !v;
    return v;
  }

  function updateGaugeWidth() {
    // get_value@15639
    // get_minValue@15637
    // get_maxValue@15638
    // get_minValue@15637
    // set_width@11158
  }

  function set_width(_: Int): Int {
    this.width = v;
    // set_width@11158
    this.s.width = this.width + this.border * 2;
    // updateGaugeWidth@15632
    this.updateGaugeWidth();
    return v;
  }

  function set_height(_: Int): Int {
    this.height = v;
    this.slide.posChanged = true;
    this.slide.y = -this.height / 2;
    this.s.height = this.height;
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var t = null;
      }
      t = this.tiles.array[0];
      0++;
      t.dy = -t.height / 2 + this.height / 2;
    }
    this.s.posChanged = true;
    this.s.y = -this.height / 2;
    return v;
  }

  function set_minValue(_: Float): Float {
    // set_minValue@15646
    return this.s.set_minValue(v);
  }

  function set_maxValue(_: Float): Float {
    // set_maxValue@15647
    return this.s.set_maxValue(v);
  }

  function get_minValue(): Float {
    return this.s.minValue;
  }

  function get_maxValue(): Float {
    return this.s.maxValue;
  }

  function get_value(): Float {
    return this.s.value;
  }

  function set_value(_: Float): Float {
    // set_value@15648
    // updateGaugeWidth@15632
    this.updateGaugeWidth();
    return this.s.value;
  }
}

class ui.comp.$Slider extends hl.Class {
  var ref: domkit.CompSlider;

  dynamic function __constructor__(height: other, parent: other, _: h2d.Object) {
    if (width == null) {
    }
    if (height == null) {
    }
    if (this.onChange == null) {
      // closure : onChange@15641
      this.onChange = this.onChange;
    }
    if (this.onOver == null) {
      // closure : onOver@15642
      this.onOver = this.onOver;
    }
    if (this.onOut == null) {
      // closure : onOut@15643
      this.onOut = this.onOut;
    }
    if (this.onPress == null) {
      // closure : onPress@15644
      this.onPress = this.onPress;
    }
    if (this.onRelease == null) {
      // closure : onRelease@15645
      this.onRelease = this.onRelease;
    }
    this.border = 6;
    this.height = 10;
    this.width = 50;
    this.canEdit = true;
    this.isOver = false;
    this.dragging = false;
    // __constructor__@8366
    __constructor__(reg7, parent);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("slider", reg7, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("slider", null);
    }
    // set_layout@8287
    // loadCache@11798
    // toTile@7803
    // split@8479
    this.tilesBg = get_loader().loadCache("ui/comps/slider/sliderBG.png", hxd.res.$Image).toTile().split(2, true, null);
    // loadCache@11798
    // toTile@7803
    // split@8479
    this.tilesBar = get_loader().loadCache("ui/comps/slider/sliderBar.png", hxd.res.$Image).toTile().split(2, true, null);
    if (this.tilesBg.length <= 0) {
    }
    this.slide = new h2d.ScaleGrid@1091(this.tilesBg.array[0], 5, 2, null, null, reg7);
    this.slide.posChanged = true;
    this.slide.y = -10 / 2;
    if (this.tilesBar.length <= 0) {
    }
    this.gauge = new h2d.ScaleGrid@1091(this.tilesBar.array[0], 5, 2, null, null, this.slide);
    // closure : <none>@27055
    // closure : <none>@27056
    this.s = new h2d.Slider@2905(50, 10, reg7);
    this.tiles = this.tilesBar;
    while (this.tiles.length > 0) {
      if (this.tiles.length <= 0) {
        var t = null;
      }
      t = this.tiles.array[0];
      0++;
    }
    if (this.tiles.length <= 0) {
    }
    // closure : <none>@27057
    // closure : <none>@27058
    // closure : <none>@27059
    // closure : <none>@27060
    // closure : <none>@27061
  }
}

static function <none>(e: ui.comp.Slider, _: hxd.Event) {
  if (!e.canEdit) {
    return;
  }
  e.s.onOver(reg1);
  e.onOver();
}

static function <none>(e: ui.comp.Slider, _: hxd.Event) {
  e.s.onOut(reg1);
  e.onOut();
}

static function <none>(e: ui.comp.Slider, _: hxd.Event) {
  e.dragging = true;
  e.onPress();
}

static function <none>(e: ui.comp.Slider, _: hxd.Event) {
  e.dragging = false;
  if (!e.isOver) {
    if (e.tiles.length <= 0) {
    }
    e.s.cursorTile = e.tiles.array[0];
    if (e.tilesBg.length <= 0) {
    }
    e.slide.tile = e.tilesBg.array[0];
    if (e.tilesBar.length <= 0) {
    }
    e.gauge.tile = e.tilesBar.array[0];
  }
  e.onRelease();
}

static function <none>(e: ui.comp.Slider, _: hxd.Event) {
  e.isOver = true;
  if (e.tiles.length <= 1) {
  }
  e.s.cursorTile = e.tiles.array[1];
  if (e.tilesBg.length <= 1) {
  }
  e.slide.tile = e.tilesBg.array[1];
  if (e.tilesBar.length <= 1) {
  }
  e.gauge.tile = e.tilesBar.array[1];
}

static function <none>(e: ui.comp.Slider, _: hxd.Event) {
  e.isOver = false;
  if (!e.dragging) {
    if (e.tiles.length <= 0) {
    }
    e.s.cursorTile = e.tiles.array[0];
    if (e.tilesBg.length <= 0) {
    }
    e.slide.tile = e.tilesBg.array[0];
    if (e.tilesBar.length <= 0) {
    }
    e.gauge.tile = e.tilesBar.array[0];
  }
}

static function <none>(_: ui.comp.Slider) {
  // updateGaugeWidth@15632
  reg0.updateGaugeWidth();
  reg0.onChange();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Slider {
  return new ui.comp.Slider@2904(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Slider, v: Int) {
  // set_width@15633
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Slider, v: Int) {
  // set_height@15634
}

