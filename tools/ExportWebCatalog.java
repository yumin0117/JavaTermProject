import com.google.gson.*;
import kr.ac.yumin.playlist.config.Database;
import kr.ac.yumin.playlist.dao.MediaDao;
import kr.ac.yumin.playlist.service.*;
import java.nio.file.*;
import java.time.*;
import java.util.*;

public class ExportWebCatalog {
 public static void main(String[] args) throws Exception {
  Gson json=new GsonBuilder()
    .registerTypeAdapter(LocalDate.class,(JsonSerializer<LocalDate>)(v,t,c)->new JsonPrimitive(v.toString()))
    .registerTypeAdapter(LocalDateTime.class,(JsonSerializer<LocalDateTime>)(v,t,c)->new JsonPrimitive(v.toString())).create();
  List<Map<String,Object>> tracks=new ArrayList<>();
  var albums=new AlbumService();var videos=new OnlineVideoService();
  try(var c=Database.open()) {
   var source=new MediaDao().catalog(c);
   if(source.size()!=150)throw new IllegalStateException("Expected 150 public tracks");
   int order=0;
   for(var media:source) {
    if(media.resource()!=null)throw new IllegalStateException("Private audio must not be exported");
    var s=media.song();Map<String,Object> row=new LinkedHashMap<>();
    row.put("id",s.id());row.put("title",s.title());row.put("artists",s.artists());row.put("album",s.album());
    row.put("genre",s.genre());row.put("seconds",s.seconds());row.put("coverUrl",media.coverUrl());row.put("sortOrder",++order);
    row.put("albumDetail",albums.load(s.id(),false));row.put("video",videos.resolve(s.id()));tracks.add(row);
   }
  }
  String text=json.toJson(Map.of("catalogCount",tracks.size(),"source","Public metadata snapshot; no accounts, files, favorites or orders","tracks",tracks));
  if(text.contains("local-audio/")||text.contains("member.secret"))throw new IllegalStateException("Private data detected");
  Files.writeString(Path.of("hosting/catalog.seed.json"),text,java.nio.charset.StandardCharsets.UTF_8);
  System.out.println("Exported public catalog: "+tracks.size()+" tracks with album facts, credits and official video IDs.");
 }
}
