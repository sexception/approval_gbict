package egovframework.com.sppartners.vcatn.vo;

import egovframework.com.cmm.ComDefaultVO;

public class VcatnCancel extends ComDefaultVO {

	private static final long serialVersionUID = 1L;
	
	/** 휴가사용ID */
	private String vcatnUseId;
	
	/** 취소상태 */
	private String cancelSttus;
	
	/** 취소자ID */
	private String cancelId;
	
	/** 취소시점 */
	private String cancelPnttm;
	
	/** 취소사유 */
	private String cancelDc;
	
	/** 휴가 사용 VO */
	private VcatnCreatVO vcatnCreatVO;

	public String getVcatnUseId() {
		return vcatnUseId;
	}

	public void setVcatnUseId(String vcatnUseId) {
		this.vcatnUseId = vcatnUseId;
	}

	public String getCancelSttus() {
		return cancelSttus;
	}

	public void setCancelSttus(String cancelSttus) {
		this.cancelSttus = cancelSttus;
	}

	public String getCancelId() {
		return cancelId;
	}

	public void setCancelId(String cancelId) {
		this.cancelId = cancelId;
	}

	public String getCancelPnttm() {
		return cancelPnttm;
	}

	public void setCancelPnttm(String cancelPnttm) {
		this.cancelPnttm = cancelPnttm;
	}

	public VcatnCreatVO getVcatnCreatVO() {
		return vcatnCreatVO;
	}

	public void setVcatnCreatVO(VcatnCreatVO vcatnCreatVO) {
		this.vcatnCreatVO = vcatnCreatVO;
	}

	public String getCancelDc() {
		return cancelDc;
	}

	public void setCancelDc(String cancelDc) {
		this.cancelDc = cancelDc;
	}
	
}
