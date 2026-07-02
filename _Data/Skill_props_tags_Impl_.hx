// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class _Data.Skill_props_tags_Impl_ {

  static function get_tagId(this: other): <none> {
    return this.tag;
  }

  static function toDef(this: other): other {
    return this;
  }

  static function fromDef(v: other): other {
    return v;
  }

  static function get_tag(this: other): other {
    if (this.tag == null) {
      return null;
    }
    // resolve@551
    return $Data.itemTag.resolve(this.tag, null, null);
  }
}

