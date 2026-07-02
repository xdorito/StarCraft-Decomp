// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.tga.$ImageType extends hl.Enum {
  var NoImage: other;
  var RunLengthBlackAndWhite: other;
  var RunLengthColorMapped: other;
  var RunLengthTrueColor: other;
  var UncompressedBlackAndWhite: other;
  var UncompressedColorMapped: other;
  var UncompressedTrueColor: other;

  dynamic function Unknown(): other {
    return Unknown(reg0);
  }
}

