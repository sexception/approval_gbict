package froala.editor;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * 에디터파일 VO
 * @author 임종호
 *
 */
@SuppressWarnings("serial")
public class EditorFileVO  implements Serializable{
	// 파일ID
	private String fileId;
	//링크
	private String link;
	// 총경로
	private String fullPath;
	// 파일확장자
	private String fileExtsn;
	// 원본파일명
	private String originFileNm;
	// 저장파일명
	private String sysFileNm;
	// 업로드경로
	private String uploadDir;
	// 파일크기
	private Long fileSize;
	// 파일확장자
	private String mime;
	// 등록자
	private String registerId;
	// 등록일시
	private String registPnttm;
	// 페이지수(pdf,tif,tiff)
	private Integer pageCnt;

	private List<EditorFileVO> fileList;

	public String getFileId() {
		return fileId;
	}
	public void setFileId(String fileId) {
		this.fileId = fileId;
	}
	public String getLink() {
		return link;
	}
	public void setLink(String link) {
		this.link = link;
	}
	public String getFullPath() {
		return fullPath;
	}
	public void setFullPath(String fullPath) {
		this.fullPath = fullPath;
	}
	public String getFileExtsn() {
		return fileExtsn;
	}
	public void setFileExtsn(String fileExtsn) {
		this.fileExtsn = fileExtsn;
	}
	public String getOriginFileNm() {
		return originFileNm;
	}
	public void setOriginFileNm(String originFileNm) {
		this.originFileNm = originFileNm;
	}
	public String getSysFileNm() {
		return sysFileNm;
	}
	public void setSysFileNm(String sysFileNm) {
		this.sysFileNm = sysFileNm;
	}
	public String getUploadDir() {
		return uploadDir;
	}
	public void setUploadDir(String uploadDir) {
		this.uploadDir = uploadDir;
	}
	public Long getFileSize() {
		return fileSize;
	}
	public void setFileSize(Long fileSize) {
		this.fileSize = fileSize;
	}
	public String getMime() {
		return mime;
	}
	public void setMime(String mime) {
		this.mime = mime;
	}
	public EditorFileVO(String link) {
		super();
		this.link = link;
	}
	public String getRegisterId() {
		return registerId;
	}
	public void setRegisterId(String registerId) {
		this.registerId = registerId;
	}
	public String getRegistPnttm() {
		return registPnttm;
	}
	public void setRegistPnttm(String registPnttm) {
		this.registPnttm = registPnttm;
	}
	public Integer getPageCnt() {
		return pageCnt;
	}
	public void setPageCnt(Integer pageCnt) {
		this.pageCnt = pageCnt;
	}
	public List<EditorFileVO> getFileList() {
		if (this.fileList == null) {
			return null;
		} else {
			List<EditorFileVO> list = this.fileList;
			return list;
		}
	}
	public void setFileList(List<EditorFileVO> fileList) {
		if (fileList != null) {
			this.fileList = new ArrayList<EditorFileVO>();
			for (EditorFileVO vo : fileList) {
				this.fileList.add(vo);
			}
		}
	}
	public EditorFileVO() {
		super();
	}
}