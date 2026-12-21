namespace image_exif_core;

import std;

inline fn orientation_swaps_axes(ori: i64) -> bool {
    return ori >= 5 && ori <= 8;
}

inline fn exposure_us(num: i64, den: i64) -> i64 {
    return (num * 1000000) / den;
}
