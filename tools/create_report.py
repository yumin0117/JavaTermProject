from pathlib import Path
import re
import textwrap
from xml.sax.saxutils import escape
from reportlab.platypus import SimpleDocTemplate, Paragraph, Spacer, Table, TableStyle, Image, PageBreak, Flowable
from reportlab.lib import colors
from reportlab.lib.styles import ParagraphStyle
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.lib.pagesizes import A4
from PIL import Image as PIL
from report_diagrams import build_diagrams

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT/'src/main/java/kr/ac/yumin/playlist'
W = A4[0]-100
REPO = 'https://github.com/yumin0117/JavaTermProject'
WEB_URL = 'https://yumin0117.github.io/JavaTermProject/'
pdfmetrics.registerFont(TTFont('Korean', r'C:\Windows\Fonts\malgun.ttf'))
pdfmetrics.registerFont(TTFont('KoreanBold', r'C:\Windows\Fonts\malgunbd.ttf'))
pdfmetrics.registerFont(TTFont('Code', r'C:\Windows\Fonts\consola.ttf'))
pdfmetrics.registerFontFamily('Korean', normal='Korean', bold='KoreanBold', italic='Korean', boldItalic='KoreanBold')
styles = {
    'body': ParagraphStyle('body',fontName='Korean',fontSize=10.3,leading=20,spaceAfter=10,wordWrap='CJK'),
    'title': ParagraphStyle('title',fontName='KoreanBold',fontSize=17.5,leading=25,spaceAfter=16,wordWrap='CJK'),
    'sub': ParagraphStyle('sub',fontName='KoreanBold',fontSize=11.4,leading=18,spaceBefore=6,spaceAfter=8,wordWrap='CJK'),
    'small': ParagraphStyle('small',fontName='Korean',fontSize=8.7,leading=15,spaceAfter=9,wordWrap='CJK'),
    'cell': ParagraphStyle('cell',fontName='Korean',fontSize=9,leading=15,wordWrap='CJK'),
    'caption': ParagraphStyle('caption',fontName='KoreanBold',fontSize=9,leading=14,alignment=1,spaceBefore=5,spaceAfter=13,wordWrap='CJK'),
    'source': ParagraphStyle('source',fontName='Korean',fontSize=8.3,leading=13,spaceAfter=5,wordWrap='CJK'),
}
story = []
code_sources = []


def p(text, style='body'):
    story.append(Paragraph(text, styles[style]))


def heading(text):
    p(text, 'title')


def sub(text):
    p(text, 'sub')


def page():
    story.append(PageBreak())


def table(rows, widths):
    cells = [[Paragraph(escape(str(v)), styles['cell']) for v in row] for row in rows]
    item = Table(cells, colWidths=widths, repeatRows=1, hAlign='LEFT')
    item.setStyle(TableStyle([
        ('BACKGROUND',(0,0),(-1,0),colors.HexColor('#EEEEEE')),
        ('GRID',(0,0),(-1,-1),.5,colors.HexColor('#CCCCCC')),
        ('VALIGN',(0,0),(-1,-1),'TOP'),
        ('LEFTPADDING',(0,0),(-1,-1),7),('RIGHTPADDING',(0,0),(-1,-1),7),
        ('TOPPADDING',(0,0),(-1,-1),7),('BOTTOMPADDING',(0,0),(-1,-1),7),
    ]))
    story.extend([item, Spacer(1,12)])


def image(name, caption, height=245):
    path = ROOT/'docs/screenshots'/name
    with PIL.open(path) as im:
        width, original_height = im.size
    scale = min(W/width, height/original_height)
    story.append(Image(str(path), width=width*scale, height=original_height*scale))
    p(caption, 'caption')


def runs(line):
    return [(part, 'Code' if part.isascii() else 'Korean') for part in re.findall(r'[\x00-\x7f]+|[^\x00-\x7f]+', line)]


class CodeBlock(Flowable):
    def __init__(self, lines, first):
        super().__init__()
        self.lines = textwrap.dedent('\n'.join(lines)).splitlines()
        self.first = first
        self.font_size = 8.3
        longest = max(sum(pdfmetrics.stringWidth(t, f, self.font_size) for t, f in runs(line)) for line in self.lines)
        if longest > W-48:
            self.font_size *= (W-48)/longest
        assert self.font_size >= 7.2, (first, self.font_size)
        self.leading = 11.7
        self.width = W
        self.height = len(self.lines)*self.leading+20

    def draw(self):
        c = self.canv
        c.setFillColor(colors.HexColor('#F7F7F7'))
        c.setStrokeColor(colors.HexColor('#D4D4D4'))
        c.setLineWidth(.5)
        c.rect(0,0,self.width,self.height,fill=1,stroke=1)
        for index, line in enumerate(self.lines):
            y = self.height-15-index*self.leading
            c.setFont('Code',7.3); c.setFillColor(colors.HexColor('#777777'))
            c.drawRightString(29,y,str(self.first+index))
            x = 39
            c.setFillColor(colors.black)
            for token, font in runs(line):
                c.setFont(font,self.font_size); c.drawString(x,y,token)
                x += pdfmetrics.stringWidth(token,font,self.font_size)


def code(file, first, last):
    source = (BASE/file).read_text(encoding='utf-8').splitlines()
    assert 0 < first <= last <= len(source)
    p(escape(f'{file} / 원본 {first}-{last}행'), 'source')
    story.extend([CodeBlock(source[first-1:last],first),Spacer(1,10)])
    code_sources.append((file,first,last,'\n'.join(source[first-1:last])))


def footer(c,d):
    c.setFillColor(colors.black); c.setFont('Korean',8)
    c.drawCentredString(A4[0]/2,28,str(d.page))


def cover(c,d):
    c.setFillColor(colors.black); c.setFont('KoreanBold',20)
    c.drawCentredString(A4[0]/2,640,'[음악 플레이리스트 공유 시스템 보고서]')
    right = A4[0]-55
    fields = [('학과명','인공지능소프트웨어과'),('학번','2601110285'),('학년','1학년'),('성명','김유민'),('교과목명','Java 기초'),('담당교수명','민경주 교수님')]
    for i, (label, value) in enumerate(fields):
        y = 330-i*31
        c.setFont('KoreanBold',12); c.drawRightString(right,y,label+': '+value)
    c.setFont('KoreanBold',10)
    start = right-pdfmetrics.stringWidth(REPO,'KoreanBold',10)
    c.drawRightString(start-6,126,'GitHub 주소:')
    c.setFillColor(colors.HexColor('#065BC4')); c.drawString(start,126,REPO)
    c.setStrokeColor(colors.HexColor('#065BC4')); c.line(start,124,right,124)
    c.linkURL(REPO,(start,123,right,139),relative=0,thickness=0)
    c.setFont('KoreanBold',9)
    start = right-pdfmetrics.stringWidth(WEB_URL,'KoreanBold',9)
    c.setFillColor(colors.black); c.drawRightString(start-6,97,'웹 실행 바로가기:')
    c.setFillColor(colors.HexColor('#065BC4')); c.drawString(start,97,WEB_URL)
    c.setStrokeColor(colors.HexColor('#065BC4')); c.line(start,95,right,95)
    c.linkURL(WEB_URL,(start,94,right,109),relative=0,thickness=0)


story.append(Spacer(1,10))
page()
heading('목차')
for title, number, detail in [
    ('1 프로젝트 개요',3,'프로젝트 주제, 선정 이유와 주요 흐름'),
    ('2 데이터베이스 설계',4,'17개 테이블 E-R Diagram과 주요 관계'),
    ('3 Java JDBC 구현',6,'CRUD와 주요 코드 설명'),
    ('4 주요 실행 화면',13,'보관함, 플레이리스트, 앨범, 재생과 업로드'),
    ('5 프로젝트 결과',19,'최종 완성한 음악 플레이리스트 공유 시스템'),
]:
    story.append(Spacer(1,20))
    row = Table([[Paragraph(title,styles['sub']),Paragraph(str(number),styles['sub'])]],colWidths=[W-30,30])
    row.setStyle(TableStyle([('VALIGN',(0,0),(-1,-1),'TOP'),('LEFTPADDING',(0,0),(-1,-1),0)]))
    story.append(row)
    p(detail,'small')
    story.append(Spacer(1,17))

page()
heading('1 프로젝트 개요')
sub('프로젝트 주제')
p('음악 플레이리스트 공유 시스템 <b>muse</b>는 Java Swing과 Oracle JDBC로 구현한 데스크톱 음악 프로그램이다. 실제 곡과 앨범 정보를 조회하고, 원하는 곡을 플레이리스트로 만들어 공유한다.')
p('별 버튼으로 즐겨찾기를 저장하고 앨범 커버를 눌러 발매일과 작사·작곡·편곡 정보를 확인한다. 공식 영상은 새 창 없이 앱 안에서 재생한다. 직접 보유한 MP3도 필수 정보를 작성하여 등록할 수 있다.')
p('공개 웹은 GitHub Pages와 별도 클라우드 DB로 구성하여 이 PC의 서버·Oracle이 꺼져 있어도 이용할 수 있다. 웹 데이터는 Oracle에 저장하거나 동기화하지 않으며, 웹 음악 업로드는 DB 저장 없이 현재 탭에서만 임시 재생한다.','small')
sub('주제 선정 이유')
p('음악 서비스에는 회원, 곡, 가수, 앨범, 플레이리스트가 연결된다. 이 관계를 데이터베이스로 설계하고 화면의 조작이 Oracle에 저장되도록 구현하면 E-R 설계와 JDBC CRUD의 연결을 확인할 수 있다고 생각하여 선정하였다.')
p('특히 플레이리스트의 곡 순서, 회원별 즐겨찾기, 모의 이용권을 저장하면서 외래키, 중복 방지와 트랜잭션 처리도 함께 적용하였다.')
sub('주요 흐름')
table([['구분','사용자가 하는 일'],['음악 탐색','제목·가수·앨범으로 검색하고 앨범 상세와 크레딧을 확인한다.'],['플레이리스트 관리','목록을 생성·조회·수정·삭제하고 곡을 담거나 순서를 변경한다.'],['음악 재생','공식 영상 또는 업로드 MP3를 듣고 자동 이어듣기·반복·셔플을 사용한다.'],['음악 업로드','MP3와 곡의 모든 필수 정보를 등록하여 개인 보관함에 저장한다.']],[108,W-108])
p('개발 환경: IntelliJ IDEA 2025.3.3 / Java 17 / Maven / Swing + FlatLaf / Oracle XE / ojdbc11 / JCEF / Java Sound + MP3SPI','small')

core, extension = build_diagrams(ROOT,W)
page()
heading('2 데이터베이스 설계')
p('기존 과제의 회원·가수·곡·플레이리스트 관계를 유지하고 음원, 모의 결제와 곡 정보를 확장하였다. 전체 테이블은 17개이며, 이 페이지의 11개와 다음 페이지의 6개로 나누어 표시하였다.')
story.append(core)
p('음악 플레이리스트 공유 시스템 기본 E-R Diagram','caption')
sub('주요 관계')
p('한 회원은 여러 플레이리스트를 소유한다. PLAYLIST_SONG은 목록과 곡의 다대다 관계를 연결하며 play_order에 수록 순서를 저장한다. SONG_ARTIST는 곡과 가수를 연결한다. PK는 기본키, FK는 외래키를 뜻한다.','small')
p('위 17개 테이블은 제출용 Java·JDBC·Oracle 프로젝트의 설계이다. MEMBERSHIP_ORDER에는 모의 구매·만료·취소를 저장하며 SONG.uploaded_by는 업로드 회원을 가리킨다. 공개 웹은 별도 클라우드 DB를 사용한다.','small')

page()
heading('2.1 앨범·즐겨찾기·영상 관계')
p('아래 6개 테이블을 기본 설계에 연결하였다. SONG과 MEMBER는 앞 그림의 테이블이며 관계 설명을 위해 다시 표시한 것이다.')
story.append(extension)
p('앨범 정보·즐겨찾기·공식 영상 확장 E-R Diagram','caption')
table([['테이블','저장하는 내용'],['MUSIC_CATALOG','화면에 표시할 곡과 활성 여부'],['ALBUM_INFO / SONG_DETAIL','앨범명·발매일·장르·발매사와 곡-앨범 연결'],['SONG_CREDIT','곡별 작사·작곡·편곡 담당자와 표시 순서'],['SONG_FAVORITE','회원별 곡 즐겨찾기. 회원과 곡을 복합 기본키로 사용'],['SONG_VIDEO','공식 영상 ID·채널·확인 상태와 확인 시각']],[164,W-164])

page()
heading('3 Java JDBC 구현')
sub('3.1 화면과 데이터 처리 구조')
p('화면에서 입력받은 내용을 Service에서 검사하고 DAO가 JDBC로 Oracle에 전달한다. 조회 결과는 Java 객체로 바꿔 화면에 표시한다. 따라서 플레이리스트와 즐겨찾기는 앱을 다시 실행해도 DB에 남아 있다.')
table([['구성','역할'],['App / MainFrame','실행 진입점과 음악 앱 화면. DB 작업은 SwingWorker로 분리'],['Database / Jdbc','접속 설정 읽기, JDBC 연결, PreparedStatement와 자원 정리'],['PlaylistService / PlaylistDao','목록 CRUD, 소유자 확인, 수록 순서와 트랜잭션'],['MusicUploadService','필수 정보와 MP3 검사, 곡·가수·앨범·파일 연결 저장'],['MembershipService / PlaybackPolicy','Oracle 이용권 상태 조회와 무료 60초·Plus 전체 재생 정책'],['PlaybackQueue / OnlineVideoPanel','자동 다음 곡, 반복·셔플과 앱 내부 영상 재생']],[183,W-183])
sub('플레이리스트 CRUD')
table([['기능','SQL','화면에서 확인하는 결과'],['등록','INSERT','새 플레이리스트를 저장하면 내 목록에 표시된다.'],['조회','SELECT','목록을 열면 제목·설명과 저장된 순서의 곡이 표시된다.'],['수정','UPDATE','제목·설명·공개 여부와 곡 순서를 바꾸면 DB에 반영된다.'],['삭제','DELETE','목록 또는 수록 곡을 삭제하면 해당 연결이 제거된다.']],[58,66,W-124])
p('이하의 코드는 현재 Java 소스에서 직접 발췌하였다. 왼쪽 숫자는 원본 파일의 행 번호이며, 설명은 보고서에만 추가하였다.','small')

page()
heading('3.2 JDBC 연결과 SQL 매개변수')
sub('Oracle 연결 - Database.java')
code('config/Database.java',45,55)
p('db.properties에서 읽은 URL·사용자·비밀번호를 검사한 뒤 DriverManager.getConnection으로 연결한다. 연결 대기와 응답 제한 시간을 두어 DB에 연결할 수 없을 때 무한히 기다리지 않도록 하였다. 실제 비밀번호는 소스에 작성하지 않는다.')
sub('PreparedStatement - Jdbc.java')
code('dao/Jdbc.java',14,25)
p('SQL의 ? 자리에 setObject로 입력값을 바인딩한다. 예를 들어 제목을 SQL 문자열에 직접 이어 붙이지 않고 별도의 값으로 전달한다. 실행 대기 시간을 설정하고 준비 중 오류가 발생하면 Statement도 닫는다.')
p('조회는 executeQuery와 ResultSet을, 추가·수정·삭제는 executeUpdate를 사용한다. Connection, PreparedStatement와 ResultSet은 try-with-resources로 정리한다.')

page()
heading('3.3 플레이리스트 등록·수정·삭제')
sub('등록 - PlaylistDao.create()')
code('dao/PlaylistDao.java',91,104)
p('Oracle 시퀀스에서 목록 번호를 받은 뒤 제목·설명·공개 여부·회원 번호를 INSERT한다. 화면의 ‘새 플레이리스트’ 저장이 이 메서드로 연결된다.','small')
sub('수정과 삭제 - PlaylistDao.edit() / delete()')
code('dao/PlaylistDao.java',106,121)
p('UPDATE와 DELETE 조건에 목록 번호와 회원 번호를 함께 사용한다. 다른 회원의 목록을 수정하거나 삭제하지 않게 하기 위해서다. 목록 삭제 시 연결된 수록 곡과 좋아요도 외래키 설정에 따라 정리되며 SONG 원본은 유지한다.','small')
p('조회는 mine()의 SELECT와 detail()의 상세 조회를 사용한다. 화면에서 목록을 다시 열어 변경 결과가 Oracle에 저장된 것을 확인하였다.','small')

page()
heading('3.4 트랜잭션과 소유자 확인')
sub('성공 시 COMMIT, 실패 시 ROLLBACK')
code('service/PlaylistService.java',28,44)
p('자동 커밋을 끄고 하나의 작업을 실행한다. 모든 처리가 성공하면 commit하고, SQL 오류나 실행 중 예외가 발생하면 rollback하여 중간 변경이 남지 않게 한다. 여러 곡의 순서를 바꾸는 작업에도 같은 방식을 사용한다.')
sub('목록 수정에 트랜잭션 적용')
code('service/PlaylistService.java',114,123)
p('입력한 제목과 설명을 먼저 검사하고, owner()에서 현재 회원의 목록인지 확인한다. owner()는 목록의 소유 행을 잠그므로 같은 목록에 대한 동시 변경도 순서대로 처리한다. 이후 DAO의 UPDATE를 실행한다.')
p('예를 들어 수록 곡 이동 중 오류가 나면 일부 순서만 바뀐 상태를 저장하지 않는다. 소유권·동시 변경·롤백은 실제 Oracle 통합 검사로 확인하였다.','small')

page()
heading('3.5 음악 업로드 필수값과 저장')
sub('제목·장르·발매일 등 모든 항목 검사')
code('service/MusicUploadService.java',33,54)
p('AuthService.text의 마지막 인자 true는 필수 입력을 뜻한다. 발매일은 YYYY-MM-DD 형식을 검사하고 LocalDate.parse로 실제 존재하는 날짜인지 확인한다. MP3도 확장자·크기뿐 아니라 실제 디코딩과 재생 길이를 검사한다.','small')
sub('DB 저장 실패 시 복사 파일도 정리')
code('service/MusicUploadService.java',158,168)
p('이 코드는 Java 앱의 업로드이다. 곡·가수·앨범·크레딧·파일 연결을 Oracle 트랜잭션으로 저장하며 실패하면 DB와 복사 파일을 정리한다. 공개 웹 업로드는 DB에 저장하지 않고 현재 탭에서만 임시 재생하며 새로고침하면 사라진다.','small')

page()
heading('3.6 자동 다음 곡·반복·셔플')
sub('재생 대기열 - PlaybackQueue.next()')
code('model/PlaybackQueue.java',94,112)
p('한 곡 반복에서는 자연 종료 시 현재 곡을 다시 선택한다. 다음 곡이 있으면 위치를 한 칸 이동한다. 마지막 곡에서 반복 끄기는 멈추고, 전체 반복은 위치를 0으로 돌려 첫 곡부터 재생한다.')
p('셔플이 켜져 있으면 다음 바퀴의 순서를 다시 섞는다. 직전 곡이 새 바퀴의 첫 곡으로 나오면 위치를 바꾸어 같은 곡이 연달아 선택되지 않게 한다. 수동 다음 버튼은 한 곡 반복 상태에서도 다른 곡으로 넘어간다.')
sub('무료·Plus 재생 길이 - PlaybackPolicy.limit()')
code('audio/PlaybackPolicy.java',23,25)
p('Oracle에서 읽은 이용권이 유효하면 곡 전체 길이를 허용하고, 무료 상태면 최대 60초만 허용한다. Plus는 과제용 모의 결제로 구현하였으며 실제 청구액은 0원이다. 영상 플레이어에도 같은 무료 제한을 적용한다.')

page()
heading('3.7 실행 진입점과 종료 이벤트')
sub('앱을 시작하는 파일 - App.java')
code('App.java',10,16)
p('실행 클래스는 <b>kr.ac.yumin.playlist.App</b>이다. main()이 Swing 이벤트 스레드에서 테마를 적용한 뒤 MainFrame을 표시한다. IntelliJ에서 실행할 Java 파일도 이 App.java이다.')
sub('한 번의 곡 종료에 한 번만 다음 곡 선택')
code('ui/MainFrame.java',1074,1083)
p('실제 재생 종료이며 무료 제한 정지가 아닐 때만 next(true)를 호출한다. endHandled는 이전 곡의 종료 알림이 반복되어 여러 곡을 한꺼번에 건너뛰지 않도록 하는 변수다.')
table([['재생 상황','동작'],['곡이 자연스럽게 끝남','반복·셔플 설정에 따라 다음 재생을 결정'],['무료 60초 제한','현재 곡을 멈춤. 다음 곡으로 자동 이동하지 않음'],['일시정지·로딩·광고·오류','곡 종료로 처리하지 않음'],['내 플레이리스트에서 시작','Oracle에 저장한 play_order 순서로 대기열을 구성']],[155,W-155])

page()
heading('4 주요 실행 화면')
sub('4.1 홈과 음악 보관함')
p('로그인 화면 없이 개인 보관함으로 시작한다. 홈의 앨범 커버와 재생 버튼으로 음악을 탐색한다. 기본 곡 정보는 Oracle에서 조회한다.')
image('13_home_live.png','홈 화면과 하단 고정 플레이어',220)
p('전체 곡에서는 제목·가수·앨범으로 검색하고 즐겨찾기 곡을 모아 볼 수 있다. 선택한 곡을 플레이리스트에 담을 수 있다.')
image('14_library_live.png','실제 곡 조회와 검색 화면',220)

page()
heading('4.2 플레이리스트 CRUD와 순서 변경')
p('새 플레이리스트를 생성하면 내 목록에 표시된다. 카드의 수정·삭제 버튼으로 제목·설명·공개 여부를 바꾸거나 목록을 삭제한다.')
image('15_my_playlist_live.png','생성한 플레이리스트와 수정·삭제 버튼',232)
p('상세 화면에서는 곡 담기·제거와 위·아래 이동을 사용한다. 전체 재생 또는 선택 곡 듣기를 누르면 저장된 순서로 자동 이어듣기를 시작한다.')
image('17_reorder_live.png','목록 상세와 Oracle에 저장되는 곡 순서 변경',232)

page()
heading('4.3 앨범 정보와 별 즐겨찾기')
p('앨범 커버를 누르면 발매일·유형·장르·발매사·기획사와 선택 곡의 작사·작곡·편곡 정보를 확인할 수 있다.')
image('25_album_info_live.png','앨범 정보와 곡별 크레딧',270)
p('별 버튼으로 즐겨찾기를 저장하거나 해제한다. 즐겨찾기는 SONG_FAVORITE에 회원별로 저장되며 다시 실행해도 유지된다.')
image('23_favorite_library_live.png','즐겨찾기 곡만 조회한 보관함',215)

page()
heading('4.4 앱 내부 영상과 모의 이용권')
p('재생 버튼을 누르면 앱 중앙에서 공식 영상이 재생된다. 새 창이나 외부 브라우저를 열지 않고 하단 재생·이전·다음·음량 버튼을 사용한다.')
image('28_in_app_mv_live.jpg','앱 안에서 재생 중인 공식 영상',260)
p('무료 등급은 60초에서 멈춘다. Plus 모의 구매가 Oracle에 저장되면 전체 재생을 허용하고 취소·만료 시 무료 제한으로 돌아간다. 실제 결제는 발생하지 않는다.')
image('19_paid_pass_live.png','Oracle에 저장된 Plus 모의 이용권',205)
p('표준 YouTube 컨트롤·광고는 유지한다. 곡별 공식 영상 ID를 저장하며 영상 파일이나 상업 MP3를 추출하여 배포하지 않는다.','small')

page()
heading('4.5 Java 앱의 음악 업로드')
p('다음은 Oracle에 저장하는 Java 앱 화면이다. MP3와 모든 정보를 작성하며 누락·잘못된 날짜·재생 불가 파일은 등록하지 않는다. 웹 업로드는 DB에 저장되지 않고 새로고침하면 사라진다.')
image('31_upload_form.png','제목·장르·설명·발매일·크레딧 필수 입력',270)
p('등록이 완료되면 개인 보관함에서 검색하고 앨범 설명·즐겨찾기·플레이리스트·실제 재생으로 연결할 수 있다.')
image('32_uploaded_library.png','Oracle 저장 후 보관함에 표시된 업로드 곡',190)
p('위 화면은 임시 검증 자료이다. 확인 후 임시 회원·곡·파일을 정리하였으며 사용자 음원은 공개 Git에 포함하지 않는다.','small')

page()
heading('4.6 전체 반복·한 곡 반복·순서 섞기')
p('하단 반복 버튼으로 전체 반복 → 한 곡 반복 → 반복 끄기를 선택한다. 기본 전체 반복은 마지막 곡이 끝나면 맨 위 곡부터 다시 재생한다.')
image('34_repeat_all.png','전체 반복 - 마지막 곡에서 첫 곡으로 이동',75)
image('35_repeat_one.png','한 곡 반복 - 숫자 1 표시',75)
image('36_repeat_off.png','반복 끄기 - 마지막 곡에서 정지',75)
image('37_shuffle_on.png','순서 섞기 - 현재 곡은 유지',75)
p('셔플을 끄면 원래 목록 순서로 돌아간다. 내 플레이리스트·전체 곡·즐겨찾기·업로드 MP3에 같은 규칙을 적용한다. 무료 제한 정지는 자동 다음 곡이나 반복으로 처리하지 않는다.')

page()
heading('5 프로젝트 결과')
p('최종 결과물은 <b>음악 플레이리스트 공유 시스템 muse</b>이다. 제출용 Java Swing 프로그램은 JDBC로 Oracle에 연결하여 곡 정보·플레이리스트·즐겨찾기·모의 이용권과 업로드 정보를 저장한다.')
p('Chrome 공개 웹은 GitHub Pages 주소로 접속하며 별도 클라우드 DB를 사용한다. 이 PC의 음악 서버와 Oracle이 꺼져 있어도 이용할 수 있다. 웹 플레이리스트·즐겨찾기·모의 이용권은 클라우드에 저장되고 Oracle에는 저장·동기화되지 않는다.')
p('기본 보관함에서 실제 150곡을 검색하고 앨범 커버를 눌러 발매일·장르·작사·작곡·편곡 정보를 확인할 수 있다. 마음에 드는 곡은 별로 저장하여 즐겨찾기에서 모아 볼 수 있다.')
p('플레이리스트의 생성·조회·수정·삭제와 곡 담기·제거·순서 변경을 구현하였다. 공개한 목록은 다른 이용자가 조회할 수 있으며 웹 방문자마다 개인 보관함을 구분한다.')
p('<b>웹에서 음악을 업로드해도 DB에 저장되지 않는다.</b> MP3는 서버로 전송하지 않고 현재 탭에서만 임시 재생한다. 새로고침하거나 탭을 닫으면 임시 곡과 임시 즐겨찾기·목록 연결도 사라진다. Java 앱의 업로드는 필수 정보와 함께 Oracle에 저장된다.')
p('공식 영상은 음악 화면 안에서 재생되며, 곡이 끝나면 다음 곡으로 이어진다. 마지막 곡에서 첫 곡으로 돌아가는 전체 반복, 한 곡 반복과 순서 섞기를 지원한다. 무료 등급의 1분 미리듣기와 모의 Plus 이용권의 전체 재생도 제공하며, 실제 금액은 청구하지 않는다.')

out = ROOT/'docs/기말보고서_2601110285_김유민.pdf'
doc = SimpleDocTemplate(str(out), pagesize=A4, rightMargin=50,leftMargin=50,topMargin=55,bottomMargin=50,title='음악 플레이리스트 공유 시스템 보고서',author='')
doc.build(story,onFirstPage=cover,onLaterPages=footer)
import json
(ROOT/'tmp').mkdir(exist_ok=True)
(ROOT/'tmp/report-code-excerpts.json').write_text(json.dumps([{'file':f,'first':a,'last':b,'source':s} for f,a,b,s in code_sources],ensure_ascii=False,indent=2),encoding='utf-8')
print(out)
