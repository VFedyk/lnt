// Ported from Hanzi Writer 3.5.0 (https://github.com/chanind/hanzi-writer),
// Copyright (c) 2014 David Chanin, MIT License. See assets/hanzi/HANZI_WRITER_LICENSE.txt.

/// A point in Hanzi Writer's character space (`(0, -124)`–`(1024, 900)`,
/// y pointing up). A record, so `==` compares both coordinates by value.
typedef HwPoint = ({double x, double y});
