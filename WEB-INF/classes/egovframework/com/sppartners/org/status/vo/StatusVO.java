package egovframework.com.sppartners.org.status.vo;

import java.io.Serializable;

public class StatusVO implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 최초 등록자 ID
	 */
	private String frstRegisterId;

	/**
	 * 일정구분
	 */
	private String schdulSe;

	public String getFrstRegisterId() {
		return frstRegisterId;
	}

	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}

	public String getSchdulSe() {
		return schdulSe;
	}

	public void setSchdulSe(String schdulSe) {
		this.schdulSe = schdulSe;
	}

}
