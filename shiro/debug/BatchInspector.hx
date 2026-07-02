// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.debug.$BatchHeader extends hl.Class {
  var ref: domkit.CompBatchHeader;

  dynamic function __constructor__(parent: shiro.debug.BatchInspector, _: h2d.Object) {
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = inspector;
    // closure : <none>@18986
    this.flowKind.onClick = (_: other) -> {
      // clickSortMode@12283
      reg0.1.clickSortMode(reg0.0);
    };
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = inspector;
    // closure : <none>@18987
    this.flowName.onClick = (_: other) -> {
      // clickSortMode@12283
      reg0.1.clickSortMode(reg0.0);
    };
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = inspector;
    // closure : <none>@18988
    this.flowInstanceCount.onClick = (_: other) -> {
      // clickSortMode@12283
      reg0.1.clickSortMode(reg0.0);
    };
  }
}

class shiro.debug.$BatchInspectorWindow extends hl.Class {
  var ref: domkit.CompBatchInspectorWindow;

  dynamic function __constructor__(parent: shiro.debug.BatchInspector, _: h2d.Object) {
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
    this.posChanged = true;
    this.x = 200;
    this.posChanged = true;
    this.y = 200;
  }
}

class shiro.debug.$BatchInspectorComp extends hl.Class {
  var ref: domkit.CompBatchInspectorComp;

  dynamic function __constructor__(parent: shiro.debug.BatchInspector, _: h2d.Object) {
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$BatchLine extends hl.Class {
  var ref: domkit.CompBatchLine;

  dynamic function __constructor__(parent: h3d.scene.MeshBatch, _: h2d.Object) {
    this.batch = batch;
    // __constructor__@12288
    __constructor__(this, parent);
  }
}

class shiro.debug.$BatchInspector extends hl.Class {
  var CSS: hxd.res.Resource;

  dynamic function __constructor__(s2d: h3d.scene.Object, style: h2d.Object, _: h2d.domkit.Style) {
    this.filter = "";
    this.sortOrder = -1;
    this.sortMode = [unknown enum variant];
    this.secperUpdates = 0.1;
    this.lastUpdate = 0;
    this.paused = false;
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.listLines = <none>(alloc_array([missing expr], 0));
    this.listLength = 20;
    this.listScroll = 0;
    this.style = style;
    this.s3d = s3d;
    this.s2d = s2d;
    this.rootComp = new shiro.debug.BatchInspectorComp@2373(reg14, s2d);
    // addObject@12397
    this.style.addObject(this.rootComp);
    var i = 0;
    while (this.listLength > i) {
      i++;
      // push@64
    }
    // set_enableInteractive@8338
    // closure : <none>@41269
    this.rootComp.mainWindow.list.interactive.onWheel = this.<none>;
    // set_enableInteractive@8338
    // closure capture
    <construct0>().0 = s2d;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41270
    this.rootComp.mainWindow.scrollbox.interactive.onPush = (e: other, _: hxd.Event) -> {
      // closure : <none>@41271
      // startCapture@3759
      e.1.rootComp.mainWindow.scrollbox.interactive.startCapture((e: other, _: hxd.Event) -> {
        reg1.propagate = false;
        if (reg1.kind == [unknown enum variant]) {
          // stopCapture@3760
          e.1.rootComp.mainWindow.scrollbox.interactive.stopCapture();
          return;
        }
        // getScene@3101
        var s2d1 = e.0.getScene();
        // get_mouseY@3178
        e.1.rootComp.mainWindow.scrollbar.matB();
        var relY1 = s2d1.get_mouseY() - e.1.rootComp.mainWindow.scrollbar.absY;
        // get_innerHeight@8309
        // get_innerHeight@8309
        if (1 > e.1.batches.length - e.1.listLength) {
        }
        // math_round@16697
        e.1.listScroll = math_round(relY1 / e.1.rootComp.mainWindow.scrollbar.get_innerHeight() - e.1.rootComp.mainWindow.scrollbox.get_innerHeight() * e.1.batches.length - e.1.listLength);
      }, null, null);
      reg1.propagate = false;
    };
  }
}

class shiro.debug.BatchInspector {
  var style: h2d.domkit.Style;
  var s3d: h3d.scene.Object;
  var s2d: h2d.Object;
  var listScroll: Int;
  var listLength: Int;
  var listLines: hl.types.ArrayObj;
  var batches: hl.types.ArrayObj;
  var rootComp: shiro.debug.BatchInspectorComp;
  var paused: Bool;
  var lastUpdate: Float;
  var secperUpdates: Float;
  var sortMode: other;
  var sortOrder: Int;
  var filter: <none>;
  static var CSS: hxd.res.Resource;

  static function __constructor__(s3d: shiro.debug.BatchInspector, s2d: h3d.scene.Object, style: h2d.Object, _: h2d.domkit.Style) {
    this.filter = "";
    this.sortOrder = -1;
    this.sortMode = [unknown enum variant];
    this.secperUpdates = 0.1;
    this.lastUpdate = 0;
    this.paused = false;
    // alloc_array@333
    // <none>@334
    this.batches = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.listLines = <none>(alloc_array([missing expr], 0));
    this.listLength = 20;
    this.listScroll = 0;
    this.style = style;
    this.s3d = s3d;
    this.s2d = s2d;
    this.rootComp = new shiro.debug.BatchInspectorComp@2373(reg14, s2d);
    // addObject@12397
    this.style.addObject(this.rootComp);
    var i = 0;
    while (this.listLength > i) {
      i++;
      // push@64
    }
    // set_enableInteractive@8338
    // closure : <none>@41269
    this.rootComp.mainWindow.list.interactive.onWheel = this.<none>;
    // set_enableInteractive@8338
    // closure capture
    <construct0>().0 = s2d;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41270
    this.rootComp.mainWindow.scrollbox.interactive.onPush = (e: other, _: hxd.Event) -> {
      // closure : <none>@41271
      // startCapture@3759
      e.1.rootComp.mainWindow.scrollbox.interactive.startCapture((e: other, _: hxd.Event) -> {
        reg1.propagate = false;
        if (reg1.kind == [unknown enum variant]) {
          // stopCapture@3760
          e.1.rootComp.mainWindow.scrollbox.interactive.stopCapture();
          return;
        }
        // getScene@3101
        var s2d1 = e.0.getScene();
        // get_mouseY@3178
        e.1.rootComp.mainWindow.scrollbar.matB();
        var relY1 = s2d1.get_mouseY() - e.1.rootComp.mainWindow.scrollbar.absY;
        // get_innerHeight@8309
        // get_innerHeight@8309
        if (1 > e.1.batches.length - e.1.listLength) {
        }
        // math_round@16697
        e.1.listScroll = math_round(relY1 / e.1.rootComp.mainWindow.scrollbar.get_innerHeight() - e.1.rootComp.mainWindow.scrollbox.get_innerHeight() * e.1.batches.length - e.1.listLength);
      }, null, null);
      reg1.propagate = false;
    };
  }

  function clickSortMode(_: other) {
    if (newSortMode == this.sortMode) {
      this.sortOrder = this.sortOrder * -1;
      return;
    }
    this.sortMode = newSortMode;
    if (this.sortMode.constructorIndex == 2) {
    }
    this.sortOrder = 1;
  }

  function dispose() {
    if (this.style != null) {
      // removeObject@12398
      this.style.removeObject(this.rootComp);
    }
    this.style = null;
    this.s3d = null;
    this.s2d = null;
    if (this.rootComp != null) {
      if (this.rootComp != null) {
        if (this.rootComp.parent != null) {
          this.rootComp.parent.visible(this.rootComp);
        }
      }
    }
    this.rootComp = null;
  }

  function update(_: Float) {
    reg2.lastUpdate = reg2.lastUpdate - dt;
    this.lastUpdate = 0.1;
    // closure : <none>@41272
    // findAll@3898
    var allBatches = this.s3d.findAll((o: h3d.scene.Object) -> {
      // check@14
      if (h3d.scene.$MeshBatch.check(o)) {
      }
      return null;
    }, null);
    var totalBatches = allBatches.length;
    var window = this.rootComp.mainWindow;
    var newLines = new haxe.ds.ObjectMap@347();
    // resize@83
    this.batches.resize(0);
    // split@7
    var filters = this.filter.split(" ");
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 0;
    0++;
    // allocI32@53
    var minCount = allocI32(alloc_bytes(4), 1);
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = 100000000;
    0++;
    // allocI32@53
    var maxCount = allocI32(alloc_bytes(4), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = true;
    // <none>@334
    var allowCPU = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = true;
    // <none>@334
    var allowGPU = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    // <none>@334
    while (filters.length > 0) {
      if (filters.length <= 0) {
      }
      0++;
      // closure capture
      <construct0>().0 = minCount;
      // closure capture
      <construct0>().1 = maxCount;
      // closure capture
      <construct0>().2 = allowCPU;
      // closure capture
      <construct0>().3 = allowGPU;
      // closure : <none>@41273
      if ((filter: other, _: <none>) -> {
        // startsWith@15800
        if (startsWith(reg1, ">")) {
          // substr@8
          // parseInt@389
          if (parseInt(reg1.substr(1, null)) != null) {
          }
          if (filter.0.length <= 0) {
            // __expand@332
            filter.0.__expand(0);
          }
          filter.0.bytes[0 << 2] = 0;
          return false;
        }
        // startsWith@15800
        if (startsWith(reg1, "<")) {
          // substr@8
          // parseInt@389
          if (parseInt(reg1.substr(1, null)) != null) {
          } else {
            if (filter.1.length <= 0) {
            }
          }
          if (filter.1.length <= 0) {
            // __expand@332
            filter.1.__expand(0);
          }
          filter.1.bytes[0 << 2] = filter.1.bytes[0 << 2];
          return false;
        }
        if (reg1 == "c") {
          if (filter.3.length <= 0) {
            // __expand@84
            filter.3.__expand(0);
          }
          filter.3.array[0] = false;
          return false;
        }
        if (reg1 == "g") {
          if (filter.2.length <= 0) {
            // __expand@84
            filter.2.__expand(0);
          }
          filter.2.array[0] = false;
          return false;
        }
        return true;
      }(filters.array[0])) {
        // push@64
      }
    }
    filters = <none>(alloc_array([missing expr], 0));
    while (allBatches.length > 0) {
      if (allBatches.length <= 0) {
        var batch = null;
      }
      batch = allBatches.array[0];
      0++;
      var filtered = false;
      while (filters.length > 0) {
        if (filters.length <= 0) {
          var filter = null;
        }
        filter = filters.array[0];
        0++;
        if (batch.name != null) {
          var name = batch.name;
        }
        name = "null";
        // toLowerCase@1
        // indexOf@5
        if (name.toLowerCase().indexOf(filter, null) == -1) {
          filtered = true;
        }
      }
      if (minCount.length <= 0) {
      }
      if (minCount.bytes[0 << 2] > batch.instanceCount) {
        filtered = true;
      }
      if (maxCount.length <= 0) {
      }
      if (batch.instanceCount > maxCount.bytes[0 << 2]) {
        filtered = true;
      }
      // isOfType@387
      var isGpu = isOfType(batch, h3d.scene.$GPUMeshBatch);
      if (allowGPU.length <= 0) {
      }
      if (!allowGPU.array[0]) {
        if (isGpu) {
          filtered = true;
        }
      }
      if (allowCPU.length <= 0) {
      }
      if (!allowCPU.array[0]) {
        if (!isGpu) {
          filtered = true;
        }
      }
      if (!filtered) {
        // push@64
      }
    }
    // closure : <none>@41274
    var sortDefaultCount = this.<none>;
    switch (this.sortMode.constructorIndex) {
      case 0:
        // closure : <none>@41275
        // closure capture
        <construct0>().0 = sortDefaultCount;
        // closure capture
        <construct0>().1 = this.<none>;
        // closure : <none>@41276
        if ((a: other, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch) -> {
          return a.0(a.1, b, reg2);
        } == null) {
        } else {
          // closure : <none>@41277
        }
        // sort@68
        this.batches.sort((a: other, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch) -> {
          return a.0(a.1, b, reg2);
        }.<none>);
      case 1:
        // closure : <none>@41278
        // closure capture
        <construct0>().0 = sortDefaultCount;
        // closure capture
        <construct0>().1 = this.<none>;
        // closure : <none>@41279
        if ((a: other, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch) -> {
          return a.0(a.1, b, reg2);
        } == null) {
        } else {
          // closure : <none>@41277
        }
        // sort@68
        this.batches.sort((a: other, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch) -> {
          return a.0(a.1, b, reg2);
        }.<none>);
      case 2:
        // closure : <none>@41280
        if (this.<none> == null) {
        } else {
          // closure : <none>@41277
        }
        // sort@68
        this.batches.sort(this.<none>.<none>);
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    if (this.batches.length - this.listLength > 0) {
    }
    if (0 > this.listScroll) {
    } else {
      if (this.listScroll > 0) {
      }
    }
    this.listScroll = this.listScroll;
    while (this.listLength > 0) {
      var i = 0;
      i++;
      var index = i + this.listScroll;
      if (this.batches.length <= index) {
        batch = null;
      }
      batch = this.batches.array[index];
      if (this.listLines.length <= i) {
        var line = null;
      }
      line = this.listLines.array[i];
      line.batch = batch;
      // update@12373
      line.update(index);
    }
    // get_innerHeight@8309
    // set_maxHeight@8332
    // set_minHeight@8335
    // get_innerHeight@8309
    // get_innerHeight@8309
    if (1 > this.batches.length - this.listLength) {
    }
    this.rootComp.mainWindow.scrollbox.posChanged = true;
    this.rootComp.mainWindow.scrollbox.y = this.listScroll / this.batches.length - this.listLength * this.rootComp.mainWindow.list.get_innerHeight() - this.rootComp.mainWindow.scrollbox.get_innerHeight();
    // update@12290
    this.rootComp.mainWindow.update();
  }
}

class shiro.debug.BatchInspectorComp extends shiro.debug.DebugBaseComp {
  var inspector: shiro.debug.BatchInspector;
  var mainWindow: shiro.debug.BatchInspectorWindow;
  static var ref: domkit.CompBatchInspectorComp;

  static function __constructor__(inspector: shiro.debug.BatchInspectorComp, parent: shiro.debug.BatchInspector, _: h2d.Object) {
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function init() {
    // init@12286
    this.init();
    this.mainWindow = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("batch-inspector-comp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("batch-inspector-comp", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.inspector;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("batch-inspector-window", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "mainWindow"});
    this.mainWindow = tmp.obj;
  }
}

class shiro.debug.BatchInspectorWindow extends shiro.debug.DebugBaseComp {
  var inspector: shiro.debug.BatchInspector;
  var header: h2d.Flow;
  var content: h2d.Flow;
  var batchFilter: shiro.debug.DebugBaseInputComp;
  var batchCount: h2d.Text;
  var listHeader: shiro.debug.BatchHeader;
  var list: h2d.Flow;
  var items: h2d.Flow;
  var scrollbar: h2d.Flow;
  var scrollbox: h2d.Flow;
  static var ref: domkit.CompBatchInspectorWindow;

  static function __constructor__(inspector: shiro.debug.BatchInspectorWindow, parent: shiro.debug.BatchInspector, _: h2d.Object) {
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
    this.posChanged = true;
    this.x = 200;
    this.posChanged = true;
    this.y = 200;
  }

  function update() {
    // update@12292
    this.listHeader.update();
  }

  function init() {
    // init@12286
    this.init();
    this.header = null;
    this.content = null;
    this.batchFilter = null;
    this.batchCount = null;
    this.listHeader = null;
    this.list = null;
    this.items = null;
    this.scrollbar = null;
    this.scrollbox = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("batch-inspector-window", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("batch-inspector-window", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "header"});
    this.header = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "content"});
    this.content = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Filter";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-base-input-comp", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "batchFilter"});
    this.batchFilter = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("debug-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8386
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batchCount"});
    this.batchCount = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.inspector;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("batch-header", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "list-header"});
    this.listHeader = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "list"});
    this.list = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "items"});
    this.items = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scrollbar"});
    this.scrollbar = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "scrollbox"});
    this.scrollbox = tmp.obj;
    // closure : <none>@18997
    this.batchFilter.inputTxt.onChange = this.<none>;
    // set_enableInteractive@8338
    // closure : <none>@18998
    this.header.interactive.onPush = this.<none>;
  }
}

class shiro.debug.BatchHeader extends shiro.debug.DebugBaseComp {
  var inspector: shiro.debug.BatchInspector;
  var flowIndex: h2d.Flow;
  var listIndex: h2d.Text;
  var flowKind: shiro.debug.DebugBaseInteractiveComp;
  var batchKind: h2d.Text;
  var flowName: shiro.debug.DebugBaseInteractiveComp;
  var batchName: h2d.Text;
  var flowInstanceCount: shiro.debug.DebugBaseInteractiveComp;
  var batchInstanceCount: h2d.Text;
  static var ref: domkit.CompBatchHeader;

  static function __constructor__(inspector: shiro.debug.BatchHeader, parent: shiro.debug.BatchInspector, _: h2d.Object) {
    this.inspector = inspector;
    // __constructor__@12288
    __constructor__(this, parent);
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = inspector;
    // closure : <none>@18986
    this.flowKind.onClick = (_: other) -> {
      // clickSortMode@12283
      reg0.1.clickSortMode(reg0.0);
    };
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = inspector;
    // closure : <none>@18987
    this.flowName.onClick = (_: other) -> {
      // clickSortMode@12283
      reg0.1.clickSortMode(reg0.0);
    };
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = inspector;
    // closure : <none>@18988
    this.flowInstanceCount.onClick = (_: other) -> {
      // clickSortMode@12283
      reg0.1.clickSortMode(reg0.0);
    };
  }

  function update() {
    if (this.inspector.sortMode == [unknown enum variant]) {
    }
    // toggleClass@3797
    this.flowKind.dom.toggleClass("selected", false);
    if (this.inspector.sortMode == [unknown enum variant]) {
    }
    // toggleClass@3797
    this.flowName.dom.toggleClass("selected", false);
    if (this.inspector.sortMode == [unknown enum variant]) {
    }
    // toggleClass@3797
    this.flowInstanceCount.dom.toggleClass("selected", false);
  }

  function init() {
    // init@12286
    this.init();
    this.flowIndex = null;
    this.listIndex = null;
    this.flowKind = null;
    this.batchKind = null;
    this.flowName = null;
    this.batchName = null;
    this.flowInstanceCount = null;
    this.batchInstanceCount = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("batch-header", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("batch-header", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "flowIndex"});
    this.flowIndex = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "listIndex"});
    this.listIndex = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "button";
    new dynobj@10325()["id"] = "flowKind";
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flowKind = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batchKind"});
    this.batchKind = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "button";
    new dynobj@10325()["id"] = "flowName";
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flowName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batchName"});
    this.batchName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "button";
    new dynobj@10325()["id"] = "flowInstanceCount";
    // createNew@3842
    tmp = createNew("debug-base-interactive-comp", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.flowInstanceCount = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batchInstanceCount"});
    this.batchInstanceCount = tmp.obj;
  }
}

class shiro.debug.BatchLine extends shiro.debug.DebugBaseComp {
  var batch: h3d.scene.MeshBatch;
  var flowIndex: h2d.Flow;
  var listIndex: h2d.Text;
  var flowKind: h2d.Flow;
  var batchKind: h2d.Text;
  var flowName: h2d.Flow;
  var batchName: h2d.Text;
  var flowInstanceCount: h2d.Flow;
  var batchInstanceCount: h2d.Text;
  static var ref: domkit.CompBatchLine;

  static function __constructor__(batch: shiro.debug.BatchLine, parent: h3d.scene.MeshBatch, _: h2d.Object) {
    this.batch = batch;
    // __constructor__@12288
    __constructor__(this, parent);
  }

  function init() {
    // init@12286
    this.init();
    this.flowIndex = null;
    this.listIndex = null;
    this.flowKind = null;
    this.batchKind = null;
    this.flowName = null;
    this.batchName = null;
    this.flowInstanceCount = null;
    this.batchInstanceCount = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("batch-line", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("batch-line", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "flowIndex"});
    this.flowIndex = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "listIndex"});
    this.listIndex = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "flowKind"});
    this.flowKind = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batchKind"});
    this.batchKind = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "flowName"});
    this.flowName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batchName"});
    this.batchName = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "flowInstanceCount"});
    this.flowInstanceCount = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "batchInstanceCount"});
    this.batchInstanceCount = tmp.obj;
    // set_enableInteractive@8338
    // closure : <none>@19002
    this.interactive.onOver = this.<none>;
    // closure : <none>@19003
    this.interactive.onOut = this.<none>;
    // update@12373
    this.update(0);
  }

  function update(_: Int) {
    if (this.batch == null) {
      return;
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // check@14
    var gpu = if (h3d.scene.$GPUMeshBatch.check(this.batch)) {
      this.batch;
    } else {
      null;
    };
    if (gpu != null) {
    }
  }
}

static function <none>(_: other) {
  // clickSortMode@12283
  reg0.1.clickSortMode(reg0.0);
}

static function <none>(_: other) {
  // clickSortMode@12283
  reg0.1.clickSortMode(reg0.0);
}

static function <none>(_: other) {
  // clickSortMode@12283
  reg0.1.clickSortMode(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.BatchHeader {
  return new shiro.debug.BatchHeader@2375(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.BatchInspectorComp {
  return new shiro.debug.BatchInspectorComp@2373(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: shiro.debug.BatchInspectorWindow) {
  // toLowerCase@1
  reg0.inspector.filter = reg0.batchFilter.inputTxt.text.toLowerCase();
}

static function <none>(e: other, _: hxd.Event) {
  if (reg1.kind != [unknown enum variant]) {
  }
  if (reg1.kind == [unknown enum variant]) {
    // stopCapture@3760
    e.0.header.interactive.stopCapture();
    return;
  }
  // getScene@3101
  // get_mouseX@3177
  e.0.posChanged = true;
  e.0.x = e.0.getScene().get_mouseX() - e.1;
  // getScene@3101
  // get_mouseY@3178
  e.0.posChanged = true;
  e.0.y = e.0.getScene().get_mouseY() - e.2;
  reg1.propagate = false;
}

static function <none>(e: shiro.debug.BatchInspectorWindow, _: hxd.Event) {
  // getScene@3101
  var s2d = e.getScene();
  // getScene@3101
  // get_mouseX@3177
  var startX = e.getScene().get_mouseX() - e.x;
  // getScene@3101
  // get_mouseY@3178
  var startY = e.getScene().get_mouseY() - e.y;
  // closure capture
  <construct0>().0 = e;
  // closure capture
  <construct0>().1 = startX;
  // closure capture
  <construct0>().2 = startY;
  // closure : <none>@18999
  // startCapture@3759
  e.header.interactive.startCapture((e: other, _: hxd.Event) -> {
    if (reg1.kind != [unknown enum variant]) {
    }
    if (reg1.kind == [unknown enum variant]) {
      // stopCapture@3760
      e.0.header.interactive.stopCapture();
      return;
    }
    // getScene@3101
    // get_mouseX@3177
    e.0.posChanged = true;
    e.0.x = e.0.getScene().get_mouseX() - e.1;
    // getScene@3101
    // get_mouseY@3178
    e.0.posChanged = true;
    e.0.y = e.0.getScene().get_mouseY() - e.2;
    reg1.propagate = false;
  }, null, null);
  reg1.propagate = false;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.BatchInspectorWindow {
  return new shiro.debug.BatchInspectorWindow@2374(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: shiro.debug.BatchLine, _: hxd.Event) {
  // set_hover@3798
}

static function <none>(_: shiro.debug.BatchLine, _: hxd.Event) {
  // set_hover@3798
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): shiro.debug.BatchLine {
  return new shiro.debug.BatchLine@11718(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(e: shiro.debug.BatchInspector, _: hxd.Event) {
  // math_round@16697
  e.listScroll = e.listScroll + math_round(reg1.wheelDelta);
  reg1.propagate = false;
}

static function <none>(e: other, _: hxd.Event) {
  reg1.propagate = false;
  if (reg1.kind == [unknown enum variant]) {
    // stopCapture@3760
    e.1.rootComp.mainWindow.scrollbox.interactive.stopCapture();
    return;
  }
  // getScene@3101
  var s2d1 = e.0.getScene();
  // get_mouseY@3178
  e.1.rootComp.mainWindow.scrollbar.matB();
  var relY1 = s2d1.get_mouseY() - e.1.rootComp.mainWindow.scrollbar.absY;
  // get_innerHeight@8309
  // get_innerHeight@8309
  if (1 > e.1.batches.length - e.1.listLength) {
  }
  // math_round@16697
  e.1.listScroll = math_round(relY1 / e.1.rootComp.mainWindow.scrollbar.get_innerHeight() - e.1.rootComp.mainWindow.scrollbox.get_innerHeight() * e.1.batches.length - e.1.listLength);
}

static function <none>(e: other, _: hxd.Event) {
  // closure : <none>@41271
  // startCapture@3759
  e.1.rootComp.mainWindow.scrollbox.interactive.startCapture((e: other, _: hxd.Event) -> {
    reg1.propagate = false;
    if (reg1.kind == [unknown enum variant]) {
      // stopCapture@3760
      e.1.rootComp.mainWindow.scrollbox.interactive.stopCapture();
      return;
    }
    // getScene@3101
    var s2d1 = e.0.getScene();
    // get_mouseY@3178
    e.1.rootComp.mainWindow.scrollbar.matB();
    var relY1 = s2d1.get_mouseY() - e.1.rootComp.mainWindow.scrollbar.absY;
    // get_innerHeight@8309
    // get_innerHeight@8309
    if (1 > e.1.batches.length - e.1.listLength) {
    }
    // math_round@16697
    e.1.listScroll = math_round(relY1 / e.1.rootComp.mainWindow.scrollbar.get_innerHeight() - e.1.rootComp.mainWindow.scrollbox.get_innerHeight() * e.1.batches.length - e.1.listLength);
  }, null, null);
  reg1.propagate = false;
}

static function <none>(o: h3d.scene.Object): h3d.scene.MeshBatch {
  // check@14
  if (h3d.scene.$MeshBatch.check(o)) {
  }
  return null;
}

static function <none>(filter: other, _: <none>): Bool {
  // startsWith@15800
  if (startsWith(reg1, ">")) {
    // substr@8
    // parseInt@389
    if (parseInt(reg1.substr(1, null)) != null) {
    }
    if (filter.0.length <= 0) {
      // __expand@332
      filter.0.__expand(0);
    }
    filter.0.bytes[0 << 2] = 0;
    return false;
  }
  // startsWith@15800
  if (startsWith(reg1, "<")) {
    // substr@8
    // parseInt@389
    if (parseInt(reg1.substr(1, null)) != null) {
    } else {
      if (filter.1.length <= 0) {
      }
    }
    if (filter.1.length <= 0) {
      // __expand@332
      filter.1.__expand(0);
    }
    filter.1.bytes[0 << 2] = filter.1.bytes[0 << 2];
    return false;
  }
  if (reg1 == "c") {
    if (filter.3.length <= 0) {
      // __expand@84
      filter.3.__expand(0);
    }
    filter.3.array[0] = false;
    return false;
  }
  if (reg1 == "g") {
    if (filter.2.length <= 0) {
      // __expand@84
      filter.2.__expand(0);
    }
    filter.2.array[0] = false;
    return false;
  }
  return true;
}

static function <none>(cb: shiro.debug.BatchInspector, a: Function, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch): Int {
  var res = a(b, reg3);
  if (res == 0) {
    // dyn_compare@16406
    return cb.sortOrder * dyn_compare(b.instanceCount, reg3.instanceCount);
  }
  return res;
}

static function <none>(a: shiro.debug.BatchInspector, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch): Int {
  // isOfType@387
  if (isOfType(b, h3d.scene.$GPUMeshBatch)) {
  }
  // isOfType@387
  if (isOfType(reg2, h3d.scene.$GPUMeshBatch)) {
  }
  // dyn_compare@16406
  return a.sortOrder * dyn_compare(0, 0);
}

static function <none>(a: other, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch): Int {
  return a.0(a.1, b, reg2);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(a: shiro.debug.BatchInspector, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch): Int {
  // dyn_compare@16406
  return a.sortOrder * dyn_compare(b.name, reg2.name);
}

static function <none>(a: other, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch): Int {
  return a.0(a.1, b, reg2);
}

static function <none>(a: shiro.debug.BatchInspector, b: h3d.scene.MeshBatch, _: h3d.scene.MeshBatch): Int {
  // dyn_compare@16406
  return a.sortOrder * dyn_compare(b.instanceCount, reg2.instanceCount);
}

