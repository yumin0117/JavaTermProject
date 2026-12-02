SET DEFINE OFF;

UPDATE SONG_VIDEO
SET youtube_video_id='JJx_WQXOeK0',
    youtube_title='꿈꾸던 어른이 되었나요?',
    channel_name='MEOMURU - Topic',
    video_kind='AUDIO',
    match_status='PLAYABLE',
    checked_at=SYSTIMESTAMP
WHERE song_id=1602290711
    AND (youtube_video_id IS NULL OR youtube_video_id IN('JAAO28EnvHM','JJx_WQXOeK0'));

UPDATE SONG
SET duration_seconds=207
WHERE song_id=1602290711;
COMMIT;
