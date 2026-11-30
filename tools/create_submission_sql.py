from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCES = [
    '01_original_schema_and_seed.sql',
    '02_add_sequence.sql',
    '06_music_and_membership.sql',
    '08_melon_chart.sql',
    '09_melon_snapshot.sql',
    '10_catalog_album_favorites.sql',
    '16_catalog_visibility.sql',
    '20_music_upload.sql',
    '11_library_facts_snapshot.sql',
    '13_youtube_player.sql',
    '14_youtube_links.sql',
    '17_playback_repairs.sql',
    '19_original_track_fix.sql',
]

parts = [
    '-- JavaTermProject: 빈 Oracle 실습 스키마 전용 통합 설치 SQL',
    '-- SQL Developer에서 UTF-8로 열고 F5(스크립트 실행)를 사용한다.',
    '-- 기존 프로젝트 테이블이 있는 계정에서는 실행하지 않는다.',
    '-- SQL Developer 마법사 원본 내보내기는 21번 파일에 별도로 보존한다.',
    'SET DEFINE OFF',
    'WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK',
]
for index, name in enumerate(SOURCES):
    source = (ROOT / 'sql' / name).read_text(encoding='utf-8-sig')
    parts.extend(['', '-- Source: ' + name, '\n'.join(line.rstrip() for line in source.splitlines())])
    if index == 0:
        parts.append('COMMIT;')
parts.extend(['', 'COMMIT;', 'PROMPT JavaTermProject setup completed.', ''])
out = ROOT / 'sql/22_full_setup.sql'
out.write_text('\n'.join(parts), encoding='utf-8')
print(out)
