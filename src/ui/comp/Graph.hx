// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$Graph extends hl.Class {
  var ref: domkit.CompGraph;

  dynamic function __constructor__(parent: Float, _: h2d.Object) {
    this.changed = false;
    this.graphPadding = 3;
    this.color = 16711680;
    // alloc_array@333
    // <none>@334
    this.datas = <none>(alloc_array([missing expr], 0));
    this.timeRange = timeRange;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.comp.Graph extends ui.comp.DynElement {
  var datas: hl.types.ArrayObj;
  var color: Int;
  var timeRange: Float;
  var width: Float;
  var height: Float;
  var graphPadding: Int;
  var changed: Bool;
  var dataFlow: h2d.Flow;
  static var ref: domkit.CompGraph;

  static function __constructor__(timeRange: ui.comp.Graph, parent: Float, _: h2d.Object) {
    this.changed = false;
    this.graphPadding = 3;
    this.color = 16711680;
    // alloc_array@333
    // <none>@334
    this.datas = <none>(alloc_array([missing expr], 0));
    this.timeRange = timeRange;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // init@15471
    this.init();
    this.dataFlow = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("graph", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("graph", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "dataFlow"});
    this.dataFlow = tmp.obj;
  }

  function addData(data: Float, _: Float) {
    // push@64
    this.changed = true;
  }

  function clearData() {
    // alloc_array@333
    // <none>@334
    this.datas = <none>(alloc_array([missing expr], 0));
    this.changed = true;
  }

  function sync(_: h2d.RenderContext) {
    if (this.changed) {
      // redraw@24242
      this.redraw();
      this.changed = false;
    }
    // sync@8661
    this.sync(ctx);
  }

  function redraw() {
    // closure : <none>@24244
    if ((a: other, b: other) -> {
      return -1;
      return 1;
      return 0;
    } == null) {
    } else {
      // closure : <none>@24245
    }
    // sort@68
    this.datas.sort((a: other, b: other) -> {
      return -1;
      return 1;
      return 0;
    }.<none>);
    // removeChildren@8328
    this.dataFlow.removeChildren();
    if (1 > this.datas.length) {
      return;
    }
    var g = new h2d.Graphics@1092(this.dataFlow);
    // lineStyle@11092
    g.lineStyle(1, 4210752, 1);
    // flush@11088
    g.flush();
    // addVertex@11106
    addVertex(g, 0, 0, g.curR, g.curG, g.curB, g.curA, 0 * g.ma + 0 * g.mc + g.mx, 0 * g.mb + 0 * g.md + g.my);
    // addVertex@11106
    addVertex(g, this.width, 0, g.curR, g.curG, g.curB, g.curA, this.width * g.ma + 0 * g.mc + g.mx, this.width * g.mb + 0 * g.md + g.my);
    // addVertex@11106
    addVertex(g, this.width, this.height, g.curR, g.curG, g.curB, g.curA, this.width * g.ma + this.height * g.mc + g.mx, this.width * g.mb + this.height * g.md + g.my);
    // addVertex@11106
    addVertex(g, 0, this.height, g.curR, g.curG, g.curB, g.curA, 0 * g.ma + this.height * g.mc + g.mx, 0 * g.mb + this.height * g.md + g.my);
    // addVertex@11106
    addVertex(g, 0, 0, g.curR, g.curG, g.curB, g.curA, 0 * g.ma + 0 * g.mc + g.mx, 0 * g.mb + 0 * g.md + g.my);
    var dwidth = this.width - this.graphPadding * 2;
    var dheight = this.height - this.graphPadding * 2;
    while (this.datas.length > 0) {
      if (this.datas.length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(this.datas.array[0])) {
          continue;
        }
      }
    }
    var maxX = this.datas.array[0].ts;
    var minX = maxX - this.timeRange;
    var scaleX = dwidth / maxX - minX;
    while (this.datas.length > 0) {
      if (this.datas.length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(this.datas.array[0])) {
          continue;
        }
      }
    }
    var minY = 0;
    minY = this.datas.array[0].data;
    while (this.datas.length > 0) {
      if (this.datas.length <= 0) {
      }
      0++;
      if (null != null) {
        if (!null(this.datas.array[0])) {
          continue;
        }
      }
    }
    var maxY = 1;
    maxY = this.datas.array[0].data;
    var scaleY = dheight / maxY - minY;
    var last = if (this.datas.length <= 0) {
      null;
    } else {
      this.datas.array[0];
    };
    // lineStyle@11092
    g.lineStyle(2, this.color, 1);
    while (this.datas.length - 1 > 1) {
      var i = 1;
      i++;
      var x1 = last.ts - minX * scaleX + this.graphPadding;
      var y1 = this.height - last.data - minY * scaleY - this.graphPadding;
      if (this.datas.length <= i) {
      }
      var x2 = this.datas.array[i].ts - minX * scaleX + this.graphPadding;
      if (this.datas.length <= i) {
      }
      var y2 = this.height - this.datas.array[i].data - minY * scaleY - this.graphPadding;
      if (this.datas.length <= i) {
      }
      last = this.datas.array[i];
      if (0 <= x1) {
        if (dwidth > x1) {
          if (0 <= x2) {
          }
        }
      }
      continue;
      // flush@11088
      g.flush();
      // addVertex@11106
      addVertex(g, x1, y1, g.curR, g.curG, g.curB, g.curA, x1 * g.ma + y1 * g.mc + g.mx, x1 * g.mb + y1 * g.md + g.my);
      // addVertex@11106
      addVertex(g, x2, y2, g.curR, g.curG, g.curB, g.curA, x2 * g.ma + y2 * g.mc + g.mx, x2 * g.mb + y2 * g.md + g.my);
    }
  }
}

static function <none>(a: other, b: other): Int {
  return -1;
  return 1;
  return 0;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.Graph {
  return new ui.comp.Graph@15865(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Graph, v: Float) {
  o.width = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

static function <none>(o: ui.comp.Graph, v: Float) {
  o.height = v;
}

static function <none>(o: ui.comp.Graph, v: Int) {
  o.graphPadding = v;
}

static function <none>(_: Function, _: Dynamic, _: Dynamic) {
  reg0(reg1, reg2);
}

