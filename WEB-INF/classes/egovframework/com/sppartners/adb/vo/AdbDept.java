package egovframework.com.sppartners.adb.vo;


public class AdbDept extends AdbTree {

	private static final long serialVersionUID = 1L;

	/**
	 * 부서 ID
	 */
	private String orgnztId;

	/**
	 * 상위 부서 ID
	 */
	private String parentOrgnztId;

	/**
	 * 부서명
	 */
	private String orgnztNm;

	/**
	 * 부서설명
	 */
	private String orgnztDc;

	public String getOrgnztId() {
		return orgnztId;
	}

	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}

	public String getParentOrgnztId() {
		return parentOrgnztId;
	}

	public void setParentOrgnztId(String parentOrgnztId) {
		this.parentOrgnztId = parentOrgnztId;
	}

	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}

	public String getOrgnztDc() {
		return orgnztDc;
	}

	public void setOrgnztDc(String orgnztDc) {
		this.orgnztDc = orgnztDc;
	}

	@Override
	public String toString() {
		return "AdbDept [orgnztId=" + orgnztId + ", parentOrgnztId="
				+ parentOrgnztId + ", orgnztNm=" + orgnztNm + ", orgnztDc="
				+ orgnztDc + "]";
	}

}
