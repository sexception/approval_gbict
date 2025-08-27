package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 초과근무내역상세정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 22.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 22.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class OtsCnsulDetail implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 근무자ID */
	private String esntlId;
	
	/** 근무자명 */
	private String userNm;
	
	/** 근무종류 */
	private String otsTy;
	
	/** 근무내용 */
	private String otsCn;
	
	/** 비고 */
	private String otsRm;
	
	/** 근무시간_시작 */
	private String sTime;
	
	/** 근무시간_끝 */
	private String eTime;
	
	/** 등록순서 */
	private Integer regNum;
	
	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getUserNm() {
		return userNm;
	}

	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}

	public String getOtsTy() {
		return otsTy;
	}

	public void setOtsTy(String otsTy) {
		this.otsTy = otsTy;
	}

	public String getOtsCn() {
		return otsCn;
	}

	public void setOtsCn(String otsCn) {
		this.otsCn = otsCn;
	}

	public String getOtsRm() {
		return otsRm;
	}

	public void setOtsRm(String otsRm) {
		this.otsRm = otsRm;
	}

	public String getsTime() {
		return sTime;
	}

	public void setsTime(String sTime) {
		this.sTime = sTime;
	}

	public String geteTime() {
		return eTime;
	}

	public void seteTime(String eTime) {
		this.eTime = eTime;
	}

	public Integer getRegNum() {
		return regNum;
	}

	public void setRegNum(Integer regNum) {
		this.regNum = regNum;
	}
}
