// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class format.mp3.$MPEG extends hl.Class {
  var V1: Int;
  var V2: Int;
  var V25: Int;
  var Reserved: Int;
  var V1_Bitrates: hl.types.ArrayObj;
  var V2_Bitrates: hl.types.ArrayObj;
  var SamplingRates: hl.types.ArrayObj;

  dynamic function srEnum2Num(): Int {
    switch (sr.constructorIndex) {
      case 0:
        return 8000;
        return 11025;
        return 12000;
        return 22050;
        return 24000;
        return 32000;
        return 44100;
        return 48000;
        return -1;
    }
    return 0;
  }

  dynamic function bitrateEnum2Num(): Int {
    switch (br.constructorIndex) {
      case 0:
        return 8;
        return 16;
        return 24;
        return 32;
        return 40;
        return 48;
        return 56;
        return 64;
        return 80;
        return 96;
        return 112;
        return 128;
        return 144;
        return 160;
        return 176;
        return 192;
        return 224;
        return 256;
        return 288;
        return 320;
        return 352;
        return 384;
        return 416;
        return 448;
        return 0;
        return -1;
    }
    return 0;
  }

  dynamic function getSamplingRateIdx(mpeg: other): Int {
    // enum2Num@28659
    var arr = if (format.mp3.$MPEG.SamplingRates.length <= enum2Num(mpeg)) {
      null;
    } else {
      arr.array[enum2Num(mpeg)];
    };
    if (arr.length <= 0) {
    }
    if (arr.array[0] == sr) {
      return 0;
    }
    if (arr.length <= 1) {
    }
    if (arr.array[1] == sr) {
      return 1;
    }
    if (arr.length <= 2) {
    }
    if (arr.array[2] == sr) {
      return 2;
    }
    if (arr.length <= 3) {
    }
    if (arr.array[3] == sr) {
      return 3;
    }
    // thrown@23
    throw thrown("Sampling rate index not found")
  }

  dynamic function srNum2Enum(): other {
    if (8000 != sr) {
    }
    if (11025 != sr) {
    }
    if (12000 != sr) {
    }
    if (22050 != sr) {
    }
    if (24000 != sr) {
    }
    if (32000 != sr) {
    }
    if (44100 != sr) {
    }
    if (48000 != sr) {
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  dynamic function bitrateNum2Enum(): other {
    if (0 != br) {
    }
    if (8 != br) {
    }
    if (16 != br) {
    }
    if (24 != br) {
    }
    if (32 != br) {
    }
    if (40 != br) {
    }
    if (48 != br) {
    }
    if (56 != br) {
    }
    if (64 != br) {
    }
    if (80 != br) {
    }
    if (96 != br) {
    }
    if (112 != br) {
    }
    if (128 != br) {
    }
    if (144 != br) {
    }
    if (160 != br) {
    }
    if (176 != br) {
    }
    if (192 != br) {
    }
    if (224 != br) {
    }
    if (256 != br) {
    }
    if (288 != br) {
    }
    if (320 != br) {
    }
    if (352 != br) {
    }
    if (384 != br) {
    }
    if (416 != br) {
    }
    if (448 != br) {
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
      return [unknown enum variant];
    }
    return [unknown enum variant];
  }

  dynamic function enum2Num(): Int {
    switch (m.constructorIndex) {
      case 0:
        return 3;
        return 2;
        return 0;
        return format.mp3.$MPEG.Reserved;
    }
    return 0;
  }

  dynamic function getBitrateIdx(mpeg: other, layer: other): Int {
    if (mpeg == [unknown enum variant]) {
    }
    // enum2Num@28667
    var arr = if (format.mp3.$MPEG.V2_Bitrates.length <= enum2Num(layer)) {
      null;
    } else {
      arr.array[enum2Num(layer)];
    };
    if (arr.length <= 0) {
    }
    if (arr.array[0] == br) {
      return 0;
    }
    if (arr.length <= 1) {
    }
    if (arr.array[1] == br) {
      return 1;
    }
    if (arr.length <= 2) {
    }
    if (arr.array[2] == br) {
      return 2;
    }
    if (arr.length <= 3) {
    }
    if (arr.array[3] == br) {
      return 3;
    }
    if (arr.length <= 4) {
    }
    if (arr.array[4] == br) {
      return 4;
    }
    if (arr.length <= 5) {
    }
    if (arr.array[5] == br) {
      return 5;
    }
    if (arr.length <= 6) {
    }
    if (arr.array[6] == br) {
      return 6;
    }
    if (arr.length <= 7) {
    }
    if (arr.array[7] == br) {
      return 7;
    }
    if (arr.length <= 8) {
    }
    if (arr.array[8] == br) {
      return 8;
    }
    if (arr.length <= 9) {
    }
    if (arr.array[9] == br) {
      return 9;
    }
    if (arr.length <= 10) {
    }
    if (arr.array[10] == br) {
      return 10;
    }
    if (arr.length <= 11) {
    }
    if (arr.array[11] == br) {
      return 11;
    }
    if (arr.length <= 12) {
    }
    if (arr.array[12] == br) {
      return 12;
    }
    if (arr.length <= 13) {
    }
    if (arr.array[13] == br) {
      return 13;
    }
    if (arr.length <= 14) {
    }
    if (arr.array[14] == br) {
      return 14;
    }
    if (arr.length <= 15) {
    }
    if (arr.array[15] == br) {
      return 15;
    }
    // thrown@23
    throw thrown("Bitrate index not found")
  }

  dynamic function num2Enum(): other {
    switch (m) {
      default:
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

class format.mp3.$CLayer extends hl.Class {
  var LReserved: Int;
  var LLayer3: Int;
  var LLayer2: Int;
  var LLayer1: Int;

  dynamic function enum2Num(): Int {
    switch (l.constructorIndex) {
      case 0:
        return format.mp3.$CLayer.LReserved;
        return format.mp3.$CLayer.LLayer3;
        return format.mp3.$CLayer.LLayer2;
        return format.mp3.$CLayer.LLayer1;
    }
    return 0;
  }

  dynamic function num2Enum(): other {
    switch (l) {
      default:
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

class format.mp3.$CChannelMode extends hl.Class {
  var CStereo: Int;
  var CJointStereo: Int;
  var CDualChannel: Int;
  var CMono: Int;

  dynamic function num2Enum(): other {
    switch (c) {
      default:
        // thrown@23
        throw thrown("assert")
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }

  dynamic function enum2Num(): Int {
    switch (c.constructorIndex) {
      case 0:
        return 0;
        return 1;
        return 2;
        return 3;
    }
    return 0;
  }
}

class format.mp3.$CEmphasis extends hl.Class {
  var ENone: Int;
  var EMs50_15: Int;
  var EReserved: Int;
  var ECCIT_J17: Int;

  dynamic function enum2Num(): Int {
    switch (c.constructorIndex) {
      case 0:
        return 0;
        return 1;
        return 3;
        return 2;
    }
    return 0;
  }

  dynamic function num2Enum(): other {
    switch (c) {
      default:
        // thrown@23
        throw thrown("assert")
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
        return [unknown enum variant];
    }
  }
}

