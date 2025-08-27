package egovframework.com.sppartners.cmnuse.assets.service;

import egovframework.com.cmm.ComDefaultVO;

public class AssetsHist extends ComDefaultVO {

	/**
	 * serialVersionUID
	 */
	private static final long serialVersionUID = 1L;

	/**
	 * 리플 ID
	 */
	private String assetshistId;

	/**
	 * 자산 ID
	 */
	private String cmnuseassetsId;

	/**
	 * 리플 내용
	 */
	private String assetsHistCn;

	/**
	 * 최초등록아이디
	 */
	private String frstRegisterId;

	/**
	 * 최초등록시점
	 */
	private String frstRegistPnttm;

	/**
	 * 최종수정자ID
	 */
	private String lastUpdusrId;

	/**
	 * 최종수정시점
	 */
	private String lastUpdtPnttm;

	public String getAssetshistId() {
		return assetshistId;
	}

	public void setAssetshistId(String assetshistId) {
		this.assetshistId = assetshistId;
	}

	public String getCmnuseassetsId() {
		return cmnuseassetsId;
	}

	public void setCmnuseassetsId(String cmnuseassetsId) {
		this.cmnuseassetsId = cmnuseassetsId;
	}

	public String getAssetsHistCn() {
		return assetsHistCn;
	}

	public void setAssetsHistCn(String assetsHistCn) {
		this.assetsHistCn = assetsHistCn;
	}

	public String getFrstRegisterId() {
		return frstRegisterId;
	}

	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}

	public String getFrstRegistPnttm() {
		return frstRegistPnttm;
	}

	public void setFrstRegistPnttm(String frstRegistPnttm) {
		this.frstRegistPnttm = frstRegistPnttm;
	}

	public String getLastUpdusrId() {
		return lastUpdusrId;
	}

	public void setLastUpdusrId(String lastUpdusrId) {
		this.lastUpdusrId = lastUpdusrId;
	}

	public String getLastUpdtPnttm() {
		return lastUpdtPnttm;
	}

	public void setLastUpdtPnttm(String lastUpdtPnttm) {
		this.lastUpdtPnttm = lastUpdtPnttm;
	}

	@Override
	public String toString() {
		return "AssetsHist [assetshistId=" + assetshistId + ", cmnuseassetsId="
				+ cmnuseassetsId + ", assetsHistCn=" + assetsHistCn
				+ ", frstRegisterId=" + frstRegisterId + ", frstRegistPnttm="
				+ frstRegistPnttm + ", lastUpdusrId=" + lastUpdusrId
				+ ", lastUpdtPnttm=" + lastUpdtPnttm + "]";
	}

}
