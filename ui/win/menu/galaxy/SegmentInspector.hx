// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.galaxy.SegmentInspector extends ui.comp.Element {
  var attributesCont: h2d.Flow;
  static var ref: domkit.CompSegmentInspector;

  static function __constructor__(seg: ui.win.menu.galaxy.SegmentInspector, parent: other, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.attributesCont = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("segment-inspector", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("segment-inspector", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "attributes-cont";
    new dynobj@10325()["id"] = "attributes-cont";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.attributesCont = tmp.obj;
    // getAttributes@5547
    // getAttributes@5547
    // concat@60
    var attribs = seg.from.getAttributes(seg.to).concat(seg.to.getAttributes(seg.from));
    while (attribs.length > 0) {
      if (attribs.length <= 0) {
      }
      var i = 0;
      i++;
      var attr = attribs.array[0];
      while (reg26.length - 1 > i + 1) {
        var j = i + 1;
        j++;
        if (reg26.length <= j) {
        }
        if (attr.id == reg26.array[j].id) {
          // splice@69
        }
      }
      if (attr.props.flags && 1 << 0 != 0) {
        continue;
      }
      if (attr.icon != null) {
      }
      if (attr.props.desc != null) {
        var t = new ui.comp.FmtText@1123(this.attributesCont);
      }
    }
    if (this.attributesCont.children.length == 0) {
    }
  }
}

