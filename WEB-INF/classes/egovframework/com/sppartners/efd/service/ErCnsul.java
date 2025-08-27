package egovframework.com.sppartners.efd.service;

import java.io.Serializable;
import java.util.List;

/**
 * 검사조서정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 22.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 22.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class ErCnsul implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 계약명 */
	private String erSj;
	
	/** 계약자 */
	private String erNm;
	
	/** 계약일자 */
	private String contractDate;
	
	/** 계약금액1 */
	private String erMoney1;
	
	/** 계약금액2 */
	private String erMoney2;
	
	/** 계약기간_시작 */
	private String erSDate;
	
	/** 계약기간_끝 */
	private String erEDate;
	
	/** 완료일자 */
	private String completeDate;
	
	/** 기타사항 */
	private String etc;
	
	/** 년도 */
	private String year;
	
	/** 월 */
	private String month;
	
	/** 일 */
	private String day;
	
	/** 수행률 */
	private String erRate;

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getErSj() {
		return erSj;
	}

	public void setErSj(String erSj) {
		this.erSj = erSj;
	}

	public String getErNm() {
		return erNm;
	}

	public void setErNm(String erNm) {
		this.erNm = erNm;
	}

	public String getContractDate() {
		return contractDate;
	}

	public void setContractDate(String contractDate) {
		this.contractDate = contractDate;
	}

	public String getErMoney1() {
		return erMoney1;
	}

	public void setErMoney1(String erMoney1) {
		this.erMoney1 = erMoney1;
	}

	public String getErMoney2() {
		return erMoney2;
	}

	public void setErMoney2(String erMoney2) {
		this.erMoney2 = erMoney2;
	}

	public String getErSDate() {
		return erSDate;
	}

	public void setErSDate(String erSDate) {
		this.erSDate = erSDate;
	}

	public String getErEDate() {
		return erEDate;
	}

	public void setErEDate(String erEDate) {
		this.erEDate = erEDate;
	}

	public String getCompleteDate() {
		return completeDate;
	}

	public void setCompleteDate(String completeDate) {
		this.completeDate = completeDate;
	}

	public String getEtc() {
		return etc;
	}

	public void setEtc(String etc) {
		this.etc = etc;
	}

	public String getYear() {
		return year;
	}

	public void setYear(String year) {
		this.year = year;
	}

	public String getMonth() {
		return month;
	}

	public void setMonth(String month) {
		this.month = month;
	}

	public String getDay() {
		return day;
	}

	public void setDay(String day) {
		this.day = day;
	}

	public String getErRate() {
		return erRate;
	}

	public void setErRate(String erRate) {
		this.erRate = erRate;
	}
}
