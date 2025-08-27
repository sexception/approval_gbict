package froala.editor;

import java.util.HashMap;
import java.util.Map;

import org.apache.commons.lang.StringEscapeUtils;

/**
 * 에디터 VO
 * @author 임종호
 *
 */
public class EditorVO {
	private Long id;
	private String contents;
	
	public Long getId() {
		return id;
	}
	public void setId(Long id) {
		this.id = id;
	}
	public String getContents() {
		return StringEscapeUtils.unescapeHtml(contents);
	}
	public void setContents(String contents) {
		this.contents = contents;
	}
	
	public Map<String, Object> convertMap() {
		Map<String, Object> rMap = new HashMap<>();
		rMap.put("id", id);
		rMap.put("contents", contents);
		return rMap;
	}
}
