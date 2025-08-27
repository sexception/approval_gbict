package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

import egovframework.com.cmm.LoginVO;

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
public class SanctnerLnVO extends SanctnerLn {
	
	/** 문서기안 서명 시 사용하는 번호 */
	private String approvalNo;
	
	/** 결재유형명(공통코드 COM104 SANCTNER:결재자, SPPRTR:협조자, 참조자:CC, 수신자:RCVER) */
	private String sanctnTyNm;
	
	/** 직책명 */
	private String rspofcNm;
	
	/** 직위명 */
	private String ofcpsNm;
	
	/** 결재자의 사용자 정보 */
	private LoginVO loginVO;
	
	public String getSanctnTyNm() {
		return sanctnTyNm;
	}

	public void setSanctnTyNm(String sanctnTyNm) {
		this.sanctnTyNm = sanctnTyNm;
	}

	public LoginVO getLoginVO() {
		return loginVO;
	}

	public void setLoginVO(LoginVO loginVO) {
		this.loginVO = loginVO;
	}

	public String getRspofcNm() {
		return rspofcNm;
	}

	public void setRspofcNm(String rspofcNm) {
		this.rspofcNm = rspofcNm;
	}

	public String getOfcpsNm() {
		return ofcpsNm;
	}

	public void setOfcpsNm(String ofcpsNm) {
		this.ofcpsNm = ofcpsNm;
	}

	public String getApprovalNo() {
		return approvalNo;
	}

	public void setApprovalNo(String approvalNo) {
		this.approvalNo = approvalNo;
	}
}
