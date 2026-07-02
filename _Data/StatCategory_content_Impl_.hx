// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.StatCategory_content_Impl_ {

  static function get_alias(this: other): <none> {
    return this.alias;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function get_maxAttribute(this: other): other {
    if (this.maxAttribute == null) {
      return null;
    }
    // resolve@551
    return $Data.attribute.resolve(this.maxAttribute, null, null);
  }

  static function get_currentAttributeId(this: other): <none> {
    return this.currentAttribute;
  }

  static function get_maxAttributeId(this: other): <none> {
    return this.maxAttribute;
  }

  static function get_alwaysShow(this: other): Bool {
    return this.alwaysShow;
  }

  static function get_updatable(this: other): Bool {
    return this.updatable;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_currentAttribute(this: other): other {
    // resolve@551
    return $Data.attribute.resolve(this.currentAttribute, null, null);
  }
}

