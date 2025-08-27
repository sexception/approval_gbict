package egovframework.com.sppartners.bndt.vo;

import java.io.Serializable;

public class Bndt implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 당직 아이디
	 */
	private String bndtId;

	/**
	 * 담당자 아이디
	 */
	private String charger;

	/**
	 * 직무(당직)명령 날짜
	 */
	private String dtycmmndDate;

	/**
	 * 직무(당직)명령 받은 직원
	 */
	private String dtycmmndUserId;

	/**
	 * 직무(당직)명령 수행 한 직원
	 */
	private String excUserId;

	/**
	 * 결재상태
	 * 0:당직명령, 1:결재요청, 2:담당자 승인, 3:결재자(팀장) 승인.
	 */
	private String sanctnSttus = "0";

	/**
	 * 결재자ID
	 */
	private String sanctnerId;

	/**
	 * 담당자 결재시점
	 */
	private String chargerPnttm;

	/**
	 * 결재시점
	 */
	private String sanctnPnttm;

	/**
	 * 비고
	 */
	private String rm;

	/**
	 * 최초등록아이디
	 */
	private String frstRegisterId = "";
	/**
	 * 최초등록시점
	 */
	private String frstRegisterPnttm = "";
	/**
	 * 최종수정자ID
	 */
	private String lastUpdusrId = "";
	/**
	 * 최종수정시점
	 */
	private String lastUpdusrPnttm = "";

	public String getBndtId() {
		return bndtId;
	}

	public void setBndtId(String bndtId) {
		this.bndtId = bndtId;
	}

	public String getCharger() {
		return charger;
	}

	public void setCharger(String charger) {
		this.charger = charger;
	}

	public String getDtycmmndDate() {
		return dtycmmndDate;
	}

	public void setDtycmmndDate(String dtycmmndDate) {
		this.dtycmmndDate = dtycmmndDate;
	}

	public String getDtycmmndUserId() {
		return dtycmmndUserId;
	}

	public void setDtycmmndUserId(String dtycmmndUserId) {
		this.dtycmmndUserId = dtycmmndUserId;
	}

	public String getExcUserId() {
		return excUserId;
	}

	public void setExcUserId(String excUserId) {
		this.excUserId = excUserId;
	}

	public String getSanctnSttus() {
		return sanctnSttus;
	}

	public void setSanctnSttus(String sanctnSttus) {
		this.sanctnSttus = sanctnSttus;
	}

	public String getSanctnerId() {
		return sanctnerId;
	}

	public void setSanctnerId(String sanctnerId) {
		this.sanctnerId = sanctnerId;
	}

	public String getChargerPnttm() {
		return chargerPnttm;
	}

	public void setChargerPnttm(String chargerPnttm) {
		this.chargerPnttm = chargerPnttm;
	}

	public String getSanctnPnttm() {
		return sanctnPnttm;
	}

	public void setSanctnPnttm(String sanctnPnttm) {
		this.sanctnPnttm = sanctnPnttm;
	}

	public String getRm() {
		return rm;
	}

	public void setRm(String rm) {
		this.rm = rm;
	}

	public String getFrstRegisterId() {
		return frstRegisterId;
	}

	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}

	public String getFrstRegisterPnttm() {
		return frstRegisterPnttm;
	}

	public void setFrstRegisterPnttm(String frstRegisterPnttm) {
		this.frstRegisterPnttm = frstRegisterPnttm;
	}

	public String getLastUpdusrId() {
		return lastUpdusrId;
	}

	public void setLastUpdusrId(String lastUpdusrId) {
		this.lastUpdusrId = lastUpdusrId;
	}

	public String getLastUpdusrPnttm() {
		return lastUpdusrPnttm;
	}

	public void setLastUpdusrPnttm(String lastUpdusrPnttm) {
		this.lastUpdusrPnttm = lastUpdusrPnttm;
	}

	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("Bndt [bndtId=").append(bndtId).append(", charger=")
				.append(charger).append(", dtycmmndDate=").append(dtycmmndDate)
				.append(", dtycmmndUserId=").append(dtycmmndUserId)
				.append(", excUserId=").append(excUserId)
				.append(", sanctnSttus=").append(sanctnSttus)
				.append(", sanctnerId=").append(sanctnerId)
				.append(", chargerPnttm=").append(chargerPnttm)
				.append(", sanctnPnttm=").append(sanctnPnttm).append(", rm=")
				.append(rm).append(", frstRegisterId=").append(frstRegisterId)
				.append(", frstRegisterPnttm=").append(frstRegisterPnttm)
				.append(", lastUpdusrId=").append(lastUpdusrId)
				.append(", lastUpdusrPnttm=").append(lastUpdusrPnttm)
				.append("]");
		return builder.toString();
	}
}
