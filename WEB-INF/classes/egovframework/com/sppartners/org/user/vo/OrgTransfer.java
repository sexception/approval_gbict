package egovframework.com.sppartners.org.user.vo;

import java.io.Serializable;

public class OrgTransfer implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 고유ID
	 */
	public String esntlId;

	/**
	 * 공유자 고유ID
	 */
	public String transferEsntlId;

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

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getTransferEsntlId() {
		return transferEsntlId;
	}

	public void setTransferEsntlId(String transferEsntlId) {
		this.transferEsntlId = transferEsntlId;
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

	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("OrgTransfer [esntlId=").append(super.toString()).append(",");
		builder.append("OrgTransfer [esntlId=").append(esntlId)
				.append(", transferEsntlId=").append(transferEsntlId)
				.append(", orgnztId=").append(orgnztId).append(", rspofcId=")
				.append(rspofcId).append(", orgnztNm=").append(orgnztNm)
				.append(", rspofcNm=").append(rspofcNm).append("]");
		return builder.toString();
	}
	
}