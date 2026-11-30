package kr.ac.yumin.playlist;

import static org.junit.jupiter.api.Assertions.*;

import kr.ac.yumin.playlist.service.*;

import org.junit.jupiter.api.Test;

class MusicUploadTest {
    private MusicUploadService.Draft draft(String[] a) {
        return new MusicUploadService.Draft(
                a[0], a[1], a[2], a[3], a[4], a[5], a[6], a[7], a[8], a[9]);
    }

    private String[] valid() {
        return new String[] {
            "내 음악", "아티스트", "앨범", "싱글", "인디", "2026-11-30", "직접 작성한 곡 소개", "작사가", "작곡가", "편곡가"
        };
    }

    @Test
    void everyDisplayedMetadataFieldIsRequired() {
        for (int i = 0; i < 10; i++) {
            String[] a = valid();
            a[i] = "  \n ";
            assertThrows(
                    AppException.class,
                    () -> MusicUploadService.validate(draft(a)),
                    "Required field " + i);
        }
        String[] longTitle = valid();
        longTitle[0] = "곡".repeat(201);
        assertThrows(AppException.class, () -> MusicUploadService.validate(draft(longTitle)));
        String[] longDescription = valid();
        longDescription[6] = "설".repeat(2001);
        assertThrows(AppException.class, () -> MusicUploadService.validate(draft(longDescription)));
    }

    @Test
    void datesMustExistAndValidMetadataIsTrimmed() {
        for (String date :
                new String[] {"2026-02-29", "2026-02-30", "2026-11-31", "2026-1-01", "발매일"}) {
            var a = valid();
            a[5] = date;
            assertThrows(AppException.class, () -> MusicUploadService.validate(draft(a)));
        }
        var a = valid();
        a[0] = "  내 음악  ";
        a[5] = "2024-02-29";
        var clean = MusicUploadService.validate(draft(a));
        assertEquals("내 음악", clean.title());
        assertEquals("2024-02-29", clean.releaseDate());
    }
}
