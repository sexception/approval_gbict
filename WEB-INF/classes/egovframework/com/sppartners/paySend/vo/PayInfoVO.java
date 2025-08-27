package egovframework.com.sppartners.paySend.vo;

import java.io.Serializable;
import java.util.List;

@SuppressWarnings("serial")
public class PayInfoVO implements Serializable {

	/**
	 * 급여정보_시퀀스
	 */
	private String payInfoNo;
	/**
	 * 등록일자
	 */
	private String registDate;
	/**
	 * 급여 상세정보
	 */
	private List<Excel> payInfoDetail;
	
	private List<String> aa;
	
	
	public List<String> getAa() {
		return aa;
	}
	public void setAa(List<String> aa) {
		this.aa = aa;
	}
	public String getPayInfoNo() {
		return payInfoNo;
	}
	public void setPayInfoNo(String payInfoNo) {
		this.payInfoNo = payInfoNo;
	}
	public String getRegistDate() {
		return registDate;
	}
	public void setRegistDate(String registDate) {
		this.registDate = registDate;
	}
	public List<Excel> getPayInfoDetail() {
		return payInfoDetail;
	}
	public void setPayInfoDetail(List<Excel> payInfoDetail) {
		this.payInfoDetail = payInfoDetail;
	}
}
