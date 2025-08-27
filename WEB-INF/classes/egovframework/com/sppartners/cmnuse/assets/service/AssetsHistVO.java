package egovframework.com.sppartners.cmnuse.assets.service;

import java.io.Serializable;

public class AssetsHistVO extends AssetsHist implements Serializable {

	/**
	 * serialVersionUID
	 */
	private static final long serialVersionUID = 1L;

	private String frstRegisterNm;

	public String getFrstRegisterNm() {
		return frstRegisterNm;
	}

	public void setFrstRegisterNm(String frstRegisterNm) {
		this.frstRegisterNm = frstRegisterNm;
	}

}
