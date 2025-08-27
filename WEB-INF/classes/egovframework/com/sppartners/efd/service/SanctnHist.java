package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 결재이력에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 13.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 13.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class SanctnHist implements Serializable {
	/** 결재이력ID */
	private String sanctnHistId;
	
	/** 품의정보ID */
	private String cnsulId;
	
	/** 결재정보ID */
	private String sanctnId;
	
	/** 결재순서 */
	private String sanctnOrdr;
	
	/** 결재자ID */
	private String sanctnerId;
	
	/** 결재유형 (공통코드 COM104 SANCTNER:결재자, SPPRTR:협조자, CC:참조자, RCVER:수신자) */
	private String sanctnTy;
	
	/** 결재유형명 */
	private String sanctnTyNm;
	
	/** 이력순서정보 */
	private Integer histOrdr;
	
	/** 승인유형 (공통코드 COM103 A:승인, R:반려, C:확인, S:대결, P:후열) */
	private String confmTy;
	
	/** 반환사유 */
	private String returnResn;
	
	/** 결재일시 */
	private String sanctnDt;
	
	/** 대결자ID */
	private String agentId;
	
	/** 직인정보 */
	private String offcsId;
	
	/** 한글파일ID */
	private String hwpFileId;
	
	/** 한글파일순번 */
	private Integer hwpFileSn;

	public String getSanctnHistId() {
		return sanctnHistId;
	}

	public void setSanctnHistId(String sanctnHistId) {
		this.sanctnHistId = sanctnHistId;
	}

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getSanctnId() {
		return sanctnId;
	}

	public void setSanctnId(String sanctnId) {
		this.sanctnId = sanctnId;
	}
	
	public String getSanctnTy() {
		return sanctnTy;
	}

	public void setSanctnTy(String sanctnTy) {
		this.sanctnTy = sanctnTy;
	}
	
	public String getSanctnTyNm() {
		return sanctnTyNm;
	}

	public void setSanctnTyNm(String sanctnTyNm) {
		this.sanctnTyNm = sanctnTyNm;
	}

	public String getSanctnOrdr() {
		return sanctnOrdr;
	}

	public void setSanctnOrdr(String sanctnOrdr) {
		this.sanctnOrdr = sanctnOrdr;
	}

	public String getSanctnerId() {
		return sanctnerId;
	}

	public void setSanctnerId(String sanctnerId) {
		this.sanctnerId = sanctnerId;
	}

	public Integer getHistOrdr() {
		return histOrdr;
	}

	public void setHistOrdr(Integer histOrdr) {
		this.histOrdr = histOrdr;
	}

	public String getConfmTy() {
		return confmTy;
	}

	public void setConfmTy(String confmTy) {
		this.confmTy = confmTy;
	}

	public String getReturnResn() {
		return returnResn;
	}

	public void setReturnResn(String returnResn) {
		this.returnResn = returnResn;
	}

	public String getSanctnDt() {
		return sanctnDt;
	}

	public void setSanctnDt(String sanctnDt) {
		this.sanctnDt = sanctnDt;
	}

	public String getAgentId() {
		return agentId;
	}

	public void setAgentId(String agentId) {
		this.agentId = agentId;
	}

	public String getOffcsId() {
		return offcsId;
	}

	public void setOffcsId(String offcsId) {
		this.offcsId = offcsId;
	}

	public String getHwpFileId() {
		return hwpFileId;
	}

	public void setHwpFileId(String hwpFileId) {
		this.hwpFileId = hwpFileId;
	}

	public Integer getHwpFileSn() {
		return hwpFileSn;
	}

	public void setHwpFileSn(Integer hwpFileSn) {
		this.hwpFileSn = hwpFileSn;
	}
}
