package egovframework.com.sppartners.adb.vo;

public class AdbUserVO extends AdbUser {

	private static final long serialVersionUID = 1L;

	/**
	 * 조직명
	 */
	public String orgnztNm;

	/**
	 * 직위명
	 */
	public String ofcpsNm;

	/**
	 * 직책명
	 */
	public String rspofcNm;
	
	/**
	 * 최근접속일자
	 */
	public String loginlog;
	
	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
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
	
	public String getLoginlog() {
		return loginlog;
	}

	public void setLoginlog(String loginlog) {
		this.loginlog = loginlog;
	}

	@Override
	public String toString() {
		return "AdbUserVO [orgnztNm=" + orgnztNm + ", ofcpsNm=" + ofcpsNm
				+ ", rspofcNm=" + rspofcNm + ", loginlog=" + loginlog + "]";
	}
	
}
