SET DEFINE OFF;

MERGE INTO ARTIST d
USING(SELECT 2004828712 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='머무르'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'머무르','미확인');

MERGE INTO SONG d
USING(SELECT 1602290711 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='꿈꾸던 어른이 되었나요?',
        album_title='꿈꾸던 어른이 되었나요?'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'꿈꾸던 어른이 되었나요?','꿈꾸던 어른이 되었나요?');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602290711 s,2004828712 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1603712834 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='With',
        album_title='PULSE'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'With','PULSE');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603712834 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2004531271 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='A2O'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'A2O','미확인');

MERGE INTO ARTIST d
USING(SELECT 2005217450 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='A2O LITE'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'A2O LITE','미확인');

MERGE INTO SONG d
USING(SELECT 1603382333 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='NEON',
        album_title='NEON'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'NEON','NEON');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603382333 s,2004531271 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO SONG_ARTIST d
USING(SELECT 1603382333 s,2005217450 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003743525 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='아일릿(ILLIT)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'아일릿(ILLIT)','미확인');

MERGE INTO SONG d
USING(SELECT 1603709840 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='체포하겠어',
        album_title='BREAK EVEN'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'체포하겠어','BREAK EVEN');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603709840 s,2003743525 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000727818 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='베스티'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'베스티','미확인');

MERGE INTO SONG d
USING(SELECT 1004277838 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='연애의 조건 (Love Options)',
        album_title='연애의 조건'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'연애의 조건 (Love Options)','연애의 조건');

MERGE INTO SONG_ARTIST d
USING(SELECT 1004277838 s,2000727818 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1037928381 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='LOVE ATTACK',
        album_title='SCENEDROME'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'LOVE ATTACK','SCENEDROME');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037928381 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2001050107 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='소연 (SOYEON)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'소연 (SOYEON)','미확인');

MERGE INTO SONG d
USING(SELECT 1602862199 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='퇴사할게여 (Narr. 기안84)',
        album_title='끝내주는 인생'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'퇴사할게여 (Narr. 기안84)','끝내주는 인생');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602862199 s,2001050107 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1603712835 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='백화요란 (Inside Out)',
        album_title='PULSE'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'백화요란 (Inside Out)','PULSE');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603712835 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1039231685 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Deja Vu',
        album_title='Dearest'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Deja Vu','Dearest');

MERGE INTO SONG_ARTIST d
USING(SELECT 1039231685 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002645970 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='최유리'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'최유리','미확인');

MERGE INTO SONG d
USING(SELECT 1036985781 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='생각을 멈추다 보면',
        album_title='생각을 멈추다 보면'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'생각을 멈추다 보면','생각을 멈추다 보면');

MERGE INTO SONG_ARTIST d
USING(SELECT 1036985781 s,2002645970 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000198094 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='BIGBANG (빅뱅)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'BIGBANG (빅뱅)','미확인');

MERGE INTO SONG d
USING(SELECT 1604028779 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='기립 (GiiiRIP)',
        album_title='기립 (GiiiRIP)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'기립 (GiiiRIP)','기립 (GiiiRIP)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1604028779 s,2000198094 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1602450078 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Pretty Girl',
        album_title='Pretty Girl - Special Single'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Pretty Girl','Pretty Girl - Special Single');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602450078 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000960251 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='아이오아이 (I.O.I)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'아이오아이 (I.O.I)','미확인');

MERGE INTO SONG d
USING(SELECT 1602024048 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='갑자기',
        album_title='I.O.I 3rd MINI ALBUM [I.O.I : LOOP]'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'갑자기','I.O.I 3rd MINI ALBUM [I.O.I : LOOP]');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602024048 s,2000960251 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003055146 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='IVE (아이브)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'IVE (아이브)','미확인');

MERGE INTO SONG d
USING(SELECT 1603448999 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Looks Can Kill',
        album_title='Looks Can Kill'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Looks Can Kill','Looks Can Kill');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603448999 s,2003055146 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002086047 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='WOODZ'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'WOODZ','미확인');

MERGE INTO SONG d
USING(SELECT 1036397952 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Drowning',
        album_title='OO-LI'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Drowning','OO-LI');

MERGE INTO SONG_ARTIST d
USING(SELECT 1036397952 s,2002086047 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002398260 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='ATEEZ(에이티즈)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'ATEEZ(에이티즈)','미확인');

MERGE INTO SONG d
USING(SELECT 1602322595 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='BAD',
        album_title='GOLDEN HOUR : Part.5'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'BAD','GOLDEN HOUR : Part.5');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602322595 s,2002398260 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000674710 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='Crush'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'Crush','미확인');

MERGE INTO SONG d
USING(SELECT 1603538665 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='삐그덕 (Feat. 아이유)',
        album_title='삐그덕 (Feat. 아이유)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'삐그덕 (Feat. 아이유)','삐그덕 (Feat. 아이유)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603538665 s,2000674710 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2004491260 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='CORTIS (코르티스)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'CORTIS (코르티스)','미확인');

MERGE INTO SONG d
USING(SELECT 1601807965 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='REDRED',
        album_title='GREENGREEN'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'REDRED','GREENGREEN');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601807965 s,2004491260 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000236797 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='태연 (TAEYEON)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'태연 (TAEYEON)','미확인');

MERGE INTO SONG d
USING(SELECT 1602377105 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='만찬가',
        album_title='J-POP REMAKE Vol.1'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'만찬가','J-POP REMAKE Vol.1');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602377105 s,2000236797 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000712452 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='AKMU (악뮤)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'AKMU (악뮤)','미확인');

MERGE INTO SONG d
USING(SELECT 1032061975 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='어떻게 이별까지 사랑하겠어, 널 사랑하는 거지',
        album_title='항해'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'어떻게 이별까지 사랑하겠어, 널 사랑하는 거지','항해');

MERGE INTO SONG_ARTIST d
USING(SELECT 1032061975 s,2000712452 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1601719493 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Runaway',
        album_title='Runaway'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Runaway','Runaway');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601719493 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000756531 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='화사 (HWASA)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'화사 (HWASA)','미확인');

MERGE INTO SONG d
USING(SELECT 1600287375 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Good Goodbye',
        album_title='Good Goodbye'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Good Goodbye','Good Goodbye');

MERGE INTO SONG_ARTIST d
USING(SELECT 1600287375 s,2000756531 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000699632 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='로이킴'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'로이킴','미확인');

MERGE INTO SONG d
USING(SELECT 1038104031 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='내게 사랑이 뭐냐고 물어본다면',
        album_title='내게 사랑이 뭐냐고 물어본다면'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'내게 사랑이 뭐냐고 물어본다면','내게 사랑이 뭐냐고 물어본다면');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038104031 s,2000699632 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003080810 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='한로로'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'한로로','미확인');

MERGE INTO SONG d
USING(SELECT 1036730261 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='사랑하게 될 거야',
        album_title='이상비행'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'사랑하게 될 거야','이상비행');

MERGE INTO SONG_ARTIST d
USING(SELECT 1036730261 s,2003080810 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003743525 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='아일릿(ILLIT)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'아일릿(ILLIT)','미확인');

MERGE INTO SONG d
USING(SELECT 1601899271 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='It′s Me',
        album_title='MAMIHLAPINATAPAI'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'It′s Me','MAMIHLAPINATAPAI');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601899271 s,2003743525 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000003305 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='성시경'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'성시경','미확인');

MERGE INTO SONG d
USING(SELECT 1004446485 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='너의 모든 순간',
        album_title='별에서 온 그대 OST Part.7'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'너의 모든 순간','별에서 온 그대 OST Part.7');

MERGE INTO SONG_ARTIST d
USING(SELECT 1004446485 s,2000003305 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000198094 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='BIGBANG (빅뱅)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'BIGBANG (빅뱅)','미확인');

MERGE INTO SONG d
USING(SELECT 1602839323 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='BiiiG',
        album_title='BiiiG'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'BiiiG','BiiiG');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602839323 s,2000198094 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000712452 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='AKMU (악뮤)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'AKMU (악뮤)','미확인');

MERGE INTO SONG d
USING(SELECT 1601719416 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='기쁨, 슬픔, 아름다운 마음',
        album_title='개화'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'기쁨, 슬픔, 아름다운 마음','개화');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601719416 s,2000712452 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1603712833 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Finest Thing',
        album_title='PULSE'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Finest Thing','PULSE');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603712833 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1037928383 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Pinball',
        album_title='SCENEDROME'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Pinball','SCENEDROME');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037928383 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000236815 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='다비치'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'다비치','미확인');

MERGE INTO SONG d
USING(SELECT 1600299706 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='타임캡슐',
        album_title='타임캡슐'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'타임캡슐','타임캡슐');

MERGE INTO SONG_ARTIST d
USING(SELECT 1600299706 s,2000236815 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000672853 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='도경수(D.O.)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'도경수(D.O.)','미확인');

MERGE INTO SONG d
USING(SELECT 1037473973 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Popcorn',
        album_title='성장 - THE 3RD MINI ALBUM'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Popcorn','성장 - THE 3RD MINI ALBUM');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037473973 s,2000672853 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003080810 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='한로로'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'한로로','미확인');

MERGE INTO SONG d
USING(SELECT 1039504779 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='0+0',
        album_title='자몽살구클럽'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'0+0','자몽살구클럽');

MERGE INTO SONG_ARTIST d
USING(SELECT 1039504779 s,2003080810 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002899555 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='aespa'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'aespa','미확인');

MERGE INTO SONG d
USING(SELECT 1602115220 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='LEMONADE',
        album_title='LEMONADE - The 2nd Album'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'LEMONADE','LEMONADE - The 2nd Album');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602115220 s,2002899555 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000006984 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='G-DRAGON'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'G-DRAGON','미확인');

MERGE INTO SONG d
USING(SELECT 1038242510 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='HOME SWEET HOME (feat. 태양, 대성)',
        album_title='HOME SWEET HOME (feat. 태양, 대성)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'HOME SWEET HOME (feat. 태양, 대성)','HOME SWEET HOME (feat. 태양, 대성)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038242510 s,2000006984 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000735094 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='김나영'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'김나영','미확인');

MERGE INTO SONG d
USING(SELECT 1033411344 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='봄 내음보다 너를',
        album_title='봄 내음보다 너를'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'봄 내음보다 너를','봄 내음보다 너를');

MERGE INTO SONG_ARTIST d
USING(SELECT 1033411344 s,2000735094 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000673033 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='우디 (Woody)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'우디 (Woody)','미확인');

MERGE INTO SONG d
USING(SELECT 1038733032 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='어제보다 슬픈 오늘',
        album_title='어제보다 슬픈 오늘'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'어제보다 슬픈 오늘','어제보다 슬픈 오늘');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038733032 s,2000673033 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002399724 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='YENA (최예나)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'YENA (최예나)','미확인');

MERGE INTO SONG d
USING(SELECT 1601479669 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='캐치 캐치',
        album_title='LOVE CATCHER'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'캐치 캐치','LOVE CATCHER');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601479669 s,2002399724 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2004096106 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='Hearts2Hearts (하츠투하츠)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'Hearts2Hearts (하츠투하츠)','미확인');

MERGE INTO SONG d
USING(SELECT 1601332163 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='RUDE!',
        album_title='RUDE!'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'RUDE!','RUDE!');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601332163 s,2004096106 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000994944 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='임영웅'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'임영웅','미확인');

MERGE INTO SONG d
USING(SELECT 1034061322 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='사랑은 늘 도망가',
        album_title='신사와 아가씨 OST Part.2'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'사랑은 늘 도망가','신사와 아가씨 OST Part.2');

MERGE INTO SONG_ARTIST d
USING(SELECT 1034061322 s,2000994944 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1603712836 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='MEME',
        album_title='PULSE'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'MEME','PULSE');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603712836 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000672288 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='이창섭'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'이창섭','미확인');

MERGE INTO SONG d
USING(SELECT 1037228861 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='천상연',
        album_title='천상연 (웹툰 ''선녀외전'' X 이창섭 (LEE CHANGSUB))'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'천상연','천상연 (웹툰 ''선녀외전'' X 이창섭 (LEE CHANGSUB))');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037228861 s,2000672288 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002243398 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='너드커넥션 (Nerd Connection)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'너드커넥션 (Nerd Connection)','미확인');

MERGE INTO SONG d
USING(SELECT 1036699489 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='그대만 있다면 (여름날 우리 X 너드커넥션 (Nerd Connection))',
        album_title='그대만 있다면 (여름날 우리 X 너드커넥션 (Nerd Connection))'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'그대만 있다면 (여름날 우리 X 너드커넥션 (Nerd Connection))','그대만 있다면 (여름날 우리 X 너드커넥션 (Nerd Connection))');

MERGE INTO SONG_ARTIST d
USING(SELECT 1036699489 s,2002243398 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000752425 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='폴킴'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'폴킴','미확인');

MERGE INTO SONG d
USING(SELECT 1030962526 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='모든 날, 모든 순간 (Every day, Every Moment)',
        album_title='''키스 먼저 할까요?'' OST Part.3'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'모든 날, 모든 순간 (Every day, Every Moment)','''키스 먼저 할까요?'' OST Part.3');

MERGE INTO SONG_ARTIST d
USING(SELECT 1030962526 s,2000752425 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000712452 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='AKMU (악뮤)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'AKMU (악뮤)','미확인');

MERGE INTO SONG d
USING(SELECT 1601719413 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='소문의 낙원',
        album_title='개화'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'소문의 낙원','개화');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601719413 s,2000712452 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003709231 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='RESCENE (리센느)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'RESCENE (리센느)','미확인');

MERGE INTO SONG d
USING(SELECT 1603712837 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Dragon',
        album_title='PULSE'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Dragon','PULSE');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603712837 s,2003709231 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003207401 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='PLAVE'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'PLAVE','미확인');

MERGE INTO SONG d
USING(SELECT 1600791038 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='이 밤을 빌려 말해요',
        album_title='이 밤을 빌려 말해요 (오늘 밤, 세계에서 이 사랑이 사라진다 해도 X PLAVE)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'이 밤을 빌려 말해요','이 밤을 빌려 말해요 (오늘 밤, 세계에서 이 사랑이 사라진다 해도 X PLAVE)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1600791038 s,2003207401 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003186091 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='조째즈'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'조째즈','미확인');

MERGE INTO SONG d
USING(SELECT 1038429074 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='모르시나요(PROD.로코베리)',
        album_title='모르시나요'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'모르시나요(PROD.로코베리)','모르시나요');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038429074 s,2003186091 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000640634 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='진영 (GOT7)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'진영 (GOT7)','미확인');

MERGE INTO SONG d
USING(SELECT 1601983813 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='외사랑 (feat. 최유리)',
        album_title='Said & Done'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'외사랑 (feat. 최유리)','Said & Done');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601983813 s,2000640634 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003070786 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='NMIXX'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'NMIXX','미확인');

MERGE INTO SONG d
USING(SELECT 1600243411 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Blue Valentine',
        album_title='Blue Valentine'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Blue Valentine','Blue Valentine');

MERGE INTO SONG_ARTIST d
USING(SELECT 1600243411 s,2003070786 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002744750 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='BIG Naughty (서동현)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'BIG Naughty (서동현)','미확인');

MERGE INTO SONG d
USING(SELECT 1602939768 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='노스탈지아',
        album_title='노스탈지아'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'노스탈지아','노스탈지아');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602939768 s,2002744750 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003752136 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='이클립스 (ECLIPSE)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'이클립스 (ECLIPSE)','미확인');

MERGE INTO SONG d
USING(SELECT 1037390939 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='소나기',
        album_title='선재 업고 튀어 OST Part 1'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'소나기','선재 업고 튀어 OST Part 1');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037390939 s,2003752136 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000772253 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='잔나비'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'잔나비','미확인');

MERGE INTO SONG d
USING(SELECT 1031666417 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='주저하는 연인들을 위해',
        album_title='전설'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'주저하는 연인들을 위해','전설');

MERGE INTO SONG_ARTIST d
USING(SELECT 1031666417 s,2000772253 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000738480 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='박재정'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'박재정','미확인');

MERGE INTO SONG d
USING(SELECT 1036382580 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='헤어지자 말해요',
        album_title='1집 Alone'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'헤어지자 말해요','1집 Alone');

MERGE INTO SONG_ARTIST d
USING(SELECT 1036382580 s,2000738480 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000712453 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='이찬혁'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'이찬혁','미확인');

MERGE INTO SONG d
USING(SELECT 1039307948 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='멸종위기사랑',
        album_title='EROS'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'멸종위기사랑','EROS');

MERGE INTO SONG_ARTIST d
USING(SELECT 1039307948 s,2000712453 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002138620 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='이무진'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'이무진','미확인');

MERGE INTO SONG d
USING(SELECT 1038071559 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='청춘만화',
        album_title='만화 (滿花)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'청춘만화','만화 (滿花)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038071559 s,2002138620 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000995171 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='로제 (ROSÉ)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'로제 (ROSÉ)','미확인');

MERGE INTO SONG d
USING(SELECT 1038300904 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='toxic till the end',
        album_title='rosie'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'toxic till the end','rosie');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038300904 s,2000995171 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003070786 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='NMIXX'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'NMIXX','미확인');

MERGE INTO SONG d
USING(SELECT 1601879407 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Heavy Serenade',
        album_title='Heavy Serenade'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Heavy Serenade','Heavy Serenade');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601879407 s,2003070786 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000735506 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='카더가든'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'카더가든','미확인');

MERGE INTO SONG d
USING(SELECT 1033241003 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='그대 작은 나의 세상이 되어',
        album_title='부재'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'그대 작은 나의 세상이 되어','부재');

MERGE INTO SONG_ARTIST d
USING(SELECT 1033241003 s,2000735506 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2004346804 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='ALLDAY PROJECT'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'ALLDAY PROJECT','미확인');

MERGE INTO SONG d
USING(SELECT 1603175883 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='CRASH',
        album_title='CRASH'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'CRASH','CRASH');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603175883 s,2004346804 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003055146 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='IVE (아이브)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'IVE (아이브)','미확인');

MERGE INTO SONG d
USING(SELECT 1601237102 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='BANG BANG',
        album_title='REVIVE+'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'BANG BANG','REVIVE+');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601237102 s,2003055146 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000468244 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='10CM'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'10CM','미확인');

MERGE INTO SONG d
USING(SELECT 1038626852 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='너에게 닿기를',
        album_title='너에게 닿기를'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'너에게 닿기를','너에게 닿기를');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038626852 s,2000468244 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2004099078 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='KiiiKiii (키키)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'KiiiKiii (키키)','미확인');

MERGE INTO SONG d
USING(SELECT 1601013499 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='404 (New Era)',
        album_title='Delulu Pack'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'404 (New Era)','Delulu Pack');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601013499 s,2004099078 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000672375 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='방탄소년단'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'방탄소년단','미확인');

MERGE INTO SONG d
USING(SELECT 1030244931 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='봄날',
        album_title='YOU NEVER WALK ALONE'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'봄날','YOU NEVER WALK ALONE');

MERGE INTO SONG_ARTIST d
USING(SELECT 1030244931 s,2000672375 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000894864 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='DAY6 (데이식스)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'DAY6 (데이식스)','미확인');

MERGE INTO SONG d
USING(SELECT 1031927275 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='한 페이지가 될 수 있게',
        album_title='The Book of Us : Gravity'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'한 페이지가 될 수 있게','The Book of Us : Gravity');

MERGE INTO SONG_ARTIST d
USING(SELECT 1031927275 s,2000894864 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000716631 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='황가람'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'황가람','미확인');

MERGE INTO SONG d
USING(SELECT 1038123338 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='나는 반딧불',
        album_title='나는 반딧불'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'나는 반딧불','나는 반딧불');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038123338 s,2000716631 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000994944 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='임영웅'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'임영웅','미확인');

MERGE INTO SONG d
USING(SELECT 1034908740 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='우리들의 블루스',
        album_title='IM HERO'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'우리들의 블루스','IM HERO');

MERGE INTO SONG_ARTIST d
USING(SELECT 1034908740 s,2000994944 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003679688 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='TWS (투어스)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'TWS (투어스)','미확인');

MERGE INTO SONG d
USING(SELECT 1037140709 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='첫 만남은 계획대로 되지 않아',
        album_title='Sparkling Blue'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'첫 만남은 계획대로 되지 않아','Sparkling Blue');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037140709 s,2003679688 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002138620 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='이무진'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'이무진','미확인');

MERGE INTO SONG d
USING(SELECT 1037375706 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='청혼하지 않을 이유를 못 찾았어',
        album_title='청혼하지 않을 이유를 못 찾았어'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'청혼하지 않을 이유를 못 찾았어','청혼하지 않을 이유를 못 찾았어');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037375706 s,2002138620 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000261143 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='아이유'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'아이유','미확인');

MERGE INTO SONG d
USING(SELECT 1037145732 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Love wins all',
        album_title='The Winning'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Love wins all','The Winning');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037145732 s,2000261143 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002899555 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='aespa'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'aespa','미확인');

MERGE INTO SONG d
USING(SELECT 1038123332 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Whiplash',
        album_title='Whiplash - The 5th Mini Album'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Whiplash','Whiplash - The 5th Mini Album');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038123332 s,2002899555 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000994944 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='임영웅'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'임영웅','미확인');

MERGE INTO SONG d
USING(SELECT 1602951446 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='또또',
        album_title='IM HERO 10'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'또또','IM HERO 10');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602951446 s,2000994944 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000839732 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='멜로망스'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'멜로망스','미확인');

MERGE INTO SONG d
USING(SELECT 1034657844 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='사랑인가 봐',
        album_title='사랑인가 봐 (사내맞선 OST 스페셜 트랙)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'사랑인가 봐','사랑인가 봐 (사내맞선 OST 스페셜 트랙)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1034657844 s,2000839732 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000261143 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='아이유'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'아이유','미확인');

MERGE INTO SONG d
USING(SELECT 1603052340 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Dear my crazy soulmate',
        album_title='이 별로부터'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Dear my crazy soulmate','이 별로부터');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603052340 s,2000261143 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000894864 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='DAY6 (데이식스)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'DAY6 (데이식스)','미확인');

MERGE INTO SONG d
USING(SELECT 1030232719 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='예뻤어',
        album_title='Every DAY6 February'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'예뻤어','Every DAY6 February');

MERGE INTO SONG_ARTIST d
USING(SELECT 1030232719 s,2000894864 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000725987 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='정국'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'정국','미확인');

MERGE INTO SONG d
USING(SELECT 1036617841 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Seven (feat. Latto) - Clean Ver.',
        album_title='Seven (feat. Latto) - Clean Ver.'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Seven (feat. Latto) - Clean Ver.','Seven (feat. Latto) - Clean Ver.');

MERGE INTO SONG_ARTIST d
USING(SELECT 1036617841 s,2000725987 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002632253 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='투모로우바이투게더'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'투모로우바이투게더','미확인');

MERGE INTO SONG d
USING(SELECT 1603801191 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Angel Bite',
        album_title='PERFECT STORM'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Angel Bite','PERFECT STORM');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603801191 s,2002632253 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000672375 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='방탄소년단'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'방탄소년단','미확인');

MERGE INTO SONG d
USING(SELECT 1601555642 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='SWIM',
        album_title='ARIRANG'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'SWIM','ARIRANG');

MERGE INTO SONG_ARTIST d
USING(SELECT 1601555642 s,2000672375 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000672375 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='방탄소년단'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'방탄소년단','미확인');

MERGE INTO SONG d
USING(SELECT 1032872978 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Dynamite',
        album_title='Dynamite (DayTime Version)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Dynamite','Dynamite (DayTime Version)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1032872978 s,2000672375 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000995169 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='BLACKPINK'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'BLACKPINK','미확인');

MERGE INTO SONG d
USING(SELECT 1039298775 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='뛰어(JUMP)',
        album_title='뛰어(JUMP)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'뛰어(JUMP)','뛰어(JUMP)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1039298775 s,2000995169 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000724619 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='EXO'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'EXO','미확인');

MERGE INTO SONG d
USING(SELECT 1004352438 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='첫 눈',
        album_title='겨울 스페셜 앨범 ''12월의 기적 (Miracles In December)'''
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'첫 눈','겨울 스페셜 앨범 ''12월의 기적 (Miracles In December)''');

MERGE INTO SONG_ARTIST d
USING(SELECT 1004352438 s,2000724619 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2002863470 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='경서예지'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'경서예지','미확인');

MERGE INTO ARTIST d
USING(SELECT 2002739011 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='전건호'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'전건호','미확인');

MERGE INTO SONG d
USING(SELECT 1033496587 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='다정히 내 이름을 부르면',
        album_title='다정히 내 이름을 부르면 (경서예지 x 전건호)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'다정히 내 이름을 부르면','다정히 내 이름을 부르면 (경서예지 x 전건호)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1033496587 s,2002863470 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO SONG_ARTIST d
USING(SELECT 1033496587 s,2002739011 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000894864 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='DAY6 (데이식스)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'DAY6 (데이식스)','미확인');

MERGE INTO SONG d
USING(SELECT 1037323944 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='HAPPY',
        album_title='Fourever'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'HAPPY','Fourever');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037323944 s,2000894864 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003207401 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='PLAVE'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'PLAVE','미확인');

MERGE INTO SONG d
USING(SELECT 1603339939 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Star Trace',
        album_title='HYPERDRIVE'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Star Trace','HYPERDRIVE');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603339939 s,2003207401 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000994944 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='임영웅'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'임영웅','미확인');

MERGE INTO SONG d
USING(SELECT 1039765727 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='순간을 영원처럼',
        album_title='IM HERO 2'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'순간을 영원처럼','IM HERO 2');

MERGE INTO SONG_ARTIST d
USING(SELECT 1039765727 s,2000994944 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2004099078 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='KiiiKiii (키키)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'KiiiKiii (키키)','미확인');

MERGE INTO SONG d
USING(SELECT 1602732384 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Pop Off Pop Off',
        album_title='WhyKiiiKiii'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Pop Off Pop Off','WhyKiiiKiii');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602732384 s,2004099078 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003080810 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='한로로'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'한로로','미확인');

MERGE INTO SONG d
USING(SELECT 1034753369 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='입춘',
        album_title='입춘'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'입춘','입춘');

MERGE INTO SONG_ARTIST d
USING(SELECT 1034753369 s,2003080810 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2005182427 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='소녀시대-효리수 (Girls'' Generation-HRS)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'소녀시대-효리수 (Girls'' Generation-HRS)','미확인');

MERGE INTO SONG d
USING(SELECT 1602940179 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Skibidi',
        album_title='Skibidi'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Skibidi','Skibidi');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602940179 s,2005182427 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2004348386 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='HUNTR/X'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'HUNTR/X','미확인');

MERGE INTO ARTIST d
USING(SELECT 2001458723 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='EJAE'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'EJAE','미확인');

MERGE INTO ARTIST d
USING(SELECT 2002736606 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='AUDREY NUNA'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'AUDREY NUNA','미확인');

MERGE INTO ARTIST d
USING(SELECT 2002742895 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='REI AMI'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'REI AMI','미확인');

MERGE INTO ARTIST d
USING(SELECT 2004348387 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='KPop Demon Hunters Cast'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'KPop Demon Hunters Cast','미확인');

MERGE INTO SONG d
USING(SELECT 1039166708 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Golden',
        album_title='KPop Demon Hunters (Soundtrack from the Netflix Film)'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Golden','KPop Demon Hunters (Soundtrack from the Netflix Film)');

MERGE INTO SONG_ARTIST d
USING(SELECT 1039166708 s,2004348386 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO SONG_ARTIST d
USING(SELECT 1039166708 s,2001458723 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO SONG_ARTIST d
USING(SELECT 1039166708 s,2002736606 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO SONG_ARTIST d
USING(SELECT 1039166708 s,2002742895 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO SONG_ARTIST d
USING(SELECT 1039166708 s,2004348387 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000253688 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='Lady Gaga'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'Lady Gaga','미확인');

MERGE INTO ARTIST d
USING(SELECT 2000495811 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='Bruno Mars'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'Bruno Mars','미확인');

MERGE INTO SONG d
USING(SELECT 1037901626 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Die With A Smile',
        album_title='Die With A Smile'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Die With A Smile','Die With A Smile');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037901626 s,2000253688 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO SONG_ARTIST d
USING(SELECT 1037901626 s,2000495811 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2004096106 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='Hearts2Hearts (하츠투하츠)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'Hearts2Hearts (하츠투하츠)','미확인');

MERGE INTO SONG d
USING(SELECT 1602313594 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Lemon Tang',
        album_title='Lemon Tang - The 2nd Mini Album'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Lemon Tang','Lemon Tang - The 2nd Mini Album');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602313594 s,2004096106 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000894864 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='DAY6 (데이식스)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'DAY6 (데이식스)','미확인');

MERGE INTO SONG d
USING(SELECT 1037323943 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Welcome to the Show',
        album_title='Fourever'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Welcome to the Show','Fourever');

MERGE INTO SONG_ARTIST d
USING(SELECT 1037323943 s,2000894864 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003458776 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='BOYNEXTDOOR'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'BOYNEXTDOOR','미확인');

MERGE INTO SONG d
USING(SELECT 1038426197 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='오늘만 I LOVE YOU',
        album_title='오늘만 I LOVE YOU'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'오늘만 I LOVE YOU','오늘만 I LOVE YOU');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038426197 s,2003458776 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000995173 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='제니 (JENNIE)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'제니 (JENNIE)','미확인');

MERGE INTO SONG d
USING(SELECT 1038629386 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='like JENNIE',
        album_title='Ruby'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'like JENNIE','Ruby');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038629386 s,2000995173 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000792022 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='볼빨간사춘기'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'볼빨간사춘기','미확인');

MERGE INTO SONG d
USING(SELECT 1602552833 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='여름아 부탁해',
        album_title='여름아 부탁해'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'여름아 부탁해','여름아 부탁해');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602552833 s,2000792022 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000995171 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='로제 (ROSÉ)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'로제 (ROSÉ)','미확인');

MERGE INTO ARTIST d
USING(SELECT 2000495811 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='Bruno Mars'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'Bruno Mars','미확인');

MERGE INTO SONG d
USING(SELECT 1038120327 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='APT.',
        album_title='APT.'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'APT.','APT.');

MERGE INTO SONG_ARTIST d
USING(SELECT 1038120327 s,2000995171 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO SONG_ARTIST d
USING(SELECT 1038120327 s,2000495811 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000261143 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='아이유'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'아이유','미확인');

MERGE INTO SONG d
USING(SELECT 1603052339 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='이 별로부터',
        album_title='이 별로부터'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'이 별로부터','이 별로부터');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603052339 s,2000261143 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2003059851 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='이세계아이돌 (ISEGYE IDOL)'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'이세계아이돌 (ISEGYE IDOL)','미확인');

MERGE INTO SONG d
USING(SELECT 1603813508 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='REBELS',
        album_title='Across Dimensions'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'REBELS','Across Dimensions');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603813508 s,2003059851 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2000994944 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='임영웅'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'임영웅','미확인');

MERGE INTO SONG d
USING(SELECT 1602951447 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='부디 행복해질 것',
        album_title='IM HERO 10'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'부디 행복해질 것','IM HERO 10');

MERGE INTO SONG_ARTIST d
USING(SELECT 1602951447 s,2000994944 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO ARTIST d
USING(SELECT 2001066419 id FROM DUAL) x
ON(d.artist_id=x.id)
WHEN MATCHED THEN
    UPDATE SET artist_name='NCT DREAM'
WHEN NOT MATCHED THEN
    INSERT(artist_id,artist_name,country)
    VALUES(x.id,'NCT DREAM','미확인');

MERGE INTO SONG d
USING(SELECT 1603574639 id FROM DUAL) x
ON(d.song_id=x.id)
WHEN MATCHED THEN
    UPDATE SET title='Boogie Woogie',
        album_title='DREAM AFTER DREAM'
WHEN NOT MATCHED THEN
    INSERT(song_id,title,album_title)
    VALUES(x.id,'Boogie Woogie','DREAM AFTER DREAM');

MERGE INTO SONG_ARTIST d
USING(SELECT 1603574639 s,2001066419 a FROM DUAL) x
ON(d.song_id=x.s AND d.artist_id=x.a)
WHEN NOT MATCHED THEN
    INSERT(song_id,artist_id)
    VALUES(x.s,x.a);

MERGE INTO MELON_CHART d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at FROM DUAL) x
ON(d.chart_at=x.at)
WHEN NOT MATCHED THEN
    INSERT(chart_at,source_url,row_count)
    VALUES(x.at,'https://www.melon.com/chart/index.htm',100);

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,1 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602290711,
        melon_song_id=602290711,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/137/44/621/13744621_20260617115134_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602290711,
        602290711,
        'https://cdnimg.melon.co.kr/cm2/album/images/137/44/621/13744621_20260617115134_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,2 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603712834,
        melon_song_id=603712834,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603712834,
        603712834,
        'https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,3 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603382333,
        melon_song_id=603382333,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/146/44/795/14644795_20261012141441_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603382333,
        603382333,
        'https://cdnimg.melon.co.kr/cm2/album/images/146/44/795/14644795_20261012141441_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,4 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603709840,
        melon_song_id=603709840,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/150/81/373/15081373_20261026102240_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603709840,
        603709840,
        'https://cdnimg.melon.co.kr/cm2/album/images/150/81/373/15081373_20261026102240_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,5 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1004277838,
        melon_song_id=4277838,
        cover_url='https://cdnimg.melon.co.kr/cm/album/images/022/10/766/2210766_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1004277838,
        4277838,
        'https://cdnimg.melon.co.kr/cm/album/images/022/10/766/2210766_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,6 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037928381,
        melon_song_id=37928381,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/115/75/849/11575849_20240826152240_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037928381,
        37928381,
        'https://cdnimg.melon.co.kr/cm2/album/images/115/75/849/11575849_20240826152240_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,7 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602862199,
        melon_song_id=602862199,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/144/70/302/14470302_20260907113632_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602862199,
        602862199,
        'https://cdnimg.melon.co.kr/cm2/album/images/144/70/302/14470302_20260907113632_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,8 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603712835,
        melon_song_id=603712835,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603712835,
        603712835,
        'https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,9 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1039231685,
        melon_song_id=39231685,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/118/75/116/11875116_20250701165641_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1039231685,
        39231685,
        'https://cdnimg.melon.co.kr/cm2/album/images/118/75/116/11875116_20250701165641_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,10 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1036985781,
        melon_song_id=36985781,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/113/69/106/11369106_20231120180538_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1036985781,
        36985781,
        'https://cdnimg.melon.co.kr/cm2/album/images/113/69/106/11369106_20231120180538_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,11 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1604028779,
        melon_song_id=604028779,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/151/85/441/15185441_20261120095643_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1604028779,
        604028779,
        'https://cdnimg.melon.co.kr/cm2/album/images/151/85/441/15185441_20261120095643_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,12 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602450078,
        melon_song_id=602450078,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/137/88/545/13788545_20260707111659_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602450078,
        602450078,
        'https://cdnimg.melon.co.kr/cm2/album/images/137/88/545/13788545_20260707111659_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,13 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602024048,
        melon_song_id=602024048,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/99/673/13399673_20260518151131_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602024048,
        602024048,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/99/673/13399673_20260518151131_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,14 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603448999,
        melon_song_id=603448999,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/148/09/931/14809931_20261026105712_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603448999,
        603448999,
        'https://cdnimg.melon.co.kr/cm2/album/images/148/09/931/14809931_20261026105712_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,15 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1036397952,
        melon_song_id=36397952,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/111/83/506/11183506_20230426141236_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1036397952,
        36397952,
        'https://cdnimg.melon.co.kr/cm2/album/images/111/83/506/11183506_20230426141236_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,16 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602322595,
        melon_song_id=602322595,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/137/52/815/13752815_20260622141535_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602322595,
        602322595,
        'https://cdnimg.melon.co.kr/cm2/album/images/137/52/815/13752815_20260622141535_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,17 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603538665,
        melon_song_id=603538665,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/149/55/418/14955418_20261019111743_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603538665,
        603538665,
        'https://cdnimg.melon.co.kr/cm2/album/images/149/55/418/14955418_20261019111743_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,18 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601807965,
        melon_song_id=601807965,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/38/387/13338387_20260504133459_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601807965,
        601807965,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/38/387/13338387_20260504133459_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,19 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602377105,
        melon_song_id=602377105,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/137/65/551/13765551_20260626112146_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602377105,
        602377105,
        'https://cdnimg.melon.co.kr/cm2/album/images/137/65/551/13765551_20260626112146_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,20 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1032061975,
        melon_song_id=32061975,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/103/31/947/10331947_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1032061975,
        32061975,
        'https://cdnimg.melon.co.kr/cm2/album/images/103/31/947/10331947_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,21 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601719493,
        melon_song_id=601719493,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/12/413/13312413_20260406143448_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601719493,
        601719493,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/12/413/13312413_20260406143448_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,22 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1600287375,
        melon_song_id=600287375,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/121/60/000/12160000_20251014164646_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1600287375,
        600287375,
        'https://cdnimg.melon.co.kr/cm2/album/images/121/60/000/12160000_20251014164646_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,23 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038104031,
        melon_song_id=38104031,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/16/312/11616312_20241015135802_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038104031,
        38104031,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/16/312/11616312_20241015135802_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,24 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1036730261,
        melon_song_id=36730261,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/113/12/872/11312872_20230823162414_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1036730261,
        36730261,
        'https://cdnimg.melon.co.kr/cm2/album/images/113/12/872/11312872_20230823162414_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,25 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601899271,
        melon_song_id=601899271,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/62/401/13362401_20260430094059_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601899271,
        601899271,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/62/401/13362401_20260430094059_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,26 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1004446485,
        melon_song_id=4446485,
        cover_url='https://cdnimg.melon.co.kr/cm/album/images/022/32/505/2232505_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1004446485,
        4446485,
        'https://cdnimg.melon.co.kr/cm/album/images/022/32/505/2232505_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,27 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602839323,
        melon_song_id=602839323,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/144/63/127/14463127_20260819092848_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602839323,
        602839323,
        'https://cdnimg.melon.co.kr/cm2/album/images/144/63/127/14463127_20260819092848_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,28 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601719416,
        melon_song_id=601719416,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/12/398/13312398_20260406142544_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601719416,
        601719416,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/12/398/13312398_20260406142544_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,29 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603712833,
        melon_song_id=603712833,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603712833,
        603712833,
        'https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,30 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037928383,
        melon_song_id=37928383,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/115/75/849/11575849_20240826152240_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037928383,
        37928383,
        'https://cdnimg.melon.co.kr/cm2/album/images/115/75/849/11575849_20240826152240_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,31 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1600299706,
        melon_song_id=600299706,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/121/63/032/12163032_20251015164500_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1600299706,
        600299706,
        'https://cdnimg.melon.co.kr/cm2/album/images/121/63/032/12163032_20251015164500_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,32 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037473973,
        melon_song_id=37473973,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/114/77/689/11477689_20240507151429_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037473973,
        37473973,
        'https://cdnimg.melon.co.kr/cm2/album/images/114/77/689/11477689_20240507151429_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,33 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1039504779,
        melon_song_id=39504779,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/119/82/233/11982233_20250801150859_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1039504779,
        39504779,
        'https://cdnimg.melon.co.kr/cm2/album/images/119/82/233/11982233_20250801150859_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,34 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602115220,
        melon_song_id=602115220,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/84/085/13384085_20260528181046_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602115220,
        602115220,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/84/085/13384085_20260528181046_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,35 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038242510,
        melon_song_id=38242510,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/47/670/11647670_20241121150855_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038242510,
        38242510,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/47/670/11647670_20241121150855_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,36 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1033411344,
        melon_song_id=33411344,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/105/92/109/10592109_20210413181735_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1033411344,
        33411344,
        'https://cdnimg.melon.co.kr/cm2/album/images/105/92/109/10592109_20210413181735_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,37 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038733032,
        melon_song_id=38733032,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/117/56/010/11756010_20250331135525_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038733032,
        38733032,
        'https://cdnimg.melon.co.kr/cm2/album/images/117/56/010/11756010_20250331135525_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,38 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601479669,
        melon_song_id=601479669,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/129/08/035/12908035_20260309142026_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601479669,
        601479669,
        'https://cdnimg.melon.co.kr/cm2/album/images/129/08/035/12908035_20260309142026_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,39 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601332163,
        melon_song_id=601332163,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/128/69/629/12869629_20260219143819_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601332163,
        601332163,
        'https://cdnimg.melon.co.kr/cm2/album/images/128/69/629/12869629_20260219143819_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,40 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1034061322,
        melon_song_id=34061322,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/107/35/654/10735654_20211008114339_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1034061322,
        34061322,
        'https://cdnimg.melon.co.kr/cm2/album/images/107/35/654/10735654_20211008114339_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,41 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603712836,
        melon_song_id=603712836,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603712836,
        603712836,
        'https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,42 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037228861,
        melon_song_id=37228861,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/114/21/941/11421941_20240220105008_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037228861,
        37228861,
        'https://cdnimg.melon.co.kr/cm2/album/images/114/21/941/11421941_20240220105008_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,43 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1036699489,
        melon_song_id=36699489,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/113/05/759/11305759_20230814111006_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1036699489,
        36699489,
        'https://cdnimg.melon.co.kr/cm2/album/images/113/05/759/11305759_20230814111006_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,44 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1030962526,
        melon_song_id=30962526,
        cover_url='https://cdnimg.melon.co.kr/cm/album/images/101/49/492/10149492_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1030962526,
        30962526,
        'https://cdnimg.melon.co.kr/cm/album/images/101/49/492/10149492_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,45 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601719413,
        melon_song_id=601719413,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/12/398/13312398_20260406142544_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601719413,
        601719413,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/12/398/13312398_20260406142544_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,46 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603712837,
        melon_song_id=603712837,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603712837,
        603712837,
        'https://cdnimg.melon.co.kr/cm2/album/images/150/82/293/15082293_20261026170443_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,47 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1600791038,
        melon_song_id=600791038,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/124/58/320/12458320_20251226151630_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1600791038,
        600791038,
        'https://cdnimg.melon.co.kr/cm2/album/images/124/58/320/12458320_20251226151630_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,48 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038429074,
        melon_song_id=38429074,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/85/729/11685729_20250106160640_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038429074,
        38429074,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/85/729/11685729_20250106160640_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,49 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601983813,
        melon_song_id=601983813,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/88/831/13388831_20260512184549_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601983813,
        601983813,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/88/831/13388831_20260512184549_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,50 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1600243411,
        melon_song_id=600243411,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/121/49/391/12149391_20251013150421_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1600243411,
        600243411,
        'https://cdnimg.melon.co.kr/cm2/album/images/121/49/391/12149391_20251013150421_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,51 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602939768,
        melon_song_id=602939768,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/144/94/275/14494275_20260828144050_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602939768,
        602939768,
        'https://cdnimg.melon.co.kr/cm2/album/images/144/94/275/14494275_20260828144050_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,52 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037390939,
        melon_song_id=37390939,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/114/59/325/11459325_20240405171054_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037390939,
        37390939,
        'https://cdnimg.melon.co.kr/cm2/album/images/114/59/325/11459325_20240405171054_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,53 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1031666417,
        melon_song_id=31666417,
        cover_url='https://cdnimg.melon.co.kr/cm/album/images/102/60/858/10260858_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1031666417,
        31666417,
        'https://cdnimg.melon.co.kr/cm/album/images/102/60/858/10260858_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,54 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1036382580,
        melon_song_id=36382580,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/112/27/533/11227533_20230419162238_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1036382580,
        36382580,
        'https://cdnimg.melon.co.kr/cm2/album/images/112/27/533/11227533_20230419162238_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,55 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1039307948,
        melon_song_id=39307948,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/118/91/198/11891198_20250714145747_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1039307948,
        39307948,
        'https://cdnimg.melon.co.kr/cm2/album/images/118/91/198/11891198_20250714145747_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,56 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038071559,
        melon_song_id=38071559,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/08/521/11608521_20241004161722_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038071559,
        38071559,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/08/521/11608521_20241004161722_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,57 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038300904,
        melon_song_id=38300904,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/59/696/11659696_20241205141243_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038300904,
        38300904,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/59/696/11659696_20241205141243_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,58 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601879407,
        melon_song_id=601879407,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/133/57/541/13357541_20260511133217_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601879407,
        601879407,
        'https://cdnimg.melon.co.kr/cm2/album/images/133/57/541/13357541_20260511133217_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,59 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1033241003,
        melon_song_id=33241003,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/105/54/647/10554647_20210127173809_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1033241003,
        33241003,
        'https://cdnimg.melon.co.kr/cm2/album/images/105/54/647/10554647_20210127173809_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,60 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603175883,
        melon_song_id=603175883,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/145/75/403/14575403_20260922162806_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603175883,
        603175883,
        'https://cdnimg.melon.co.kr/cm2/album/images/145/75/403/14575403_20260922162806_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,61 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601237102,
        melon_song_id=601237102,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/128/45/274/12845274_20260223113048_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601237102,
        601237102,
        'https://cdnimg.melon.co.kr/cm2/album/images/128/45/274/12845274_20260223113048_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,62 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038626852,
        melon_song_id=38626852,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/117/30/411/11730411_20250306095101_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038626852,
        38626852,
        'https://cdnimg.melon.co.kr/cm2/album/images/117/30/411/11730411_20250306095101_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,63 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601013499,
        melon_song_id=601013499,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/128/06/237/12806237_20260126145002_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601013499,
        601013499,
        'https://cdnimg.melon.co.kr/cm2/album/images/128/06/237/12806237_20260126145002_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,64 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1030244931,
        melon_song_id=30244931,
        cover_url='https://cdnimg.melon.co.kr/cm/album/images/100/37/969/10037969_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1030244931,
        30244931,
        'https://cdnimg.melon.co.kr/cm/album/images/100/37/969/10037969_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,65 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1031927275,
        melon_song_id=31927275,
        cover_url='https://cdnimg.melon.co.kr/cm/album/images/103/07/346/10307346_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1031927275,
        31927275,
        'https://cdnimg.melon.co.kr/cm/album/images/103/07/346/10307346_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,66 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038123338,
        melon_song_id=38123338,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/20/541/11620541_20241018183253_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038123338,
        38123338,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/20/541/11620541_20241018183253_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,67 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1034908740,
        melon_song_id=34908740,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/109/23/444/10923444_20220502140600_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1034908740,
        34908740,
        'https://cdnimg.melon.co.kr/cm2/album/images/109/23/444/10923444_20220502140600_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,68 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037140709,
        melon_song_id=37140709,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/113/91/902/11391902_20250922111638_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037140709,
        37140709,
        'https://cdnimg.melon.co.kr/cm2/album/images/113/91/902/11391902_20250922111638_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,69 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037375706,
        melon_song_id=37375706,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/114/55/285/11455285_20240401151801_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037375706,
        37375706,
        'https://cdnimg.melon.co.kr/cm2/album/images/114/55/285/11455285_20240401151801_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,70 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037145732,
        melon_song_id=37145732,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/114/04/142/11404142_20240220141548_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037145732,
        37145732,
        'https://cdnimg.melon.co.kr/cm2/album/images/114/04/142/11404142_20240220141548_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,71 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038123332,
        melon_song_id=38123332,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/20/540/11620540_20241018183208_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038123332,
        38123332,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/20/540/11620540_20241018183208_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,72 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602951446,
        melon_song_id=602951446,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/144/98/154/14498154_20260910102107_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602951446,
        602951446,
        'https://cdnimg.melon.co.kr/cm2/album/images/144/98/154/14498154_20260910102107_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,73 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1034657844,
        melon_song_id=34657844,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/108/71/162/10871162_20220217162422_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1034657844,
        34657844,
        'https://cdnimg.melon.co.kr/cm2/album/images/108/71/162/10871162_20220217162422_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,74 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603052340,
        melon_song_id=603052340,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/145/35/765/14535765_20260909154035_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603052340,
        603052340,
        'https://cdnimg.melon.co.kr/cm2/album/images/145/35/765/14535765_20260909154035_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,75 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1030232719,
        melon_song_id=30232719,
        cover_url='https://cdnimg.melon.co.kr/cm/album/images/100/36/099/10036099_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1030232719,
        30232719,
        'https://cdnimg.melon.co.kr/cm/album/images/100/36/099/10036099_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,76 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1036617841,
        melon_song_id=36617841,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/112/86/070/11286070_20230713181059_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1036617841,
        36617841,
        'https://cdnimg.melon.co.kr/cm2/album/images/112/86/070/11286070_20230713181059_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,77 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603801191,
        melon_song_id=603801191,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/151/15/131/15115131_20261102175232_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603801191,
        603801191,
        'https://cdnimg.melon.co.kr/cm2/album/images/151/15/131/15115131_20261102175232_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,78 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1601555642,
        melon_song_id=601555642,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/129/27/820/12927820_20260320091310_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1601555642,
        601555642,
        'https://cdnimg.melon.co.kr/cm2/album/images/129/27/820/12927820_20260320091310_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,79 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1032872978,
        melon_song_id=32872978,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/104/79/150/10479150_20200918102847_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1032872978,
        32872978,
        'https://cdnimg.melon.co.kr/cm2/album/images/104/79/150/10479150_20200918102847_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,80 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1039298775,
        melon_song_id=39298775,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/118/90/480/11890480_20250711095238_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1039298775,
        39298775,
        'https://cdnimg.melon.co.kr/cm2/album/images/118/90/480/11890480_20250711095238_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,81 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1004352438,
        melon_song_id=4352438,
        cover_url='https://cdnimg.melon.co.kr/cm/album/images/022/19/671/2219671_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1004352438,
        4352438,
        'https://cdnimg.melon.co.kr/cm/album/images/022/19/671/2219671_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,82 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1033496587,
        melon_song_id=33496587,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/106/10/525/10610525_20210518143433_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1033496587,
        33496587,
        'https://cdnimg.melon.co.kr/cm2/album/images/106/10/525/10610525_20210518143433_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,83 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037323944,
        melon_song_id=37323944,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/114/44/397/11444397_20240318115810_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037323944,
        37323944,
        'https://cdnimg.melon.co.kr/cm2/album/images/114/44/397/11444397_20240318115810_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,84 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603339939,
        melon_song_id=603339939,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/146/29/242/14629242_20261007150642_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603339939,
        603339939,
        'https://cdnimg.melon.co.kr/cm2/album/images/146/29/242/14629242_20261007150642_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,85 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1039765727,
        melon_song_id=39765727,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/120/83/192/12083192_20250828155052_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1039765727,
        39765727,
        'https://cdnimg.melon.co.kr/cm2/album/images/120/83/192/12083192_20250828155052_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,86 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602732384,
        melon_song_id=602732384,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/144/29/080/14429080_20260806154450_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602732384,
        602732384,
        'https://cdnimg.melon.co.kr/cm2/album/images/144/29/080/14429080_20260806154450_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,87 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1034753369,
        melon_song_id=34753369,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/108/90/163/10890163_20220311160155_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1034753369,
        34753369,
        'https://cdnimg.melon.co.kr/cm2/album/images/108/90/163/10890163_20220311160155_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,88 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602940179,
        melon_song_id=602940179,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/144/94/370/14494370_20260828152343_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602940179,
        602940179,
        'https://cdnimg.melon.co.kr/cm2/album/images/144/94/370/14494370_20260828152343_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,89 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1039166708,
        melon_song_id=39166708,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/118/59/863/11859863_20250620104512_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1039166708,
        39166708,
        'https://cdnimg.melon.co.kr/cm2/album/images/118/59/863/11859863_20250620104512_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,90 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037901626,
        melon_song_id=37901626,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/115/68/901/11568901_20240816130602_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037901626,
        37901626,
        'https://cdnimg.melon.co.kr/cm2/album/images/115/68/901/11568901_20240816130602_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,91 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602313594,
        melon_song_id=602313594,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/137/50/428/13750428_20260619162731_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602313594,
        602313594,
        'https://cdnimg.melon.co.kr/cm2/album/images/137/50/428/13750428_20260619162731_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,92 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1037323943,
        melon_song_id=37323943,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/114/44/397/11444397_20240318115810_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1037323943,
        37323943,
        'https://cdnimg.melon.co.kr/cm2/album/images/114/44/397/11444397_20240318115810_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,93 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038426197,
        melon_song_id=38426197,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/85/070/11685070_20250106111631_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038426197,
        38426197,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/85/070/11685070_20250106111631_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,94 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038629386,
        melon_song_id=38629386,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/117/30/946/11730946_20250307173452_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038629386,
        38629386,
        'https://cdnimg.melon.co.kr/cm2/album/images/117/30/946/11730946_20250307173452_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,95 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602552833,
        melon_song_id=602552833,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/138/23/274/13823274_20260721152311_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602552833,
        602552833,
        'https://cdnimg.melon.co.kr/cm2/album/images/138/23/274/13823274_20260721152311_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,96 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1038120327,
        melon_song_id=38120327,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/116/19/809/11619809_20241018103507_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1038120327,
        38120327,
        'https://cdnimg.melon.co.kr/cm2/album/images/116/19/809/11619809_20241018103507_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,97 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603052339,
        melon_song_id=603052339,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/145/35/765/14535765_20260909154035_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603052339,
        603052339,
        'https://cdnimg.melon.co.kr/cm2/album/images/145/35/765/14535765_20260909154035_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,98 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603813508,
        melon_song_id=603813508,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/151/20/216/15120216_20261103144910_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603813508,
        603813508,
        'https://cdnimg.melon.co.kr/cm2/album/images/151/20/216/15120216_20261103144910_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,99 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1602951447,
        melon_song_id=602951447,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/144/98/154/14498154_20260910102107_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1602951447,
        602951447,
        'https://cdnimg.melon.co.kr/cm2/album/images/144/98/154/14498154_20260910102107_500.jpg/melon/resize/120/quality/80/optimize');

MERGE INTO MELON_CHART_ENTRY d
USING(SELECT TIMESTAMP '2026-11-26 11:00:00' at,100 r FROM DUAL) x
ON(d.chart_at=x.at AND d.chart_rank=x.r)
WHEN MATCHED THEN
    UPDATE SET song_id=1603574639,
        melon_song_id=603574639,
        cover_url='https://cdnimg.melon.co.kr/cm2/album/images/150/04/542/15004542_20261106160240_500.jpg/melon/resize/120/quality/80/optimize'
WHEN NOT MATCHED THEN
    INSERT(chart_at,chart_rank,song_id,melon_song_id,cover_url)
    VALUES(x.at,
        x.r,
        1603574639,
        603574639,
        'https://cdnimg.melon.co.kr/cm2/album/images/150/04/542/15004542_20261106160240_500.jpg/melon/resize/120/quality/80/optimize');
COMMIT;
