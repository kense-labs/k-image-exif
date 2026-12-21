namespace image_exif;

import std;
import .internal.image_exif_core;

struct ExifPacket {
    has_exif_header: bool = true,
    orientation:     i64  = 1,
    iso:             i64  = 100,
    exp_num:         i64  = 1,
    exp_den:         i64  = 125,
    focal_num:       i64  = 50,
    focal_den:       i64  = 1,
}

struct ExifTags {
    ok:          bool = false,
    rc:          i64  = 0,
    orientation: i64  = 0,
    swaps_axes:  bool = false,
    iso:         i64  = 0,
    exposure_us: i64  = 0,
    focal_mm:    i64  = 0,
}

inline fn exif_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_exif_header"; }
    if rc == 2 { return "invalid_orientation_tag"; }
    if rc == 3 { return "zero_rational_denominator"; }
    if rc == 4 { return "invalid_iso_value"; }
    return "unknown_error";
}

inline fn read_tags(req: ExifPacket&) -> ExifTags {
    if !req.has_exif_header {
        return ExifTags { ok: false, rc: 1, .. };
    }
    if req.orientation < 1 || req.orientation > 8 {
        return ExifTags { ok: false, rc: 2, .. };
    }
    if req.exp_den <= 0 || req.focal_den <= 0 || req.exp_num < 0 || req.focal_num <= 0 {
        return ExifTags { ok: false, rc: 3, .. };
    }
    if req.iso <= 0 || req.iso > 409600 {
        return ExifTags { ok: false, rc: 4, .. };
    }
    return ExifTags {
        ok:          true,
        rc:          0,
        orientation: req.orientation,
        swaps_axes:  image_exif_core::orientation_swaps_axes(req.orientation),
        iso:         req.iso,
        exposure_us: image_exif_core::exposure_us(req.exp_num, req.exp_den),
        focal_mm:    req.focal_num / req.focal_den,
    };
}
