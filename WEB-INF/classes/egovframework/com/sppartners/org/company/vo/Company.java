package egovframework.com.sppartners.org.company.vo;

import java.io.Serializable;

public class Company implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 대표 전화번호
	 */
	private String repNumber;

	/**
	 * 안내실 전화번호
	 */
	private String infNumber;

	/**
	 * 중앙감사실 전화번호
	 */
	private String centralAudNumber;

	/**
	 * 접견실 전화번호
	 */
	private String recNumber;

	/**
	 * 다목적실 전화번호
	 */
	private String multiNumber;

	/**
	 * 작업준비실 전화번호
	 */
	private String workNumber;

	/**
	 * 구내식당(풀무원) 전화번호
	 */
	private String cantreenNumber;

	/**
	 * 공용 갤럭시 탭 전화번호
	 */
	private String commonTabNumber;

	/**
	 * 1인창조기업 비즈니스센터
	 */
	private String businessCenterNumber;

	/**
	 * 포항TP (기업지원실) 팩스
	 */
	private String corporateFax;

	/**
	 * 포항TP (경영지원실) 팩스
	 */
	private String managementFax;

	/**
	 * 포항 S/W 지원센터 팩스
	 */
	private String softwareFax;

	/**
	 * 포항 바이오정보지원센터 팩스
	 */
	private String bioInformationFax;

	/**
	 * 1인창조기업 비즈니스센터 팩스
	 */
	private String businessCenterFax;

	public String getRepNumber() {
		return repNumber;
	}

	public void setRepNumber(String repNumber) {
		this.repNumber = repNumber;
	}

	public String getInfNumber() {
		return infNumber;
	}

	public void setInfNumber(String infNumber) {
		this.infNumber = infNumber;
	}

	public String getCentralAudNumber() {
		return centralAudNumber;
	}

	public void setCentralAudNumber(String centralAudNumber) {
		this.centralAudNumber = centralAudNumber;
	}

	public String getRecNumber() {
		return recNumber;
	}

	public void setRecNumber(String recNumber) {
		this.recNumber = recNumber;
	}

	public String getMultiNumber() {
		return multiNumber;
	}

	public void setMultiNumber(String multiNumber) {
		this.multiNumber = multiNumber;
	}

	public String getWorkNumber() {
		return workNumber;
	}

	public void setWorkNumber(String workNumber) {
		this.workNumber = workNumber;
	}

	public String getCantreenNumber() {
		return cantreenNumber;
	}

	public void setCantreenNumber(String cantreenNumber) {
		this.cantreenNumber = cantreenNumber;
	}

	public String getCommonTabNumber() {
		return commonTabNumber;
	}

	public void setCommonTabNumber(String commonTabNumber) {
		this.commonTabNumber = commonTabNumber;
	}

	public String getBusinessCenterNumber() {
		return businessCenterNumber;
	}

	public void setBusinessCenterNumber(String businessCenterNumber) {
		this.businessCenterNumber = businessCenterNumber;
	}

	public String getCorporateFax() {
		return corporateFax;
	}

	public void setCorporateFax(String corporateFax) {
		this.corporateFax = corporateFax;
	}

	public String getManagementFax() {
		return managementFax;
	}

	public void setManagementFax(String managementFax) {
		this.managementFax = managementFax;
	}

	public String getSoftwareFax() {
		return softwareFax;
	}

	public void setSoftwareFax(String softwareFax) {
		this.softwareFax = softwareFax;
	}

	public String getBioInformationFax() {
		return bioInformationFax;
	}

	public void setBioInformationFax(String bioInformationFax) {
		this.bioInformationFax = bioInformationFax;
	}

	public String getBusinessCenterFax() {
		return businessCenterFax;
	}

	public void setBusinessCenterFax(String businessCenterFax) {
		this.businessCenterFax = businessCenterFax;
	}

	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("Company [Company=").append(super.toString()).append(" , ");
		builder.append("Company [repNumber=").append(repNumber)
				.append(", infNumber=").append(infNumber)
				.append(", centralAudNumber=").append(centralAudNumber)
				.append(", recNumber=").append(recNumber)
				.append(", multiNumber=").append(multiNumber)
				.append(", workNumber=").append(workNumber)
				.append(", cantreenNumber=").append(cantreenNumber)
				.append(", commonTabNumber=").append(commonTabNumber)
				.append(", businessCenterNumber=").append(businessCenterNumber)
				.append(", corporateFax=").append(corporateFax)
				.append(", managementFax=").append(managementFax)
				.append(", softwareFax=").append(softwareFax)
				.append(", bioInformationFax=").append(bioInformationFax)
				.append(", businessCenterFax=").append(businessCenterFax)
				.append("]");
		return builder.toString();
	}

}
