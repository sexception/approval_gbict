package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.sql.Timestamp;


/**
  * @FileName : TbSdrsBudgetVO.java
  * @Project : gbict
  * @Date : 2016. 8. 12. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 연구성과 - 진행과제의 예산정보 VO
  */
public class TbSdrsBudgetVO {

	/** 과제신청 SEQ */
	private BigDecimal taskReqstSeq;
	
	/** 예산정보 SEQ */
	private BigDecimal budgetseq;

	/** 세부과제명 */
	private String taskdetail;

	/** 주요내용 */
	private String cn;
	
	/** 국비 */
	private BigDecimal nxndr;
	
	/** 현금 */
	private BigDecimal cash;

	/** 현뮬 */
	private BigDecimal acthng;

	/** 합계 */
	private BigDecimal smcoat;
	
	/** 등록일 */
	private Timestamp cdate;
	
	/** 등록자 */
	private String cname;
	

	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public BigDecimal getBudgetseq() {
		return budgetseq;
	}

	public void setBudgetseq(BigDecimal budgetseq) {
		this.budgetseq = budgetseq;
	}

	public String getTaskdetail() {
		return taskdetail;
	}

	public void setTaskdetail(String taskdetail) {
		this.taskdetail = taskdetail;
	}

	public String getCn() {
		return cn;
	}

	public void setCn(String cn) {
		this.cn = cn;
	}
	
	public BigDecimal getNxndr() {
		return nxndr;
	}

	public void setNxndr(BigDecimal nxndr) {
		this.nxndr = nxndr;
	}

	public BigDecimal getCash() {
		return cash;
	}

	public void setCash(BigDecimal cash) {
		this.cash = cash;
	}

	public BigDecimal getActhng() {
		return acthng;
	}

	public void setActhng(BigDecimal acthng) {
		this.acthng = acthng;
	}

	public BigDecimal getSmcoat() {
		return smcoat;
	}

	public void setSmcoat(BigDecimal smcoat) {
		this.smcoat = smcoat;
	}

	public Timestamp getCdate() {
		return cdate;
	}

	public void setCdate(Timestamp cdate) {
		this.cdate = cdate;
	}

	public String getCname() {
		return cname;
	}

	public void setCname(String cname) {
		this.cname = cname;
	}
	
	

}
