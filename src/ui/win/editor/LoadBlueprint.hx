// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.$LoadBlueprint extends hl.Class {
  var ref: domkit.CompLoadBlueprint;

  dynamic function __constructor__(_: ui.input.editor.EditorController) {
    this.editor = ui;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.editor.LoadBlueprint extends ui.Window {
  var editor: ui.input.editor.EditorController;
  var selectedFile: <none>;
  var text: h2d.Flow;
  var filesContent: h2d.Flow;
  var files: hl.types.ArrayObj;
  var buttons: h2d.Flow;
  var btDelete: ui.comp.Button;
  var btLoad: ui.comp.Button;
  static var ref: domkit.CompLoadBlueprint;

  static function __constructor__(ui: ui.win.editor.LoadBlueprint, _: ui.input.editor.EditorController) {
    this.editor = ui;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    reg1.init();
    // listDirectory@24456
    var filenames = listDirectory(this.editor.model.filePath);
    while (filenames.length > 0) {
      var i = 0;
      i++;
      if (filenames.length <= i) {
      }
      // split@7
      // shift@66
      if (filenames.length <= i) {
        // __expand@84
        filenames.__expand(i);
      }
      filenames.array[i] = filenames.array[i].split(".").shift();
    }
    this.text = null;
    this.filesContent = null;
    // alloc_array@333
    // <none>@334
    this.files = <none>(alloc_array([missing expr], 0));
    this.buttons = null;
    this.btDelete = null;
    this.btLoad = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("load-blueprint", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("load-blueprint", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "text"});
    this.text = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    if (filenames.length == 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-no-files"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "files-content"});
    this.filesContent = tmp.obj;
    while (filenames.length > 0) {
      if (filenames.length <= 0) {
        var name = null;
      }
      name = filenames.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "file-row";
      new dynobj@10325()["id"] = "files";
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      // push@64
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "buttons"});
    this.buttons = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_delete;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt-delete"});
    this.btDelete = tmp.obj;
    // closure : deleteFile@20234
    tmp.obj.onClick = reg1.deleteFile;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_from_clipboard;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // closure : loadClipboard@20233
    tmp.obj.onClick = reg1.loadClipboard;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_load;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt-load"});
    this.btLoad = tmp.obj;
    // closure : loadFile@20232
    tmp.obj.onClick = reg1.loadFile;
    while (this.files.length > 0) {
      i = 0;
      i++;
      if (this.files.length <= i) {
        var e = null;
      }
      e = this.files.array[i];
      // closure capture
      <construct0>().0 = filenames;
      // closure capture
      <construct0>().1 = i;
      // closure capture
      <construct0>().2 = e;
      // closure capture
      <construct0>().3 = this;
      // closure : <none>@24457
      e.onClick = (_: other) -> {
        if (reg0.0.length <= reg0.1) {
        }
        reg0.3.selectedFile = reg0.0.array[reg0.1];
        while (reg0.3.files.length > 0) {
          if (reg0.3.files.length <= 0) {
            var e = null;
          }
          e = reg0.3.files.array[0];
          0++;
          // toggleClass@3797
          e.dom.toggleClass("selected", false);
        }
        // toggleClass@3797
        reg0.2.dom.toggleClass("selected", true);
      };
    }
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    if (this.selectedFile != null) {
    }
    // set_enable@8663
  }

  function loadFile() {
    if (this.selectedFile == null) {
      return;
    }
    // loadModel@14834
    this.editor.loadModel(File(this.selectedFile));
    $Main.PREFS.lastBlueprint = this.selectedFile;
    savePrefs();
    if (this.parent != null) {
      this.parent.visible(this);
    }
  }

  function loadClipboard() {
    var data = getClipboardText();
    // loadModelOnShip@14835
    this.editor.loadModelOnShip(DataString(data), this.editor.model.ship, null);
    this.editor.modified = true;
  }

  function deleteFile() {
    // closure : <none>@24461
  }
}

static function <none>(_: other) {
  if (reg0.0.length <= reg0.1) {
  }
  reg0.3.selectedFile = reg0.0.array[reg0.1];
  while (reg0.3.files.length > 0) {
    if (reg0.3.files.length <= 0) {
      var e = null;
    }
    e = reg0.3.files.array[0];
    0++;
    // toggleClass@3797
    e.dom.toggleClass("selected", false);
  }
  // toggleClass@3797
  reg0.2.dom.toggleClass("selected", true);
}

static function <none>(b: ui.win.editor.LoadBlueprint, _: Bool) {
  if (reg1) {
    // __add__@21
    // __add__@21
    // delete@24462
    delete(b.editor.model.filePath + b.selectedFile + ".dat");
    // rebuild@10243
    b.rebuild();
  }
}

