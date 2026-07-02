// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.DLSSParams {
  var cameraViewToClip: h3d.MatrixImpl;
  var clipToCameraView: h3d.MatrixImpl;
  var clipToPrevClip: h3d.MatrixImpl;
  var prevClipToClip: h3d.MatrixImpl;
  var jitterOffsetX: Float;
  var jitterOffsetY: Float;
  var mvecScaleX: Float;
  var mvecScaleY: Float;
  var cameraPos: h3d.VectorImpl;
  var cameraUp: h3d.VectorImpl;
  var cameraRight: h3d.VectorImpl;
  var cameraFwd: h3d.VectorImpl;
  var cameraNear: Float;
  var cameraFar: Float;
  var cameraFOV: Float;
  var cameraAspectRatio: Float;
  var motionVectorsInvalidValue: Float;
  var depthInverted: Bool;
  var cameraMotionIncluded: Bool;
  var reset: Bool;
  var orthographicProjection: Bool;
  var motionVectorsDilated: Bool;
  var motionVectorsJittered: Bool;
  var colorBufferHDR: Bool;
  var autoExposure: Bool;

  static function __constructor__(_: other) {}
}

