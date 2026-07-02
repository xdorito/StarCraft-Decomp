// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hide.kit.$Text extends hl.Class {

  dynamic function __constructor__(id: hide.kit.Element, content: <none>, _: <none>) {
    // __constructor__@13463
    __constructor__(this, parent, id);
    // set_content@31077
  }
}

class hide.kit.Text extends hide.kit.Element {
  var content: <none>;
  var color: other;
  var text: h2d.Object;

  static function __constructor__(parent: hide.kit.Text, id: hide.kit.Element, content: <none>, _: <none>) {
    // __constructor__@13463
    __constructor__(this, parent, id);
    // set_content@31077
  }

  function set_color(_: other): other {
    this.color = v;
    // setNativeColor@13462
    setNativeColor(this.text, this.color);
    return this.color;
  }

  function set_content(_: <none>): <none> {
    this.content = v;
    // refreshText@31079
    this.refreshText();
    return this.content;
  }

  function makeSelf() {
    // setNativeColor@13462
    setNativeColor(this.text, this.color);
  }

  function refreshText() {}
}

