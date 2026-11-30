from reportlab.graphics.shapes import Drawing, Rect, String, PolyLine
from reportlab.graphics import renderSVG
from reportlab.lib import colors


def diagram(nodes, details, edges, height, width):
    drawing = Drawing(510, height)
    for points, label, x, y in edges:
        drawing.add(PolyLine(points, strokeColor=colors.HexColor('#888888'), strokeWidth=.8))
        drawing.add(String(x, y, label, fontName='Korean', fontSize=7.5))
    for name, (x, y) in nodes.items():
        drawing.add(Rect(x, y, 120, 50, fillColor=colors.HexColor('#F7F7F7'), strokeColor=colors.HexColor('#999999'), strokeWidth=.7))
        drawing.add(String(x+6, y+31, name, fontName='KoreanBold', fontSize=8))
        drawing.add(String(x+6, y+13, details[name], fontName='Korean', fontSize=5.9))
    drawing.scale(width/510, width/510)
    drawing.width = width
    drawing.height = height*width/510
    return drawing


def build_diagrams(root, width):
    nodes = {'MEMBER':(190,440),'PLAYLIST_LIKE':(10,440),'MEMBERSHIP_ORDER':(380,440),'PLAYLIST':(190,320),'SONG_ARTIST':(10,200),'PLAYLIST_SONG':(190,200),'SONG':(190,80),'ARTIST':(10,80),'SONG_MEDIA':(380,80),'MELON_CHART':(380,320),'MELON_CHART_ENTRY':(380,200)}
    details = {'MEMBER':'PK member_id','PLAYLIST_LIKE':'PK, FK member_id / playlist_id','MEMBERSHIP_ORDER':'PK order_id / FK member_id','PLAYLIST':'PK playlist_id / FK member_id','SONG_ARTIST':'PK, FK song_id / artist_id','PLAYLIST_SONG':'PK, FK playlist_id / song_id','SONG':'PK song_id / FK uploaded_by','ARTIST':'PK artist_id','SONG_MEDIA':'PK, FK song_id','MELON_CHART':'PK chart_at','MELON_CHART_ENTRY':'PK chart_at / chart_rank; FK song_id'}
    edges = [([130,465,190,465],'N : 1',145,472),([310,465,380,465],'1 : N',334,472),([250,440,250,370],'1 : N',257,402),([70,440,70,345,190,345],'N : 1',85,352),([250,320,250,250],'1 : N',257,282),([250,130,250,200],'1 : N',257,162),([70,130,70,200],'1 : N',77,162),([190,105,155,105,155,225,130,225],'1 : N',135,170),([310,105,380,105],'1 : 0..1',326,92),([440,320,440,250],'1 : N',447,282),([310,115,345,115,345,225,380,225],'1 : N',348,162),([190,465,175,465,175,95,190,95],'1 : N',178,425)]
    core = diagram(nodes, details, edges, 510, width)
    nodes2 = {'SONG_VIDEO':(380,340),'SONG':(10,220),'MUSIC_CATALOG':(200,340),'SONG_DETAIL':(200,220),'ALBUM_INFO':(380,220),'SONG_CREDIT':(10,80),'SONG_FAVORITE':(200,80),'MEMBER':(380,80)}
    details2 = {'SONG_VIDEO':'PK, FK song_id / video metadata','SONG':'existing PK song_id','MEMBER':'existing PK member_id','MUSIC_CATALOG':'PK, FK song_id / is_active','SONG_DETAIL':'PK, FK song_id / FK album_id','ALBUM_INFO':'PK album_id','SONG_CREDIT':'PK song_id / role / order','SONG_FAVORITE':'PK, FK member_id / song_id'}
    edges2 = [([70,270,70,365,200,365],'1 : 0..1',100,372),([130,255,160,255,160,410,440,410,440,390],'1 : 0..1',330,417),([130,245,200,245],'1 : 0..1',143,231),([320,245,380,245],'N : 1',339,252),([70,220,70,130],'1 : N',77,172),([70,220,70,165,260,165,260,130],'1 : N',179,173),([320,105,380,105],'N : 1',339,112)]
    extension = diagram(nodes2, details2, edges2, 420, width)
    dest = root/'docs/design'
    dest.mkdir(exist_ok=True)
    renderSVG.drawToFile(core, str(dest/'er-core.svg'))
    renderSVG.drawToFile(extension, str(dest/'er-extensions.svg'))
    import xml.etree.ElementTree as ET
    ns = 'http://www.w3.org/2000/svg'
    ET.register_namespace('', ns)
    combined = ET.Element('{'+ns+'}svg', width='510', height='970', viewBox='0 0 510 970')
    for name, y in [('er-core.svg',0), ('er-extensions.svg',515)]:
        part = ET.parse(dest/name).getroot()
        part.set('x','0'); part.set('y',str(y)); combined.append(part)
    ET.ElementTree(combined).write(dest/'er-final.svg', encoding='utf-8', xml_declaration=True)
    return core, extension
