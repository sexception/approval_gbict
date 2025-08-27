package egovframework.com.uss.ion.mtg.service;

import java.io.Serializable;
import java.util.List;

/**
 * 개요
 * - 회의실참석자에 대한 Vo 클래스를 정의한다.
 *
 * 상세내용
 * - 회의실 참석자 항목을 관리한다.
 * @author 이용
 * @version 1.0
 * @created 07-15-2016 오후 11:08:56
 */


public class MtgPlaceAtdrnVO  implements Serializable {
	
	/**
	 * serialVersionUID
	 */
	private static final long serialVersionUID = 1L;
	/**
	 * 회의실 예약 Id
	 */
	private String resveId;
	/**
	 * 외부참석자 Id
	 */
	private String extrlAtdrnId;
	/**
	 * 외부참석자 e-mail
	 */
	private String atdrnEmail;
	/**
	 * 내부참석자  Id
	 */
	private String innerAtdrnId;
	/**
	 * 내부참석자  사용자 Id
	 */
	private String innerAtdrnUserId;
	/**
	 * 내부참석자  사용자 이름
	 */	
	private String innerAtdrnUserNm;
	/**
	 * 내부참석자  사용자 직책
	 */
	private String innerAtdrnRspofcNm;
	
	
	public String getInnerAtdrnRspofcNm() {
		return innerAtdrnRspofcNm;
	}
	public void setInnerAtdrnRspofcNm(String innerAtdrnRspofcNm) {
		this.innerAtdrnRspofcNm = innerAtdrnRspofcNm;
	}
	public String getInnerAtdrnUserNm() {
		return innerAtdrnUserNm;
	}
	public void setInnerAtdrnUserNm(String innerAtdrnUserNm) {
		this.innerAtdrnUserNm = innerAtdrnUserNm;
	}
	public String getInnerAtdrnUserId() {
		return innerAtdrnUserId;
	}
	public void setInnerAtdrnUserId(String innerAtdrnUserId) {
		this.innerAtdrnUserId = innerAtdrnUserId;
	}
	public String getInnerAtdrnId() {
		return innerAtdrnId;
	}
	public void setInnerAtdrnId(String innerAtdrnId) {
		this.innerAtdrnId = innerAtdrnId;
	}
	/**
	 * @return the resveId
	 */
	public String getResveId() {
		return resveId;
	}
	/**
	 * @param resveId the resveId to set
	 */
	public void setResveId(String resveId) {
		this.resveId = resveId;
	}
	/**
	 * @return the extrlAtdrnId
	 */
	public String getExtrlAtdrnId() {
		return extrlAtdrnId;
	}
	/**
	 * @param extrlAtdrnId the extrlAtdrnId to set
	 */
	public void setExtrlAtdrnId(String extrlAtdrnId) {
		this.extrlAtdrnId = extrlAtdrnId;
	}
	/**
	 * @return the atdrnEmail
	 */
	public String getAtdrnEmail() {
		return atdrnEmail;
	}
	/**
	 * @param atdrnEmail the atdrnEmail to set
	 */
	public void setAtdrnEmail(String atdrnEmail) {
		this.atdrnEmail = atdrnEmail;
	}
	
	
}
