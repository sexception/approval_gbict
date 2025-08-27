package egovframework.com.sppartners.org.dept.vo;

import java.io.Serializable;

public class DeptMvmn implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 고유 ID
	 */
	public String esntlId;

	/**
	 * 이전 조직 아이디
	 */
	public String beforeOrgnztId;

	/**
	 * 이전 조직명
	 */
	public String beforeOrgnztNm;

	/**
	 * 현재 조직 아이디
	 */
	public String nowOrgnztId;

	/**
	 * 현재 조직명
	 */
	public String nowOrgnztNm;

	/**
	 * 최초 등록 시점
	 */
	public String frstRegistPnttm;

	/**
	 * 최초 등록자 ID
	 */
	public String frstRegisterId;

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getBeforeOrgnztId() {
		return beforeOrgnztId;
	}

	public void setBeforeOrgnztId(String beforeOrgnztId) {
		this.beforeOrgnztId = beforeOrgnztId;
	}

	public String getBeforeOrgnztNm() {
		return beforeOrgnztNm;
	}

	public void setBeforeOrgnztNm(String beforeOrgnztNm) {
		this.beforeOrgnztNm = beforeOrgnztNm;
	}

	public String getNowOrgnztId() {
		return nowOrgnztId;
	}

	public void setNowOrgnztId(String nowOrgnztId) {
		this.nowOrgnztId = nowOrgnztId;
	}

	public String getNowOrgnztNm() {
		return nowOrgnztNm;
	}

	public void setNowOrgnztNm(String nowOrgnztNm) {
		this.nowOrgnztNm = nowOrgnztNm;
	}

	public String getFrstRegistPnttm() {
		return frstRegistPnttm;
	}

	public void setFrstRegistPnttm(String frstRegistPnttm) {
		this.frstRegistPnttm = frstRegistPnttm;
	}

	public String getFrstRegisterId() {
		return frstRegisterId;
	}

	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}

}
