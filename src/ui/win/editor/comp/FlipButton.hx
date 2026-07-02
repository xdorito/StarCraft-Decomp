// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.comp.$FlipButton extends hl.Class {
  var ref: domkit.CompFlipButton;

  dynamic function __constructor__(parent: Int, _: h2d.Object) {
    this.axisIndex = axisIndex;
    // __constructor__@10295
    __constructor__(this, null, null, null, parent);
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flip-button", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flip-button", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "content"});
    this.content = tmp.obj;
    this.g = new h2d.Graphics@1092(this.content);
  }
}

class ui.win.editor.comp.FlipButton extends ui.comp.Button {
  var axisIndex: Int;
  var g: h2d.Graphics;
  var flipped: Bool;
  var content: h2d.Flow;
  static var ref: domkit.CompFlipButton;

  static function __constructor__(axisIndex: ui.win.editor.comp.FlipButton, parent: Int, _: h2d.Object) {
    this.axisIndex = axisIndex;
    // __constructor__@10295
    __constructor__(this, null, null, null, parent);
    this.content = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("flip-button", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("flip-button", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "content"});
    this.content = tmp.obj;
    this.g = new h2d.Graphics@1092(this.content);
  }

  function redrawIcon(arrows: hl.types.ArrayObj, _: hl.types.ArrayObj) {
    this.g.tileWrap();
    var size = 44;
    var w = size >> 1;
    // beginFill@11089
    this.g.beginFill(0, 0);
    // drawRect@11096
    drawRect(this.g, 0, 0, size, size);
    // endFill@11094
    this.g.endFill();
    var c.x = w;
    var c.y = w;
    var color = if (this.enable) {
      16645091;
    } else {
      7667712;
    };
    switch (this.axisIndex) {
      default:
        // alloc_array@333
        // <none>@334
        var linePts = <none>(alloc_array([missing expr], 0));
      case 0:
        if (corners.length <= 0) {
        }
        if (corners.length <= 1) {
        }
        if (corners.length <= 2) {
        }
        if (corners.length <= 3) {
        }
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = new h2d.col.PointImpl@447(corners.array[0].x + corners.array[1].x * 0.5, corners.array[0].y + corners.array[1].y * 0.5);
        alloc_array([missing expr], 2)[1] = new h2d.col.PointImpl@447(corners.array[2].x + corners.array[3].x * 0.5, corners.array[2].y + corners.array[3].y * 0.5);
        // <none>@334
        linePts = <none>(alloc_array([missing expr], 2));
      case 1:
        if (corners.length <= 0) {
        }
        if (corners.length <= 3) {
        }
        if (corners.length <= 1) {
        }
        if (corners.length <= 2) {
        }
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = new h2d.col.PointImpl@447(corners.array[0].x + corners.array[3].x * 0.5, corners.array[0].y + corners.array[3].y * 0.5);
        alloc_array([missing expr], 2)[1] = new h2d.col.PointImpl@447(corners.array[1].x + corners.array[2].x * 0.5, corners.array[1].y + corners.array[2].y * 0.5);
        // <none>@334
        linePts = <none>(alloc_array([missing expr], 2));
      case 2:
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = new h2d.col.PointImpl@447(-0.7 * w, 0);
        alloc_array([missing expr], 2)[1] = new h2d.col.PointImpl@447(0.7 * w, 0);
        // <none>@334
        linePts = <none>(alloc_array([missing expr], 2));
    }
    switch (this.axisIndex) {
      default:
        // alloc_array@333
        // <none>@334
        arrows = <none>(alloc_array([missing expr], 0));
      case 0:
        // slice@67
        arrows = arrows.slice(0, 6);
      case 1:
        // slice@67
        arrows = arrows.slice(6, null);
      case 2:
        // alloc_array@333
        alloc_array([missing expr], 6)[0] = new h2d.col.PointImpl@447(-0.3 * w, -0.2 * w);
        alloc_array([missing expr], 6)[1] = new h2d.col.PointImpl@447(0, -0.6 * w);
        alloc_array([missing expr], 6)[2] = new h2d.col.PointImpl@447(0.3 * w, -0.2 * w);
        alloc_array([missing expr], 6)[3] = new h2d.col.PointImpl@447(-0.3 * w, 0.2 * w);
        alloc_array([missing expr], 6)[4] = new h2d.col.PointImpl@447(0, 0.6 * w);
        alloc_array([missing expr], 6)[5] = new h2d.col.PointImpl@447(0.3 * w, 0.2 * w);
        // <none>@334
        arrows = <none>(alloc_array([missing expr], 6));
    }
    if (linePts.length <= 0) {
    }
    if (linePts.length <= 1) {
    }
    // lineStyle@11092
    reg3.g.lineStyle(1, color, null);
    // math_sqrt@15808
    // math_sqrt@15808
    while ([no condition]) {
      if (true) {
        // flush@11088
        this.g.flush();
        // addVertex@11106
        addVertex(this.g, c.x + linePts.array[0].x + linePts.array[1].x - linePts.array[0].x * 1 / math_sqrt(0) * 0, c.y + linePts.array[0].y + linePts.array[1].y - linePts.array[0].y * 1 / math_sqrt(0) * 0, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + linePts.array[0].x + linePts.array[1].x - linePts.array[0].x * 1 / math_sqrt(0) * 0 * this.g.ma + c.y + linePts.array[0].y + linePts.array[1].y - linePts.array[0].y * 1 / math_sqrt(0) * 0 * this.g.mc + this.g.mx, c.x + linePts.array[0].x + linePts.array[1].x - linePts.array[0].x * 1 / math_sqrt(0) * 0 * this.g.mb + c.y + linePts.array[0].y + linePts.array[1].y - linePts.array[0].y * 1 / math_sqrt(0) * 0 * this.g.md + this.g.my);
      }
      if (true) {
      }
      if (true) {
        // addVertex@11106
        addVertex(this.g, c.x + linePts.array[0].x + linePts.array[1].x - linePts.array[0].x * 1 / math_sqrt(0) * math_sqrt(linePts.array[1].x - linePts.array[0].x * linePts.array[1].x - linePts.array[0].x + linePts.array[1].y - linePts.array[0].y * linePts.array[1].y - linePts.array[0].y), c.y + linePts.array[0].y + linePts.array[1].y - linePts.array[0].y * 1 / math_sqrt(0) * math_sqrt(linePts.array[1].x - linePts.array[0].x * linePts.array[1].x - linePts.array[0].x + linePts.array[1].y - linePts.array[0].y * linePts.array[1].y - linePts.array[0].y), this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + linePts.array[0].x + linePts.array[1].x - linePts.array[0].x * 1 / math_sqrt(0) * math_sqrt(linePts.array[1].x - linePts.array[0].x * linePts.array[1].x - linePts.array[0].x + linePts.array[1].y - linePts.array[0].y * linePts.array[1].y - linePts.array[0].y) * this.g.ma + c.y + linePts.array[0].y + linePts.array[1].y - linePts.array[0].y * 1 / math_sqrt(0) * math_sqrt(linePts.array[1].x - linePts.array[0].x * linePts.array[1].x - linePts.array[0].x + linePts.array[1].y - linePts.array[0].y * linePts.array[1].y - linePts.array[0].y) * this.g.mc + this.g.mx, c.x + linePts.array[0].x + linePts.array[1].x - linePts.array[0].x * 1 / math_sqrt(0) * math_sqrt(linePts.array[1].x - linePts.array[0].x * linePts.array[1].x - linePts.array[0].x + linePts.array[1].y - linePts.array[0].y * linePts.array[1].y - linePts.array[0].y) * this.g.mb + c.y + linePts.array[0].y + linePts.array[1].y - linePts.array[0].y * 1 / math_sqrt(0) * math_sqrt(linePts.array[1].x - linePts.array[0].x * linePts.array[1].x - linePts.array[0].x + linePts.array[1].y - linePts.array[0].y * linePts.array[1].y - linePts.array[0].y) * this.g.md + this.g.my);
      }
    }
    // lineStyle@11092
    this.g.lineStyle(1, reg18, null);
    if (!this.flipped) {
      // beginFill@11089
      this.g.beginFill(reg24, null);
    }
    if (arrows.length <= 0) {
    }
    if (arrows.length <= 0) {
    }
    // flush@11088
    this.g.flush();
    // addVertex@11106
    addVertex(this.g, c.x + arrows.array[0].x, c.y + arrows.array[0].y, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + arrows.array[0].x * this.g.ma + c.y + arrows.array[0].y * this.g.mc + this.g.mx, c.x + arrows.array[0].x * this.g.mb + c.y + arrows.array[0].y * this.g.md + this.g.my);
    if (arrows.length <= 1) {
    }
    if (arrows.length <= 1) {
    }
    // addVertex@11106
    addVertex(this.g, c.x + arrows.array[1].x, c.y + arrows.array[1].y, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + arrows.array[1].x * this.g.ma + c.y + arrows.array[1].y * this.g.mc + this.g.mx, c.x + arrows.array[1].x * this.g.mb + c.y + arrows.array[1].y * this.g.md + this.g.my);
    if (arrows.length <= 2) {
    }
    if (arrows.length <= 2) {
    }
    // addVertex@11106
    addVertex(this.g, c.x + arrows.array[2].x, c.y + arrows.array[2].y, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + arrows.array[2].x * this.g.ma + c.y + arrows.array[2].y * this.g.mc + this.g.mx, c.x + arrows.array[2].x * this.g.mb + c.y + arrows.array[2].y * this.g.md + this.g.my);
    if (arrows.length <= 0) {
    }
    if (arrows.length <= 0) {
    }
    // addVertex@11106
    addVertex(this.g, c.x + arrows.array[0].x, c.y + arrows.array[0].y, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + arrows.array[0].x * this.g.ma + c.y + arrows.array[0].y * this.g.mc + this.g.mx, c.x + arrows.array[0].x * this.g.mb + c.y + arrows.array[0].y * this.g.md + this.g.my);
    // endFill@11094
    this.g.endFill();
    if (this.flipped) {
      // beginFill@11089
      this.g.beginFill(reg82, null);
    }
    if (arrows.length <= 3) {
    }
    if (arrows.length <= 3) {
    }
    // flush@11088
    this.g.flush();
    // addVertex@11106
    addVertex(this.g, c.x + arrows.array[3].x, c.y + arrows.array[3].y, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + arrows.array[3].x * this.g.ma + c.y + arrows.array[3].y * this.g.mc + this.g.mx, c.x + arrows.array[3].x * this.g.mb + c.y + arrows.array[3].y * this.g.md + this.g.my);
    if (arrows.length <= 4) {
    }
    if (arrows.length <= 4) {
    }
    // addVertex@11106
    addVertex(this.g, c.x + arrows.array[4].x, c.y + arrows.array[4].y, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + arrows.array[4].x * this.g.ma + c.y + arrows.array[4].y * this.g.mc + this.g.mx, c.x + arrows.array[4].x * this.g.mb + c.y + arrows.array[4].y * this.g.md + this.g.my);
    if (arrows.length <= 5) {
    }
    if (arrows.length <= 5) {
    }
    // addVertex@11106
    addVertex(this.g, c.x + arrows.array[5].x, c.y + arrows.array[5].y, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + arrows.array[5].x * this.g.ma + c.y + arrows.array[5].y * this.g.mc + this.g.mx, c.x + arrows.array[5].x * this.g.mb + c.y + arrows.array[5].y * this.g.md + this.g.my);
    if (arrows.length <= 3) {
    }
    if (arrows.length <= 3) {
    }
    // addVertex@11106
    addVertex(this.g, c.x + arrows.array[3].x, c.y + arrows.array[3].y, this.g.curR, this.g.curG, this.g.curB, this.g.curA, c.x + arrows.array[3].x * this.g.ma + c.y + arrows.array[3].y * this.g.mc + this.g.mx, c.x + arrows.array[3].x * this.g.mb + c.y + arrows.array[3].y * this.g.md + this.g.my);
    // endFill@11094
    this.g.endFill();
    // set_needReflow@8298
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.editor.comp.FlipButton {
  return new ui.win.editor.comp.FlipButton@15097(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

