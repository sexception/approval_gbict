package egovframework.com.sppartners.org.user.vo;

import java.io.Serializable;

public class OrgPassword implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 사용자 아이디
	 */
	private String emplyrId;

	/**
	 * 고유 ID
	 */
	private String esntlId;

	/**
	 * 패스워드
	 */
	private String password;

	/**
	 * 패스워드 정답
	 */
	private String passwordCnsr;

	public String getEmplyrId() {
		return emplyrId;
	}

	public void setEmplyrId(String emplyrId) {
		this.emplyrId = emplyrId;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getPasswordCnsr() {
		return passwordCnsr;
	}

	public void setPasswordCnsr(String passwordCnsr) {
		this.passwordCnsr = passwordCnsr;
	}
}
