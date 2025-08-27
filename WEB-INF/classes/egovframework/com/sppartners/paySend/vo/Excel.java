package egovframework.com.sppartners.paySend.vo;

import java.io.Serializable;

@SuppressWarnings("serial")
public class Excel implements Serializable {

	/**
	 * 인적사항 이름
	 */
	private String name;
	/**
	 * 인적사항 사원번호
	 */
	private String emplyId;
	/**
	 * 인적사항 부서 
	 */
	private String teamNm;
	/**
	 * 인적사항 직급
	 */
	private String position; 
	/**
	 * 기본급
	 */
	private String basePay;
	/**
	 * 주휴수당
	 */
	private String holidayPay;
	/**
	 * 연장근로수당
	 */
	private String extendedPay;
	/**
	 * 연차수당
	 */
	private String annualAllowance;
	/**
	 * 상여금
	 */
	private String bonus;
	/**
	 * 식대
	 */
	private String dispatchPay;
	/**
	 * 기타수당
	 */
	private String otherAllowance;
	/**
	 * 갑근세
	 */
	private String incomeTax;
	/**
	 * 주민세
	 */
	private String residenceTax;
	/**
	 * 국민연금
	 */
	private String nationalPension;
	/**
	 * 건강보험
	 */
	private String healthInsurance;
	/**
	 * 장기요양
	 */
	private String longRecuperation;
	/**
	 * 고용보험
	 */
	private String unemploymentInsurance;
	/**
	 * 갑근환급
	 */
	private String incomeRefund;
	/**
	 * 주민환급
	 */
	private String residentRefund;
	/**
	 * 기타공제
	 */
	private String otherDeductions;
	/**
	 * 지급합계
	 */
	private String total;
	/**
	 * 공제합계
	 */
	private String deductionTotal;
	/**
	 * 총지급액
	 */
	private String allowanceTotal;
	/**
	 * 급여등록상세_NO
	 */
	private String payInfoDetailNo;
	/**
	 * 급여등록_NO
	 */
	private String payInfoNo;
	/**
	 * 급여전송 직원정보
	 */
	private PayEmplyVO emplyInfo;
	
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getEmplyId() {
		return emplyId;
	}
	public void setEmplyId(String emplyId) {
		this.emplyId = emplyId;
	}
	public String getTeamNm() {
		return teamNm;
	}
	public void setTeamNm(String teamNm) {
		this.teamNm = teamNm;
	}
	public String getPosition() {
		return position;
	}
	public void setPosition(String position) {
		this.position = position;
	}
	public String getBasePay() {
		return basePay;
	}
	public void setBasePay(String basePay) {
		this.basePay = basePay;
	}
	public String getHolidayPay() {
		return holidayPay;
	}
	public void setHolidayPay(String holidayPay) {
		this.holidayPay = holidayPay;
	}
	public String getExtendedPay() {
		return extendedPay;
	}
	public void setExtendedPay(String extendedPay) {
		this.extendedPay = extendedPay;
	}
	public String getAnnualAllowance() {
		return annualAllowance;
	}
	public void setAnnualAllowance(String annualAllowance) {
		this.annualAllowance = annualAllowance;
	}
	public String getBonus() {
		return bonus;
	}
	public void setBonus(String bonus) {
		this.bonus = bonus;
	}
	public String getDispatchPay() {
		return dispatchPay;
	}
	public void setDispatchPay(String dispatchPay) {
		this.dispatchPay = dispatchPay;
	}
	public String getOtherAllowance() {
		return otherAllowance;
	}
	public void setOtherAllowance(String otherAllowance) {
		this.otherAllowance = otherAllowance;
	}
	public String getIncomeTax() {
		return incomeTax;
	}
	public void setIncomeTax(String incomeTax) {
		this.incomeTax = incomeTax;
	}
	public String getResidenceTax() {
		return residenceTax;
	}
	public void setResidenceTax(String residenceTax) {
		this.residenceTax = residenceTax;
	}
	public String getNationalPension() {
		return nationalPension;
	}
	public void setNationalPension(String nationalPension) {
		this.nationalPension = nationalPension;
	}
	public String getHealthInsurance() {
		return healthInsurance;
	}
	public void setHealthInsurance(String healthInsurance) {
		this.healthInsurance = healthInsurance;
	}
	public String getLongRecuperation() {
		return longRecuperation;
	}
	public void setLongRecuperation(String longRecuperation) {
		this.longRecuperation = longRecuperation;
	}
	public String getUnemploymentInsurance() {
		return unemploymentInsurance;
	}
	public void setUnemploymentInsurance(String unemploymentInsurance) {
		this.unemploymentInsurance = unemploymentInsurance;
	}
	public String getIncomeRefund() {
		return incomeRefund;
	}
	public void setIncomeRefund(String incomeRefund) {
		this.incomeRefund = incomeRefund;
	}
	public String getResidentRefund() {
		return residentRefund;
	}
	public void setResidentRefund(String residentRefund) {
		this.residentRefund = residentRefund;
	}
	public String getOtherDeductions() {
		return otherDeductions;
	}
	public void setOtherDeductions(String otherDeductions) {
		this.otherDeductions = otherDeductions;
	}
	public String getTotal() {
		return total;
	}
	public void setTotal(String total) {
		this.total = total;
	}
	public String getDeductionTotal() {
		return deductionTotal;
	}
	public void setDeductionTotal(String deductionTotal) {
		this.deductionTotal = deductionTotal;
	}
	public String getAllowanceTotal() {
		return allowanceTotal;
	}
	public void setAllowanceTotal(String allowanceTotal) {
		this.allowanceTotal = allowanceTotal;
	}
	public String getPayInfoDetailNo() {
		return payInfoDetailNo;
	}
	public void setPayInfoDetailNo(String payInfoDetailNo) {
		this.payInfoDetailNo = payInfoDetailNo;
	}
	public String getPayInfoNo() {
		return payInfoNo;
	}
	public void setPayInfoNo(String payInfoNo) {
		this.payInfoNo = payInfoNo;
	}
	public PayEmplyVO getEmplyInfo() {
		return emplyInfo;
	}
	public void setEmplyInfo(PayEmplyVO emplyInfo) {
		this.emplyInfo = emplyInfo;
	}
	@Override
	public String toString() {
		return "Excel [name=" + name + ", emplyId=" + emplyId + ", teamNm=" + teamNm + ", position=" + position
				+ ", basePay=" + basePay + ", holidayPay=" + holidayPay + ", extendedPay=" + extendedPay
				+ ", annualAllowance=" + annualAllowance + ", bonus=" + bonus + ", dispatchPay=" + dispatchPay
				+ ", otherAllowance=" + otherAllowance + ", incomeTax=" + incomeTax + ", residenceTax=" + residenceTax
				+ ", nationalPension=" + nationalPension + ", healthInsurance=" + healthInsurance
				+ ", longRecuperation=" + longRecuperation + ", unemploymentInsurance=" + unemploymentInsurance
				+ ", incomeRefund=" + incomeRefund + ", residentRefund=" + residentRefund + ", otherDeductions="
				+ otherDeductions + ", total=" + total + ", deductionTotal=" + deductionTotal + ", allowanceTotal="
				+ allowanceTotal + ", payInfoDetailNo=" + payInfoDetailNo + ", payInfoNo=" + payInfoNo + ", emplyInfo="
				+ emplyInfo + "]";
	}
}
