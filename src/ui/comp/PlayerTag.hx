// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$PlayerTag extends hl.Class {
  var ref: domkit.CompPlayerTag;

  dynamic function __constructor__(showOnline: st.Player, parent: other, _: h2d.Object) {
    if (showOnline == null) {
    }
    // __constructor__@8666
    __constructor__(this, parent);
    if (p == null) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Null player tag");
      if (null != null) {
      }
      if (null != null) {
      }
      // toString@14286
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 102;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace(toString(callStack()));
      shiro.online.$Log.maxErrorCount = 10;
      if (null == null) {
      }
      // fillExtra@14389
      fillExtra(new dynobj@10325());
      // aggregate@14390
      aggregate("stats.errors.sum", 1);
      // logError@14303
      logError("spacecraft", getVersion(), "Null player tag", false, new dynobj@10325(), null, null);
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("player-tag", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("player-tag", null);
    }
    if (p != null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (false) {
        // alloc_array@333
        if (p.connected) {
        }
        alloc_array([missing expr], 1)[0] = "PlayerOffline";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "lv"});
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
      // getName@6895
      // set_text@8414
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.PlayerTag {
  return new ui.comp.PlayerTag@11793(args.array(0), args.array(1), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

