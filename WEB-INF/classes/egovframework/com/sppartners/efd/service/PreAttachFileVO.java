package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

import egovframework.com.cmm.LoginVO;

/**
 * 이전데이터 파일에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 11.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 11.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class PreAttachFileVO implements Serializable {
	
	/** 문서아이디 */
	private String documentId;
	
	/** 파일 경로 */
	private String filePath;
	
	/** 파일명 */
	private String fileName;
	
	/** 파일 타입(확장자) */
	private String fileType;
	
	/** 실저장 파일명 */
	private String fileGUID;
	
	/** 파일 사이즈 */
	private String fileLength;

	public String getFilePath() {
		return filePath;
	}

	public void setFilePath(String filePath) {
		this.filePath = filePath;
	}

	public String getFileName() {
		return fileName;
	}

	public void setFileName(String fileName) {
		this.fileName = fileName;
	}

	public String getFileType() {
		return fileType;
	}

	public void setFileType(String fileType) {
		this.fileType = fileType;
	}

	public String getFileGUID() {
		return fileGUID;
	}

	public void setFileGUID(String fileGUID) {
		this.fileGUID = fileGUID;
	}

	public String getDocumentId() {
		return documentId;
	}

	public void setDocumentId(String documentId) {
		this.documentId = documentId;
	}

	public String getFileLength() {
		return fileLength;
	}

	public void setFileLength(String fileLength) {
		this.fileLength = fileLength;
	}
}
