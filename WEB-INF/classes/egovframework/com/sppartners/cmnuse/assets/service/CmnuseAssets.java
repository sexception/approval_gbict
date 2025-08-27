package egovframework.com.sppartners.cmnuse.assets.service;

import egovframework.com.cmm.ComDefaultVO;

/**
 * 개요
 * - 공용자산에 대한 model 클래스를 정의한다.
 * 
 * 상세내용
 * - 자산명, 소유부서등을 관리한다.
 * 
 * @author hmson
 * @version 1.0
 *
 */

public class CmnuseAssets extends ComDefaultVO {

	/**
	* serialVersionUID
	*/
	private static final long serialVersionUID = 1L;

	/**
	 * 자산ID
	 */
	private String cmnuseassetsId;

	/**
	 * 자산코드
	 */
	private String assetsCode;

	/**
	 * 자산명
	 */
	private String assetsNm;

	/**
	 * 소유부서ID
	 */
	private String manageDept;

	/**
	 * 최초등록아이디
	 */
	private String frstRegisterId = "";

	/**
	 * 최초등록시점
	 */
	private String frstRegistPnttm = "";

	/**
	 * 최종수정자ID
	 */
	private String lastUpdusrId;

	/**
	 * 최종수정시점
	 */
	private String lastUpdtPnttm;

	/**
	 * 소유부서명
	 */
	private String manageDeptNm;

	public String getCmnuseassetsId() {
		return cmnuseassetsId;
	}

	public void setCmnuseassetsId(String cmnuseassetsId) {
		this.cmnuseassetsId = cmnuseassetsId;
	}

	public String getAssetsCode() {
		return assetsCode;
	}

	public void setAssetsCode(String assetsCode) {
		this.assetsCode = assetsCode;
	}

	public String getAssetsNm() {
		return assetsNm;
	}

	public void setAssetsNm(String assetsNm) {
		this.assetsNm = assetsNm;
	}

	public String getManageDept() {
		return manageDept;
	}

	public void setManageDept(String manageDept) {
		this.manageDept = manageDept;
	}

	public String getFrstRegisterId() {
		return frstRegisterId;
	}

	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}

	public String getFrstRegistPnttm() {
		return frstRegistPnttm;
	}

	public void setFrstRegistPnttm(String frstRegistPnttm) {
		this.frstRegistPnttm = frstRegistPnttm;
	}

	public String getLastUpdusrId() {
		return lastUpdusrId;
	}

	public void setLastUpdusrId(String lastUpdusrId) {
		this.lastUpdusrId = lastUpdusrId;
	}

	public String getLastUpdtPnttm() {
		return lastUpdtPnttm;
	}

	public void setLastUpdtPnttm(String lastUpdtPnttm) {
		this.lastUpdtPnttm = lastUpdtPnttm;
	}

	public String getManageDeptNm() {
		return manageDeptNm;
	}

	public void setManageDeptNm(String manageDeptNm) {
		this.manageDeptNm = manageDeptNm;
	}
}
