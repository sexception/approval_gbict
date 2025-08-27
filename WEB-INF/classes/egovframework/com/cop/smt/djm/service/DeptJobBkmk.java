package egovframework.com.cop.smt.djm.service;

public class DeptJobBkmk {

	/** 즐겨찾기 등록자 ID */
	private String bkmkRegisterId;

	/** 부서 업무 ID */
	private String deptJobId;

	/** 즐겨찾기 등록 시점 */
	private String bkmkRegistDt;

	public String getBkmkRegisterId() {
		return bkmkRegisterId;
	}

	public void setBkmkRegisterId(String bkmkRegisterId) {
		this.bkmkRegisterId = bkmkRegisterId;
	}

	public String getDeptJobId() {
		return deptJobId;
	}

	public void setDeptJobId(String deptJobId) {
		this.deptJobId = deptJobId;
	}

	public String getBkmkRegistDt() {
		return bkmkRegistDt;
	}

	public void setBkmkRegistDt(String bkmkRegistDt) {
		this.bkmkRegistDt = bkmkRegistDt;
	}

}
