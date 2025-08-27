package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 결재자선정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 11.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 11.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class SanctnerLn implements Serializable {
	
	/** 결재정보 */
	private String sanctnId;
	
	/** 결재순서 */
	private String sanctnOrdr;
	
	/** 결재자ID */
	private String sanctnerId;
	
	/** 결재자이름 */
	private String userNm;
	
	/** 결재유형 (공통코드 COM104 SANCTNER:결재자, SPPRTR:협조자, 참조자:CC, 수신자:RCVER, 공석:VACANCY) */
	private String sanctnTy;

	public String getSanctnId() {
		return sanctnId;
	}

	public void setSanctnId(String sanctnId) {
		this.sanctnId = sanctnId;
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

	public String getSanctnTy() {
		return sanctnTy;
	}

	public void setSanctnTy(String sanctnTy) {
		this.sanctnTy = sanctnTy;
	}

	public String getUserNm() {
		return userNm;
	}

	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}

}
