package kr.ac.yumin.playlist.ui;

import kr.ac.yumin.playlist.model.Member;
import kr.ac.yumin.playlist.service.*;

import java.awt.*;
import java.nio.file.Path;
import java.util.function.Consumer;

import javax.swing.*;
import javax.swing.filechooser.FileNameExtensionFilter;

/** Required music metadata is checked before copying the selected file or writing any DB row. */
public final class MusicUploadDialog extends JDialog {
    private final JTextField title = new JTextField(),
            artist = new JTextField(),
            album = new JTextField(),
            genre = new JTextField(),
            releaseDate = new JTextField(),
            lyricist = new JTextField(),
            composer = new JTextField(),
            arranger = new JTextField();
    private final JComboBox<String> albumType =
            new JComboBox<>(new String[] {"싱글", "EP", "정규", "OST", "기타"});
    private final JTextArea description = new JTextArea(5, 30);
    private final JLabel filename = Ui.muted("선택된 파일 없음");
    private final JLabel error = Ui.text(" ", 12, false);
    private final MusicUploadService service;
    private final Consumer<String> uploaded;
    private Path source;

    public MusicUploadDialog(Window owner, Member member, Consumer<String> uploaded) {
        super(owner, "음악 업로드", ModalityType.APPLICATION_MODAL);
        this.service = new MusicUploadService(member);
        this.uploaded = uploaded;
        JPanel root = Ui.padded(25);
        JPanel heading = Ui.column();
        heading.add(Ui.heading("내 음악 업로드"));
        heading.add(Box.createVerticalStrut(9));
        heading.add(Ui.muted("모든 항목을 작성해야 보관함에 등록할 수 있어요."));
        root.add(heading, BorderLayout.NORTH);
        JPanel body = Ui.column();
        body.setBorder(BorderFactory.createEmptyBorder(16, 0, 6, 0));
        JPanel file = new JPanel(new BorderLayout(12, 8));
        file.setAlignmentX(Component.LEFT_ALIGNMENT);
        file.setBorder(
                BorderFactory.createCompoundBorder(
                        BorderFactory.createLineBorder(new Color(230, 227, 235)),
                        BorderFactory.createEmptyBorder(15, 15, 15, 15)));
        file.add(Ui.text("음원 파일 * · MP3, 최대 100MB", 14, true), BorderLayout.NORTH);
        file.add(filename, BorderLayout.CENTER);
        file.add(Ui.button("MP3 선택", this::chooseFile), BorderLayout.EAST);
        file.setMaximumSize(new Dimension(Integer.MAX_VALUE, 80));
        body.add(file);
        body.add(Box.createVerticalStrut(18));
        JPanel grid = new JPanel(new GridLayout(0, 2, 20, 15));
        grid.setAlignmentX(Component.LEFT_ALIGNMENT);
        grid.add(field("곡 제목 *", title));
        grid.add(field("아티스트 *", artist));
        grid.add(field("앨범명 *", album));
        grid.add(field("앨범 유형 *", albumType));
        grid.add(field("장르 *", genre));
        grid.add(field("발매일 *  ·  YYYY-MM-DD", releaseDate));
        grid.add(field("작사 *", lyricist));
        grid.add(field("작곡 *", composer));
        grid.add(field("편곡 *", arranger));
        grid.add(Ui.muted("해당하지 않는 크레딧은 ‘해당 없음’으로 작성하세요."));
        grid.setMaximumSize(new Dimension(Integer.MAX_VALUE, 335));
        body.add(grid);
        body.add(Box.createVerticalStrut(18));
        description.setLineWrap(true);
        description.setWrapStyleWord(true);
        JPanel desc = field("곡 설명 *  ·  최대 2,000자", new JScrollPane(description));
        desc.setMaximumSize(new Dimension(Integer.MAX_VALUE, 135));
        body.add(desc);
        body.add(Box.createVerticalStrut(12));
        body.add(Ui.muted("MP3 최대 100MB · 파일과 곡 정보는 이 PC의 개인 보관함에 저장됩니다."));
        root.add(Ui.scroll(body), BorderLayout.CENTER);
        error.setForeground(Ui.ACCENT);
        var clearError =
                new javax.swing.event.DocumentListener() {
                    public void insertUpdate(javax.swing.event.DocumentEvent e) {
                        error.setText(" ");
                    }

                    public void removeUpdate(javax.swing.event.DocumentEvent e) {
                        error.setText(" ");
                    }

                    public void changedUpdate(javax.swing.event.DocumentEvent e) {
                        error.setText(" ");
                    }
                };
        for (var input :
                new javax.swing.text.JTextComponent[] {
                    title,
                    artist,
                    album,
                    genre,
                    releaseDate,
                    lyricist,
                    composer,
                    arranger,
                    description
                }) input.getDocument().addDocumentListener(clearError);
        JPanel bottom = new JPanel(new BorderLayout(8, 12));
        bottom.add(error, BorderLayout.NORTH);
        bottom.add(
                Ui.row(Ui.quiet("취소", this::dispose), Ui.primary("음악 업로드", this::submit)),
                BorderLayout.EAST);
        root.add(bottom, BorderLayout.SOUTH);
        setContentPane(root);
        releaseDate.putClientProperty("JTextField.placeholderText", "예: 2026-11-30");
        genre.putClientProperty("JTextField.placeholderText", "예: 발라드, 댄스, 인디");
        setSize(850, 850);
        setMinimumSize(new Dimension(740, 650));
        setLocationRelativeTo(owner);
    }

    private JPanel field(String label, JComponent input) {
        JPanel p = new JPanel(new BorderLayout(0, 7));
        p.setAlignmentX(Component.LEFT_ALIGNMENT);
        p.add(Ui.text(label, 12, true), BorderLayout.NORTH);
        p.add(input, BorderLayout.CENTER);
        if (input instanceof JTextField || input instanceof JComboBox<?>)
            input.setPreferredSize(new Dimension(250, 35));
        return p;
    }

    private void chooseFile() {
        JFileChooser chooser = new JFileChooser();
        chooser.setDialogTitle("업로드할 MP3 파일 선택");
        chooser.setAcceptAllFileFilterUsed(false);
        chooser.setFileFilter(new FileNameExtensionFilter("MP3 음원 (*.mp3)", "mp3"));
        if (chooser.showOpenDialog(this) == JFileChooser.APPROVE_OPTION) {
            source = chooser.getSelectedFile().toPath();
            filename.setText(source.getFileName().toString());
            error.setText(" ");
        }
    }

    private void submit() {
        final MusicUploadService.Draft draft;
        try {
            draft =
                    MusicUploadService.validate(
                            new MusicUploadService.Draft(
                                    title.getText(),
                                    artist.getText(),
                                    album.getText(),
                                    (String) albumType.getSelectedItem(),
                                    genre.getText(),
                                    releaseDate.getText(),
                                    description.getText(),
                                    lyricist.getText(),
                                    composer.getText(),
                                    arranger.getText()));
            if (source == null) throw new AppException("업로드할 MP3 파일을 선택해 주세요.");
        } catch (AppException e) {
            error.setText(e.getMessage());
            return;
        }
        error.setText("음원을 확인하고 보관함에 등록하고 있습니다…");
        Path selected = source;
        Ui.work(
                this,
                () -> {
                    try {
                        return new Result(service.upload(draft, selected), null);
                    } catch (Exception e) {
                        return new Result(0, e);
                    }
                },
                result -> {
                    if (result.error() != null) {
                        error.setText("등록하지 못했습니다. 파일과 입력 내용을 확인해 주세요.");
                        Ui.error(this, result.error());
                        return;
                    }
                    dispose();
                    uploaded.accept(draft.title());
                });
    }

    private record Result(long id, Exception error) {}
}
