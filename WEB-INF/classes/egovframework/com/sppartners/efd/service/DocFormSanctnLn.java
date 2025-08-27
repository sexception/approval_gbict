package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 문서양식결재선 관리에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 5.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 5.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class DocFormSanctnLn implements Serializable {
	/** 문서양식 ID */
	private String docFormId;
	
	/** 결재순서 */
	private String sanctnOrdr;
	
	/** 결재유형 */
	private String sanctnTy;
	
	/** 결재자ID */
	private String sanctnerId;
	
	/** 직책ID */
	private String rspofcId;

	public String getDocFormId() {
		return docFormId;
	}

	public void setDocFormId(String docFormId) {
		this.docFormId = docFormId;
	}

	public String getSanctnOrdr() {
		return sanctnOrdr;
	}

	public void setSanctnOrdr(String sanctnOrdr) {
		this.sanctnOrdr = sanctnOrdr;
	}

	public String getSanctnTy() {
		return sanctnTy;
	}

	public void setSanctnTy(String sanctnTy) {
		this.sanctnTy = sanctnTy;
	}

	public String getSanctnerId() {
		return sanctnerId;
	}

	public void setSanctnerId(String sanctnerId) {
		this.sanctnerId = sanctnerId;
	}

	public String getRspofcId() {
		return rspofcId;
	}

	public void setRspofcId(String rspofcId) {
		this.rspofcId = rspofcId;
	}
}
