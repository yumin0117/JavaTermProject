package kr.ac.yumin.playlist;

import static org.junit.jupiter.api.Assertions.*;

import kr.ac.yumin.playlist.model.PlaybackQueue;

import org.junit.jupiter.api.Test;

import java.util.*;

class PlaybackQueueTest {
    @Test
    void defaultAllRepeatWrapsFromLastToFirstAndPreviousWrapsBack() {
        var q = new PlaybackQueue<String>();
        q.start(List.of("a", "b", "c"), 2);
        assertEquals(PlaybackQueue.Repeat.ALL, q.repeat());
        assertEquals("a", q.next(true).orElseThrow());
        assertEquals("c", q.previous().orElseThrow());
    }

    @Test
    void oneRepeatOnlyAffectsAutomaticAdvanceAndOffStopsAtBoundary() {
        var q = new PlaybackQueue<String>();
        q.start(List.of("a", "b"), 0);
        q.cycleRepeat();
        assertEquals(PlaybackQueue.Repeat.ONE, q.repeat());
        assertEquals("a", q.next(true).orElseThrow());
        assertEquals("b", q.next(false).orElseThrow());
        assertEquals("a", q.next(false).orElseThrow());
        q.cycleRepeat();
        assertEquals(PlaybackQueue.Repeat.OFF, q.repeat());
        assertEquals("b", q.next(true).orElseThrow());
        assertTrue(q.next(true).isEmpty());
        assertEquals("b", q.current().orElseThrow());
        q.cycleRepeat();
        assertEquals("a", q.next(true).orElseThrow());
    }

    @Test
    void shuffleKeepsCurrentVisitsAllSongsAndRestoresSavedOrder() {
        var q = new PlaybackQueue<String>(new Random(17));
        var saved = List.of("a", "b", "c", "d", "e");
        q.start(saved, 2);
        q.toggleShuffle();
        assertTrue(q.shuffled());
        assertEquals("c", q.current().orElseThrow());
        var cycle = new ArrayList<String>();
        cycle.add(q.current().orElseThrow());
        for (int i = 1; i < saved.size(); i++) cycle.add(q.next(true).orElseThrow());
        assertEquals(new HashSet<>(saved), new HashSet<>(cycle));
        assertEquals(saved.size(), new HashSet<>(cycle).size());
        String last = q.current().orElseThrow();
        assertNotEquals(last, q.next(true).orElseThrow());
        String current = q.current().orElseThrow();
        q.toggleShuffle();
        assertEquals(saved, q.order());
        assertEquals(current, q.current().orElseThrow());
        assertEquals(saved.indexOf(current), q.position());
    }

    @Test
    void settingsSurviveChangingQueuesAndSingleSongCanRepeat() {
        var q = new PlaybackQueue<String>();
        q.toggleShuffle();
        q.repeat(PlaybackQueue.Repeat.ONE);
        q.start(List.of("a", "b"), 1);
        q.start(List.of("x"), 0);
        assertTrue(q.shuffled());
        assertEquals(PlaybackQueue.Repeat.ONE, q.repeat());
        assertEquals("x", q.next(true).orElseThrow());
        q.repeat(PlaybackQueue.Repeat.ALL);
        assertEquals("x", q.next(true).orElseThrow());
    }

    @Test
    void emptyQueueAndRepeatOffNeverInventAPlayableTrack() {
        var q = new PlaybackQueue<String>();
        assertTrue(q.next(true).isEmpty());
        assertTrue(q.previous().isEmpty());
        q.start(List.of(), 0);
        assertEquals(-1, q.position());
        q.start(List.of("a"), 0);
        q.repeat(PlaybackQueue.Repeat.OFF);
        assertTrue(q.next(true).isEmpty());
        assertTrue(q.previous().isEmpty());
    }
}
