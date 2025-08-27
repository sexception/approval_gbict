package egovframework.com.sppartners.org.user.vo;

public class UserVO extends User {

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

	/**
	 * 사용자 상태 코드값
	 */
	public String status;

	/**
	 * 사용자 상태 코드명
	 */
	public String statusNm;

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

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getStatusNm() {
		return statusNm;
	}

	public void setStatusNm(String statusNm) {
		this.statusNm = statusNm;
	}

}
