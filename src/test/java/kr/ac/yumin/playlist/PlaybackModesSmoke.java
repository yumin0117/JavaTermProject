package kr.ac.yumin.playlist;

import kr.ac.yumin.playlist.audio.AudioPlayer;
import kr.ac.yumin.playlist.config.Database;
import kr.ac.yumin.playlist.dao.*;
import kr.ac.yumin.playlist.model.*;
import kr.ac.yumin.playlist.service.*;
import kr.ac.yumin.playlist.ui.*;

import java.awt.*;
import java.nio.file.*;
import java.util.*;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.function.BooleanSupplier;

import javax.imageio.ImageIO;
import javax.swing.*;

public class PlaybackModesSmoke {
    static <T> T edt(Callable<T> work) throws Exception {
        return PlaylistQueueSmoke.edt(work);
    }

    static Object field(Object o, String name) throws Exception {
        return PlaylistQueueSmoke.field(o, name);
    }

    static PlaybackQueue<?> queue(MainFrame f) throws Exception {
        return (PlaybackQueue<?>) edt(() -> field(f, "queue"));
    }

    static void waitFor(BooleanSupplier ready, String label) throws Exception {
        waitFor(ready, label, 20000);
    }

    static void waitFor(BooleanSupplier ready, String label, long timeout) throws Exception {
        long end = System.currentTimeMillis() + timeout;
        while (System.currentTimeMillis() < end) {
            if (ready.getAsBoolean()) return;
            Thread.sleep(100);
        }
        throw new IllegalStateException(label);
    }

    static void mode(MainFrame f, PlaybackQueue.Repeat mode) throws Exception {
        for (int i = 0; i < 3 && queue(f).repeat() != mode; i++)
            edt(
                    () -> {
                        ((JButton) field(f, "repeatButton")).doClick();
                        return null;
                    });
        if (queue(f).repeat() != mode) throw new IllegalStateException("Repeat button");
    }

    static void shuffle(MainFrame f) throws Exception {
        edt(
                () -> {
                    ((JButton) field(f, "shuffleButton")).doClick();
                    return null;
                });
    }

    static void skip(MainFrame f, int direction) throws Exception {
        edt(
                () -> {
                    PlaylistQueueSmoke.call(f, "skip", new Class[] {int.class}, direction);
                    return null;
                });
    }

    static void audio(AudioPlayer p, long id) throws Exception {
        waitFor(
                () ->
                        p.track() != null
                                && p.track().song().id() == id
                                && p.playing()
                                && !p.paused()
                                && p.position() > .15,
                "Audio start " + id);
    }

    static void footer(MainFrame f, String name) throws Exception {
        Thread.sleep(250);
        edt(
                () -> {
                    var root = (JPanel) f.getContentPane();
                    var c =
                            (JComponent)
                                    ((BorderLayout) root.getLayout())
                                            .getLayoutComponent(BorderLayout.SOUTH);
                    var image =
                            new java.awt.image.BufferedImage(
                                    c.getWidth(),
                                    c.getHeight(),
                                    java.awt.image.BufferedImage.TYPE_INT_RGB);
                    var g = image.createGraphics();
                    c.printAll(g);
                    g.dispose();
                    ImageIO.write(
                            image, "png", Path.of("docs/screenshots/" + name + ".png").toFile());
                    return null;
                });
    }

    static void onlineRepeat(MainFrame f, OnlineVideoPanel p) throws Exception {
        long before = (long) edt(() -> field(p, "generation"));
        PlaylistQueueSmoke.end(p);
        waitFor(
                () -> {
                    try {
                        return (long) edt(() -> field(p, "generation")) > before
                                && p.state().present()
                                && !p.state().paused()
                                && p.state().position() > .3
                                && p.state().position() < 8;
                    } catch (Exception e) {
                        throw new RuntimeException(e);
                    }
                },
                "Online one-repeat",
                90000);
    }

    public static void main(String[] args) throws Exception {
        Path temp = Files.createTempDirectory(Path.of("target"), "modes-smoke-");
        var member = new LocalProfileService().resolve(temp.resolve("profile.properties"));
        var lists = new PlaylistService(member);
        var ms = new MembershipService(member);
        List<Long> songs = new ArrayList<>();
        List<Path> copies = new ArrayList<>();
        long playlist = 0;
        MainFrame frame = null;
        boolean ok = false;
        try {
            Path mp3 = temp.resolve("mode-test.mp3");
            try (var in = PlaybackModesSmoke.class.getResourceAsStream("/audio/minute-waltz.mp3")) {
                Files.copy(in, mp3);
            }
            for (int i = 1; i <= 3; i++) {
                long id =
                        new MusicUploadService(member)
                                .upload(
                                        new MusicUploadService.Draft(
                                                "재생 모드 검증 " + i,
                                                "Musopen (검증용)",
                                                "재생 모드 검증",
                                                "싱글",
                                                "기악",
                                                "2026-11-30",
                                                "임시 자동 검사 음원이며 확인 후 정리합니다.",
                                                "해당 없음",
                                                "Frédéric Chopin",
                                                "해당 없음"),
                                        mp3);
                songs.add(id);
                var detail = new AlbumService().read(id);
                copies.add(Path.of("config/audio", detail.track().resource().substring(12)));
            }
            playlist = lists.create("반복과 셔플 검증", "", false);
            for (long id : songs) lists.add(playlist, id);
            frame =
                    edt(
                            () -> {
                                Ui.theme();
                                var f = new MainFrame(member);
                                f.setVisible(true);
                                return f;
                            });
            final var f = frame;
            final long pid = playlist;
            while (edt(() -> field(f, "library")) == null) Thread.sleep(100);
            var p = (AudioPlayer) edt(() -> field(f, "player"));
            edt(
                    () -> {
                        p.volume(0);
                        return null;
                    });
            mode(f, PlaybackQueue.Repeat.ONE);
            edt(
                    () -> {
                        f.playPlaylist(pid, 0);
                        return null;
                    });
            audio(p, songs.get(0));
            edt(
                    () -> {
                        p.seek(59);
                        return null;
                    });
            waitFor(p::limited, "Free preview stop");
            Thread.sleep(700);
            if (p.ended() || queue(f).position() != 0)
                throw new IllegalStateException("Free limit repeated");
            System.out.println("FREE_LIMIT_NO_REPEAT_PASS");
            ms.purchase(UUID.randomUUID().toString());
            edt(
                    () -> {
                        f.playPlaylist(pid, 0);
                        return null;
                    });
            audio(p, songs.get(0));
            long before = (long) edt(() -> field(p, "generation"));
            edt(
                    () -> {
                        p.seek(106);
                        return null;
                    });
            waitFor(
                    () -> {
                        try {
                            return (long) edt(() -> field(p, "generation")) > before
                                    && p.track().song().id() == songs.get(0)
                                    && p.playing()
                                    && p.position() > .15
                                    && p.position() < 5;
                        } catch (Exception e) {
                            throw new RuntimeException(e);
                        }
                    },
                    "MP3 one repeat");
            footer(f, "35_repeat_one");
            System.out.println("MP3_ONE_REPEAT_PASS");
            skip(f, 1);
            audio(p, songs.get(1));
            System.out.println("MANUAL_NEXT_IGNORES_ONE_REPEAT_PASS");
            mode(f, PlaybackQueue.Repeat.ALL);
            edt(
                    () -> {
                        f.playPlaylist(pid, songs.get(2));
                        return null;
                    });
            audio(p, songs.get(2));
            edt(
                    () -> {
                        p.seek(106);
                        return null;
                    });
            audio(p, songs.get(0));
            footer(f, "34_repeat_all");
            System.out.println("PLAYLIST_LAST_TO_FIRST_PASS");
            long generation = (long) edt(() -> field(p, "generation"));
            shuffle(f);
            if ((long) edt(() -> field(p, "generation")) != generation
                    || p.track().song().id() != songs.get(0))
                throw new IllegalStateException("Shuffle interrupted track");
            long expected = ((MediaTrack) queue(f).order().get(1)).song().id();
            footer(f, "37_shuffle_on");
            skip(f, 1);
            audio(p, expected);
            skip(f, -1);
            audio(p, songs.get(0));
            shuffle(f);
            if (queue(f).position() != 0)
                throw new IllegalStateException("Saved order not restored");
            System.out.println("SHUFFLE_CONTINUITY_AND_BUTTON_ORDER_PASS");
            mode(f, PlaybackQueue.Repeat.OFF);
            edt(
                    () -> {
                        f.playPlaylist(pid, songs.get(2));
                        return null;
                    });
            audio(p, songs.get(2));
            edt(
                    () -> {
                        p.seek(106);
                        return null;
                    });
            waitFor(p::ended, "Last track end");
            Thread.sleep(800);
            if (p.track().song().id() != songs.get(2) || p.playing())
                throw new IllegalStateException("Repeat off looped");
            footer(f, "36_repeat_off");
            System.out.println("REPEAT_OFF_STOPS_PASS");
            mode(f, PlaybackQueue.Repeat.ALL);
            var catalog = new MusicLibraryService(member).catalog();
            var last = catalog.get(catalog.size() - 1);
            long first = catalog.get(0).song().id();
            edt(
                    () -> {
                        f.playSong(last.song());
                        return null;
                    });
            audio(p, last.song().id());
            edt(
                    () -> {
                        p.seek(106);
                        return null;
                    });
            var video = PlaylistQueueSmoke.playing(f, first);
            System.out.println("ALL_SONGS_LAST_TO_FIRST_PASS");
            mode(f, PlaybackQueue.Repeat.ONE);
            onlineRepeat(f, video);
            System.out.println("IFRAME_ONE_REPEAT_PASS");
            MediaTrack day6;
            try (var c = Database.open()) {
                day6 = new MediaDao().find(c, 1030232719L);
            }
            edt(
                    () -> {
                        f.playSong(day6.song());
                        return null;
                    });
            var watch = PlaylistQueueSmoke.playing(f, day6.song().id());
            if (!watch.watchMode()) {
                var currentWatch = watch;
                edt(
                        () -> {
                            PlaylistQueueSmoke.call(
                                    currentWatch, "openOfficialWatch", new Class[] {});
                            return null;
                        });
                watch = PlaylistQueueSmoke.playing(f, day6.song().id());
            }
            if (!watch.watchMode() || !watch.watchFullscreen())
                throw new IllegalStateException("Watch mode not exercised");
            onlineRepeat(f, watch);
            System.out.println("WATCH_ONE_REPEAT_PASS");
            ok = true;
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (frame != null) {
                var f = frame;
                edt(
                        () -> {
                            f.dispose();
                            return null;
                        });
            }
            if (playlist != 0) lists.delete(playlist);
            try (var c = Database.open()) {
                for (long song : songs) {
                    long
                            album =
                                    Jdbc.number(
                                            c,
                                            "SELECT album_id FROM SONG_DETAIL WHERE song_id=?",
                                            song),
                            artist =
                                    Jdbc.number(
                                            c,
                                            "SELECT artist_id FROM SONG_ARTIST WHERE song_id=?",
                                            song);
                    for (String table :
                            List.of(
                                    "SONG_FAVORITE",
                                    "SONG_CREDIT",
                                    "SONG_DETAIL",
                                    "MUSIC_CATALOG",
                                    "SONG_MEDIA",
                                    "SONG_ARTIST"))
                        Jdbc.update(c, "DELETE FROM " + table + " WHERE song_id=?", song);
                    Jdbc.update(c, "DELETE FROM SONG WHERE song_id=?", song);
                    Jdbc.update(c, "DELETE FROM ALBUM_INFO WHERE album_id=?", album);
                    Jdbc.update(c, "DELETE FROM ARTIST WHERE artist_id=?", artist);
                }
                Jdbc.update(c, "DELETE FROM MEMBERSHIP_ORDER WHERE member_id=?", member.id());
                Jdbc.update(c, "DELETE FROM MEMBER WHERE member_id=?", member.id());
            }
            for (Path copy : copies) Files.deleteIfExists(copy);
            System.out.println("MODES_SMOKE=" + (ok ? "PASS" : "FAIL"));
            System.exit(ok ? 0 : 1);
        }
    }
}
