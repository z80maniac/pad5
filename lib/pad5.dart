// SPDX-License-Identifier: GPL-3.0-only

import 'package:flutter/widgets.dart';

abstract class Pad {
  static const double pad = 5;

  static EdgeInsets get all => const EdgeInsets.all(pad);
  static EdgeInsets get horizontal => const EdgeInsets.symmetric(horizontal: pad);
  static EdgeInsets get vertical => const EdgeInsets.symmetric(vertical: pad);

  static EdgeInsets get left => const EdgeInsets.only(left: pad);
  static EdgeInsets get right => const EdgeInsets.only(right: pad);
  static EdgeInsets get top => const EdgeInsets.only(top: pad);
  static EdgeInsets get bottom => const EdgeInsets.only(bottom: pad);

  static SizedBoxEx get horizontalSpace => const SizedBoxEx(width: pad);
  static SizedBoxEx get verticalSpace => const SizedBoxEx(height: pad);
}

class PaddingEx extends Padding {
  const PaddingEx({
    super.key,
    required super.padding,
    super.child,
  });

  PaddingEx operator *(double scale) {
    return PaddingEx(
      key: key,
      padding: padding * scale,
      child: child,
    );
  }

  PaddingEx operator +(EdgeInsets pad) {
    return PaddingEx(
      key: key,
      padding: padding.add(pad),
      child: child,
    );
  }
}

class SizedBoxEx extends SizedBox {
  const SizedBoxEx({
    super.key,
    super.width,
    super.height,
    super.child,
  });

  SizedBoxEx operator *(double scale) {
    var w = width;
    var h = height;
    return SizedBoxEx(
      key: key,
      width: w == null ? null : w * scale,
      height: h == null ? null : h * scale,
      child: child,
    );
  }
}

extension PadAround on Widget {
  PaddingEx pad(EdgeInsets padding) {
    return PaddingEx(
      padding: padding,
      child: this,
    );
  }

  PaddingEx get padAll => pad(Pad.all);
  PaddingEx get padHorizontal => pad(Pad.horizontal);
  PaddingEx get padVertical => pad(Pad.vertical);
  PaddingEx get padLeft => pad(Pad.left);
  PaddingEx get padRight => pad(Pad.right);
  PaddingEx get padTop => pad(Pad.top);
  PaddingEx get padBottom => pad(Pad.bottom);
}
