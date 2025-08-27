package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.sql.Timestamp;


/**
  * @FileName : TbPartcptnVO.java
  * @Project : gbict
  * @Date : 2016. 8. 12. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 연구성과 - 진행과제의 참여율 VO
  */
public class TbPartcptnVO extends TbSdrsPartcptnDefaultVO {

	/** 과제신청 SEQ */
	private BigDecimal taskReqstSeq;

	/** 참여율 SEQ */
	private BigDecimal partcptnseq;

	/** 성명직원ID */
	private String esntlid;
	
	/** 참여과제 명 */
	private String task_name;

	/** 성명직원이름 */
	private String usernm;

	/** 참여율 */
	private BigDecimal partcptnpt;

	/** 참여년월시작 */
	private String partcptnsdate;

	/** 참여년월종료 */
	private String partcptnedate;

	/** 비고 */
	private String rm;

	/** 등록일 */
	private Timestamp cdate;

	/** 등록자 */
	private String cname;
	
	/** pageTp */
	private String pageTp;
		
	/** pageTp */
	private int isLast = 0;

	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public BigDecimal getPartcptnseq() {
		return partcptnseq;
	}

	public void setPartcptnseq(BigDecimal partcptnseq) {
		this.partcptnseq = partcptnseq;
	}

	public String getEsntlid() {
		return esntlid;
	}

	public void setEsntlid(String esntlid) {
		this.esntlid = esntlid;
	}

	public String getTask_name() {
		return task_name;
	}

	public void setTask_name(String task_name) {
		this.task_name = task_name;
	}

	public String getUsernm() {
		return usernm;
	}

	public void setUsernm(String usernm) {
		this.usernm = usernm;
	}

	public BigDecimal getPartcptnpt() {
		return partcptnpt;
	}

	public void setPartcptnpt(BigDecimal partcptnpt) {
		this.partcptnpt = partcptnpt;
	}

	public String getPartcptnsdate() {
		return partcptnsdate;
	}

	public void setPartcptnsdate(String partcptnsdate) {
		this.partcptnsdate = partcptnsdate;
	}

	public String getPartcptnedate() {
		return partcptnedate;
	}

	public void setPartcptnedate(String partcptnedate) {
		this.partcptnedate = partcptnedate;
	}

	public String getRm() {
		return rm;
	}

	public void setRm(String rm) {
		this.rm = rm;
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

	public String getPageTp() {
		return pageTp;
	}

	public void setPageTp(String pageTp) {
		this.pageTp = pageTp;
	}

	public int getIsLast() {
		return isLast;
	}

	public void setIsLast(int isLast) {
		this.isLast = isLast;
	}
	

}
