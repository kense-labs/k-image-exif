import std;
import image_exif from "..";

fn main() {
    var p = image_exif::ExifPacket { has_exif_header: true, orientation: 6, iso: 400, exp_num: 1, exp_den: 1000, focal_num: 35, focal_den: 1 };
    let r = image_exif::read_tags(p);
    assert(r.ok && r.rc == 0 && r.swaps_axes && r.exposure_us == 1000 && r.focal_mm == 35);

    var bad = image_exif::ExifPacket { has_exif_header: true, orientation: 0, iso: 100, exp_num: 1, exp_den: 100, focal_num: 50, focal_den: 1 };
    let e = image_exif::read_tags(bad);
    assert(!e.ok && e.rc == 2);
    assert(image_exif::exif_diagnostic(e.rc) == "invalid_orientation_tag");

    var p2 = image_exif::ExifPacket { has_exif_header: true, orientation: 1, iso: 200, exp_num: 1, exp_den: 500, focal_num: 100, focal_den: 2 };
    let r2 = image_exif::read_tags(p2);
    assert(r2.ok && !r2.swaps_axes && r2.exposure_us == 2000 && r2.focal_mm == 50);
    assert(image_exif::exif_diagnostic(0) == "ok");
    assert(image_exif::exif_diagnostic(1) == "missing_exif_header");
    assert(image_exif::exif_diagnostic(2) == "invalid_orientation_tag");
    assert(image_exif::exif_diagnostic(3) == "zero_rational_denominator");
    assert(image_exif::exif_diagnostic(4) == "invalid_iso_value");
    assert(image_exif::exif_diagnostic(99) == "unknown_error");
    var cov_s_1 = image_exif::ExifPacket { has_exif_header: false, orientation: 6, iso: 400, exp_num: 1, exp_den: 1000, focal_num: 35, focal_den: 1 };
    let cov_r_1 = image_exif::read_tags(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_s_2 = image_exif::ExifPacket { has_exif_header: true, orientation: 6, iso: 400, exp_num: 1, exp_den: 0, focal_num: 35, focal_den: 1 };
    let cov_r_2 = image_exif::read_tags(cov_s_2);
    assert(!cov_r_2.ok && cov_r_2.rc == 3);
    var cov_s_3 = image_exif::ExifPacket { has_exif_header: true, orientation: 6, iso: 0, exp_num: 1, exp_den: 1000, focal_num: 35, focal_den: 1 };
    let cov_r_3 = image_exif::read_tags(cov_s_3);
    assert(!cov_r_3.ok && cov_r_3.rc == 4);
    print("E2E OK");
}
