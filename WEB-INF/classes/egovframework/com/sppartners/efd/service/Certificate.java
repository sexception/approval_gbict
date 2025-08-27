package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 증명서발급에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 12. 6.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 12. 6.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class Certificate implements Serializable {
	/** 증명서발급신청ID */
	private String cfcId;
	
	/** 재직, 경력 구분 */
	private String gubun;
	
	/** 근무부서 */
	private String orgnztNm;
	
	/** 직책 */
	private String rspofcNm;
	
	/** 성명 */
	private String cfcName;
	
	/** 생년월일 */
	private String birth;
	
	/** 주소 */
	private String adres;
	
	/** 입사일 */
	private String inDate;
	
	/** 퇴사일 */
	private String outDate;
	
	/** 근무기간 */
	private String cfcRange;
	
	/** 용도 */
	private String cfcUse;
	
	/** 기타 */
	private String etc;
	
	/** 등록일 */
	private String regDate;
	
	/** 등록자 */
	private String regId;
	
	/** 품의정보ID */
	private String cnsulId;
	
	/** 출력여부 */
	private String printAt;
	
	/** 제출처 */
	private String submissionPlace = "";

	public String getCfcId() {
		return cfcId;
	}

	public void setCfcId(String cfcId) {
		this.cfcId = cfcId;
	}

	public String getGubun() {
		return gubun;
	}

	public void setGubun(String gubun) {
		this.gubun = gubun;
	}

	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}

	public String getRspofcNm() {
		return rspofcNm;
	}

	public void setRspofcNm(String rspofcNm) {
		this.rspofcNm = rspofcNm;
	}

	public String getCfcName() {
		return cfcName;
	}

	public void setCfcName(String cfcName) {
		this.cfcName = cfcName;
	}

	public String getBirth() {
		return birth;
	}

	public void setBirth(String birth) {
		this.birth = birth;
	}

	public String getAdres() {
		return adres;
	}

	public void setAdres(String adres) {
		this.adres = adres;
	}

	public String getInDate() {
		return inDate;
	}

	public void setInDate(String inDate) {
		this.inDate = inDate;
	}

	public String getOutDate() {
		return outDate;
	}

	public void setOutDate(String outDate) {
		this.outDate = outDate;
	}

	public String getCfcRange() {
		return cfcRange;
	}

	public void setCfcRange(String cfcRange) {
		this.cfcRange = cfcRange;
	}

	public String getCfcUse() {
		return cfcUse;
	}

	public void setCfcUse(String cfcUse) {
		this.cfcUse = cfcUse;
	}

	public String getEtc() {
		return etc;
	}

	public void setEtc(String etc) {
		this.etc = etc;
	}

	public String getRegDate() {
		return regDate;
	}

	public void setRegDate(String regDate) {
		this.regDate = regDate;
	}

	public String getRegId() {
		return regId;
	}

	public void setRegId(String regId) {
		this.regId = regId;
	}

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getPrintAt() {
		return printAt;
	}

	public void setPrintAt(String printAt) {
		this.printAt = printAt;
	}

	public String getSubmissionPlace () {
		return submissionPlace;
	}

	public void setSubmissionPlace (String submissionPlace) {
		this.submissionPlace = submissionPlace;
	}
}
