// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h2d.domkit.HtmlTextComp extends h2d.domkit.TextComp {
  var condenseWhite: Bool;
  var propagateInteractiveNode: Bool;
  var tags: hl.types.ArrayObj;
  var : other;
  static var ref: domkit.CompHtmlText;

  static function set_tags(o: h2d.HtmlText, tags: hl.types.ArrayObj) {
    // defineHtmlTags@8413
    o.defineHtmlTags(tags);
  }

  static function set_propagateInteractiveNode(o: h2d.HtmlText, v: Bool) {
    // set_propagateInteractiveNode@8430
  }

  static function __constructor__(_: h2d.domkit.HtmlTextComp) {
    // __constructor__@20287
    __constructor__(this);
  }

  static function create(parent: h2d.Object): h2d.HtmlText {
    return new h2d.HtmlText@1117(get(), parent);
  }

  static function set_condenseWhite(o: h2d.HtmlText, v: Bool) {
    // set_condenseWhite@8429
  }
}

