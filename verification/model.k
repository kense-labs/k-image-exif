import std;
import image_exif from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ori in 0..10 {
        for den_ok in 0..2 {
            for hdr_ok in 0..2 {
                let den: i64 = if den_ok == 1 { 1000 } else { 0 };
                var pkt = image_exif::ExifPacket {
                    has_exif_header: hdr_ok == 1,
                    orientation:     ori,
                    iso:             100,
                    exp_num:         1,
                    exp_den:         den,
                    focal_num:       50,
                    focal_den:       1,
                };
                let res = image_exif::read_tags(pkt);
                let exp = (hdr_ok == 1) && (ori >= 1 && ori <= 8) && (den_ok == 1);
                let post = if exp {
                    res.rc == 0 && res.swaps_axes == (ori >= 5) && res.exposure_us == 1000
                } else {
                    res.rc > 0 && res.orientation == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
