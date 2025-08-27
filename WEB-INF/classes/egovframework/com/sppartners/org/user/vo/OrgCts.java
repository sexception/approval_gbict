package egovframework.com.sppartners.org.user.vo;

import java.io.Serializable;

public class OrgCts implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 고유ID
	 */
	public String esntlId;

	/**
	 * 겸직 고유ID
	 */
	public String ctsEsntlId;

	/**
	 * 조직ID
	 */
	public String orgnztId;

	/**
	 * 직책ID
	 */
	public String rspofcId;

	/**
	 * 조직명
	 */
	private String orgnztNm;

	/**
	 * 직책명
	 */
	private String rspofcNm;

	/**
	 * 삭제 여부
	 */
	private String deleteAt = "N";

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getCtsEsntlId() {
		return ctsEsntlId;
	}

	public void setCtsEsntlId(String ctsEsntlId) {
		this.ctsEsntlId = ctsEsntlId;
	}

	public String getOrgnztId() {
		return orgnztId;
	}

	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}

	public String getRspofcId() {
		return rspofcId;
	}

	public void setRspofcId(String rspofcId) {
		this.rspofcId = rspofcId;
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

	public String getDeleteAt() {
		return deleteAt;
	}

	public void setDeleteAt(String deleteAt) {
		this.deleteAt = deleteAt;
	}

}
