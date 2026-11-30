package kr.ac.yumin.playlist;

import kr.ac.yumin.playlist.config.Database;
import kr.ac.yumin.playlist.dao.*;
import kr.ac.yumin.playlist.model.*;
import kr.ac.yumin.playlist.service.*;
import kr.ac.yumin.playlist.ui.*;

import java.nio.file.*;
import java.util.concurrent.*;

import javax.swing.*;

public class PlaylistQueueSmoke {
    static <T> T edt(Callable<T> j) throws Exception {
        var f = new FutureTask<T>(j);
        SwingUtilities.invokeAndWait(f);
        return f.get();
    }

    static Object field(Object o, String n) throws Exception {
        var f = o.getClass().getDeclaredField(n);
        f.setAccessible(true);
        return f.get(o);
    }

    static void call(Object o, String n, Class<?>[] types, Object... args) throws Exception {
        var m = o.getClass().getDeclaredMethod(n, types);
        m.setAccessible(true);
        m.invoke(o, args);
    }

    static OnlineVideoPanel playing(MainFrame f, long id) throws Exception {
        long end = System.currentTimeMillis() + 100000;
        while (System.currentTimeMillis() < end) {
            var p = (OnlineVideoPanel) edt(() -> field(f, "onlinePlayer"));
            if (p != null) {
                edt(
                        () -> {
                            p.mutedForTest(true);
                            return null;
                        });
                var s = p.state();
                if (p.link() != null
                        && p.link().songId() == id
                        && s.present()
                        && !s.paused()
                        && !s.ad()
                        && s.position() > .7
                        && (!p.watchMode() || p.watchFullscreen())) return p;
            }
            Thread.sleep(140);
        }
        throw new IllegalStateException("Playback timeout " + id);
    }

    static void end(OnlineVideoPanel p) throws Exception {
        edt(
                () -> {
                    p.seek(p.state().duration() - 1.1);
                    return null;
                });
    }

    public static void main(String[] args) throws Exception {
        var user =
                new LocalProfileService()
                        .resolve(
                                Files.createTempDirectory(Path.of("target"), "queue-smoke-")
                                        .resolve("profile.properties"));
        var lists = new PlaylistService(user);
        var ms = new MembershipService(user);
        MainFrame frame = null;
        long playlist = 0;
        boolean ok = false;
        try {
            playlist = lists.create("자동 재생 검증", "DB 저장 순서대로", false);
            lists.add(playlist, 1602290711L);
            lists.add(playlist, 1603382333L);
            lists.add(playlist, 1030232719L);
            lists.move(playlist, 1603382333L, -1);
            frame =
                    edt(
                            () -> {
                                Ui.theme();
                                var f = new MainFrame(user);
                                f.setVisible(true);
                                return f;
                            });
            final var f = frame;
            final long pid = playlist;
            while (edt(() -> field(f, "library")) == null) Thread.sleep(150);
            edt(
                    () -> {
                        f.playPlaylist(pid, 0);
                        return null;
                    });
            var p = playing(f, 1603382333L);
            edt(
                    () -> {
                        p.seek(59);
                        return null;
                    });
            long stop = System.currentTimeMillis() + 10000;
            while (System.currentTimeMillis() < stop && !p.state().minuteStopped())
                Thread.sleep(100);
            Thread.sleep(900);
            if (!p.state().minuteStopped()
                    || p.link().songId() != 1603382333L
                    || ((PlaybackQueue<?>) edt(() -> field(f, "queue"))).position() != 0)
                throw new IllegalStateException("Preview incorrectly advanced");
            System.out.println("FREE_PREVIEW_NO_ADVANCE_PASS");
            ms.purchase(java.util.UUID.randomUUID().toString());
            var pass = ms.status();
            edt(
                    () -> {
                        p.updatePass(pass);
                        p.togglePause();
                        return null;
                    });
            playing(f, 1603382333L);
            end(p);
            playing(f, 1602290711L);
            if (((PlaybackQueue<?>) edt(() -> field(f, "queue"))).position() != 1)
                throw new IllegalStateException("Wrong DB order");
            System.out.println("PLAYLIST_AUTO_NEXT_DB_ORDER_PASS");
            end(p);
            playing(f, 1030232719L);
            System.out.println("WATCH_CONTEXT_AUTO_NEXT_PASS");
            edt(
                    () -> {
                        call(f, "skip", new Class[] {int.class}, -1);
                        return null;
                    });
            playing(f, 1602290711L);
            edt(
                    () -> {
                        call(f, "skip", new Class[] {int.class}, 1);
                        return null;
                    });
            playing(f, 1030232719L);
            System.out.println("PLAYLIST_PREVIOUS_NEXT_PASS");
            edt(
                    () -> {
                        ((PlaybackQueue<?>) field(f, "queue")).repeat(PlaybackQueue.Repeat.OFF);
                        return null;
                    });
            end(p);
            long last = System.currentTimeMillis() + 10000;
            while (System.currentTimeMillis() < last && !p.state().ended()) Thread.sleep(100);
            if (!p.state().ended()) throw new IllegalStateException("No ended event");
            Thread.sleep(1800);
            if (p.link().songId() != 1030232719L
                    || ((PlaybackQueue<?>) edt(() -> field(f, "queue"))).position() != 2)
                throw new IllegalStateException("Last song looped");
            System.out.println("LAST_TRACK_STOP_PASS");
            edt(
                    () -> {
                        ((PlaybackQueue<?>) field(f, "queue")).repeat(PlaybackQueue.Repeat.ALL);
                        return null;
                    });
            Song original;
            long next;
            try (var c = Database.open()) {
                original = new MediaDao().find(c, 1602290711L).song();
                next = new MediaDao().catalog(c).get(1).song().id();
            }
            edt(
                    () -> {
                        f.playSong(original);
                        return null;
                    });
            playing(f, 1602290711L);
            end(p);
            playing(f, next);
            System.out.println("ALL_SONGS_AUTO_NEXT_PASS");
            ok = true;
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
                Jdbc.update(c, "DELETE FROM MEMBERSHIP_ORDER WHERE member_id=?", user.id());
                Jdbc.update(c, "DELETE FROM MEMBER WHERE member_id=?", user.id());
            }
            System.out.println("QUEUE_SMOKE=" + (ok ? "PASS" : "FAIL"));
            System.exit(ok ? 0 : 1);
        }
    }
}
