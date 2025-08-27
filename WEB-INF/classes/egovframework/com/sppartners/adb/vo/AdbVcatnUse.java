package egovframework.com.sppartners.adb.vo;

import java.io.Serializable;

public class AdbVcatnUse implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 휴가 사용 아이디
	 */
	private String vcatnUseId;

	/**
	 * 휴가 시작일
	 */
	private String bgnde;

	/**
	 * 휴가 종료일
	 */
	private String endde;

	/**
	 * 휴가 구분
	 */
	private String vcatnSe;

	/**
	 * 휴가 일수
	 */
	private String useDaycnt;

	/**
	 * 사용자 고유 아이디
	 */
	private String esntlId;

	/**
	 * 최초 등록 시점
	 */
	private String firstRegisTpnttm;

	/**
	 * 휴가 년도
	 */
	private String useYear;

	public String getVcatnUseId() {
		return vcatnUseId;
	}

	public void setVcatnUseId(String vcatnUseId) {
		this.vcatnUseId = vcatnUseId;
	}

	public String getBgnde() {
		return bgnde;
	}

	public void setBgnde(String bgnde) {
		this.bgnde = bgnde;
	}

	public String getEndde() {
		return endde;
	}

	public void setEndde(String endde) {
		this.endde = endde;
	}

	public String getVcatnSe() {
		return vcatnSe;
	}

	public void setVcatnSe(String vcatnSe) {
		this.vcatnSe = vcatnSe;
	}

	public String getUseDaycnt() {
		return useDaycnt;
	}

	public void setUseDaycnt(String useDaycnt) {
		this.useDaycnt = useDaycnt;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getFirstRegisTpnttm() {
		return firstRegisTpnttm;
	}

	public void setFirstRegisTpnttm(String firstRegisTpnttm) {
		this.firstRegisTpnttm = firstRegisTpnttm;
	}

	public String getUseYear() {
		return useYear;
	}

	public void setUseYear(String useYear) {
		this.useYear = useYear;
	}

}
