package egovframework.com.cop.smt.djm.service;

import java.io.Serializable;

public class DeptJobCharger implements Serializable {

	private static final long serialVersionUID = 1L;

	/** 부서업무담당자정보ID */
	private String deptJobChargerId;
	/** 부서업무ID */
	private String deptJobId;
	/** 담당자ID */
	private String chargerId;
	/** 담당자확인시점 */
	private String chargerCnfirmPnttm;

	/** 담당자명 */
	private String chargerNm;
	/** 직위 */
	private String ofcpsNm;
	/** 직책 */
	private String rspofcNm;
	/** 부서 */
	private String orgnztNm;

	public String getDeptJobChargerId() {
		return deptJobChargerId;
	}
	public void setDeptJobChargerId(String deptJobChargerId) {
		this.deptJobChargerId = deptJobChargerId;
	}
	public String getDeptJobId() {
		return deptJobId;
	}
	public void setDeptJobId(String deptJobId) {
		this.deptJobId = deptJobId;
	}
	public String getChargerId() {
		return chargerId;
	}
	public void setChargerId(String chargerId) {
		this.chargerId = chargerId;
	}
	public String getChargerCnfirmPnttm() {
		return chargerCnfirmPnttm;
	}
	public void setChargerCnfirmPnttm(String chargerCnfirmPnttm) {
		this.chargerCnfirmPnttm = chargerCnfirmPnttm;
	}
	public String getChargerNm() {
		return chargerNm;
	}
	public void setChargerNm(String chargerNm) {
		this.chargerNm = chargerNm;
	}
	public String getOfcpsNm() {
		return ofcpsNm;
	}
	public void setOfcpsNm(String ofcpsNm) {
		this.ofcpsNm = ofcpsNm;
	}
	public String getRspofcNm() {
		return rspofcNm;
	}
	public void setRspofcNm(String rspofcNm) {
		this.rspofcNm = rspofcNm;
	}
	public String getOrgnztNm() {
		return orgnztNm;
	}
	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}
}
