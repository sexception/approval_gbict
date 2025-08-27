package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.util.Date;

/**
 * @FileName : TbSdrsBsnsActPlnVO
 * @Date : 2016. 8. 8. 
 * @작성자 : "이정우"
 * @프로그램 설명 : 과제신청 사업계획서
 * @변경이력 :
 */

public class TbSdrsBsnsActPlnVO extends TbSdrsTaskReqstDefaultVO {
	
	/**과제신청SEQ*/
	private BigDecimal taskReqstSeq;
	
	/**사업목표*/
	private String bsnsGoal;
	
	/**비전과전략*/
	private String visnStrtgy;
	
	/**추진전략*/
	private String prtnStrtgy;
	
	/**추진체계*/
	private String prtnSystm;

	/**기대효과*/
	private String expcEffect;
	
	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}
	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}
	public String getBsnsGoal() {
		return bsnsGoal;
	}
	public void setBsnsGoal(String bsnsGoal) {
		this.bsnsGoal = bsnsGoal;
	}
	public String getPrtnStrtgy() {
		return prtnStrtgy;
	}
	public String getVisnStrtgy() {
		return visnStrtgy;
	}
	public void setVisnStrtgy(String visnStrtgy) {
		this.visnStrtgy = visnStrtgy;
	}
	public void setPrtnStrtgy(String prtnStrtgy) {
		this.prtnStrtgy = prtnStrtgy;
	}
	public String getPrtnSystm() {
		return prtnSystm;
	}
	public void setPrtnSystm(String prtnSystm) {
		this.prtnSystm = prtnSystm;
	}
	public String getExpcEffect() {
		return expcEffect;
	}
	public void setExpcEffect(String expcEffect) {
		this.expcEffect = expcEffect;
	}
}
