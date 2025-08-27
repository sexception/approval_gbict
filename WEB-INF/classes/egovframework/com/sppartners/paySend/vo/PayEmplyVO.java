package egovframework.com.sppartners.paySend.vo;

import java.io.Serializable;
import java.util.List;

@SuppressWarnings("serial")
public class PayEmplyVO implements Serializable {
	
	/**
	 * 직원_시퀀스번호
	 */
	private String emplyNo;
	/**
	 * 직원_사원번호
	 */
	private String emplyId;

	/**
	 * 직원_이름
	 */
	private String name;
	/**
	 * Vo리스트
	 */
	private List<PayEmplyVO> getPayEmplyVoList;
	/**
	 * 직원_이메일
	 */
	private String email;
	
	/**
	 * 직원_계좌번호
	 */
	private String account;
	
	public String getEmplyNo() {
		return emplyNo;
	}
	public void setEmplyNo(String emplyNo) {
		this.emplyNo = emplyNo;
	}
	public String getEmplyId() {
		return emplyId;
	}
	public void setEmplyId(String emplyId) {
		this.emplyId = emplyId;
	}
	public String getAccount() {
		return account;
	}
	public void setAccount(String account) {
		this.account = account;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public List<PayEmplyVO> getGetPayEmplyVoList() {
		return getPayEmplyVoList;
	}
	public void setGetPayEmplyVoList(List<PayEmplyVO> getPayEmplyVoList) {
		this.getPayEmplyVoList = getPayEmplyVoList;
	}
}
