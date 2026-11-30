package kr.ac.yumin.playlist.model;

import java.util.*;

public final class PlaybackQueue<T> {
    public enum Repeat {
        ALL,
        ONE,
        OFF
    }

    private final Random random;
    private List<T> original = List.of(), order = List.of();
    private int position = -1;
    private boolean shuffle;
    private Repeat repeat = Repeat.ALL;

    public PlaybackQueue() {
        this(new Random());
    }

    public PlaybackQueue(Random random) {
        this.random = Objects.requireNonNull(random);
    }

    public void start(List<T> items, int first) {
        List<T> source = List.copyOf(items);
        if (source.isEmpty()) {
            original = order = source;
            position = -1;
            return;
        }
        Objects.checkIndex(first, source.size());
        original = source;
        order = source;
        position = first;
        if (shuffle) shuffleKeepingCurrent();
    }

    public Optional<T> current() {
        return position < 0 ? Optional.empty() : Optional.of(order.get(position));
    }

    public List<T> order() {
        return order;
    }

    public int position() {
        return position;
    }

    public boolean shuffled() {
        return shuffle;
    }

    public Repeat repeat() {
        return repeat;
    }

    public void repeat(Repeat value) {
        repeat = Objects.requireNonNull(value);
    }

    public void cycleRepeat() {
        repeat =
                switch (repeat) {
                    case ALL -> Repeat.ONE;
                    case ONE -> Repeat.OFF;
                    case OFF -> Repeat.ALL;
                };
    }

    public void toggleShuffle() {
        shuffle = !shuffle;
        if (order.isEmpty()) return;
        if (shuffle) shuffleKeepingCurrent();
        else {
            T current = order.get(position);
            order = original;
            position = original.indexOf(current);
        }
    }

    private void shuffleKeepingCurrent() {
        T current = order.get(position);
        List<T> remaining = new ArrayList<>(original);
        remaining.remove(current);
        Collections.shuffle(remaining, random);
        remaining.add(0, current);
        order = List.copyOf(remaining);
        position = 0;
    }

    public Optional<T> next(boolean automatic) {
        if (order.isEmpty()) return Optional.empty();
        if (automatic && repeat == Repeat.ONE) return current();
        if (position + 1 < order.size()) {
            position++;
            return current();
        }
        if (repeat == Repeat.OFF) return Optional.empty();
        if (shuffle) {
            T last = order.get(position);
            List<T> next = new ArrayList<>(original);
            Collections.shuffle(next, random);
            if (next.size() > 1 && next.get(0).equals(last))
                Collections.swap(next, 0, 1 + random.nextInt(next.size() - 1));
            order = List.copyOf(next);
        }
        position = 0;
        return current();
    }

    public Optional<T> previous() {
        if (order.isEmpty()) return Optional.empty();
        if (position > 0) position--;
        else if (repeat != Repeat.OFF) position = order.size() - 1;
        else return Optional.empty();
        return current();
    }
}
