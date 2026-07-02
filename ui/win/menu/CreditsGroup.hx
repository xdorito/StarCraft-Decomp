// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.CreditsGroup extends ui.comp.Element {
  static var ref: domkit.CompCreditsGroup;

  static function __constructor__(inf: ui.win.menu.CreditsGroup, nesting: other, parent: Int, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    // copy@78
    var members = inf.members.copy();
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("credits-group", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("credits-group", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logo"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title-cont"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "group-title"});
    // set_text@8414
    while (members.length > 0) {
      var i = 0;
      i++;
      if (members.length <= i) {
        var m = null;
      }
      m = members.array[i];
      // get_group@2393
      if (get_group(m) != null) {
        // get_group@2393
        // toLowerCase@1
        var id = get_group(m).id.toLowerCase();
        // alloc_array@333
        // get_group@2393
        alloc_array([missing expr], 2)[0] = get_group(m);
        alloc_array([missing expr], 2)[1] = nesting + 1;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("credits-group", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // itos@24
        // __alloc__@16
        // __add__@21
        // __add__@21
        // __add__@21
        // appendClasses@3805
        tmp.appendClasses("nth-" + i + " nesting-" + nesting + 1 + " " + id, null);
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (reg27 > 0) {
        if (members.length <= reg27 - 1) {
        }
        // get_group@2393
      }
      if (get_group(members.array[reg27 - 1]) != null) {
      }
      // __add__@21
      // appendClasses@3805
      tmp.appendClasses("member" + "", null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "first-name"});
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "last-name"});
      // set_text@8414
    }
  }
}

