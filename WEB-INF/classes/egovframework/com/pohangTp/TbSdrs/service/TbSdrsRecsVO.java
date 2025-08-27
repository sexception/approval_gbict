package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.sql.Timestamp;

import org.apache.commons.lang3.builder.ToStringBuilder;

/**
  * @FileName : TbSdrsRecsVO.java
  * @Project : gbict
  * @Date : 2016. 8. 12. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 연구성과 - 진행과제의 자료실 VO
  */
public class TbSdrsRecsVO extends TbSdrsRecsDefaultVO {

	/**
	 * 
	 */
	private static final long serialVersionUID = -7849433634626363558L;

	/** 과제신청 SEQ */
	private BigDecimal taskReqstSeq;

	/** 자료실 SEQ */
	private BigDecimal recsseq;

	/** 자료실 제목 */
	private String sj;

	/** 자료실 내용 */
	private String cn;

	/** 첨부파일ID */
	private String atchFileId;

	/** 작성일 */
	private Timestamp cdate;

	/** 작성자 */
	private String cname;

	/** 조회수 */
	private int rdcnt = 0;

	/** 조회 수 증가 여부 */
	private boolean plusCount = false;
	
	private int currentFileCnt = 0;


	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public BigDecimal getRecsseq() {
		return recsseq;
	}

	public void setRecsseq(BigDecimal recsseq) {
		this.recsseq = recsseq;
	}

	public String getSj() {
		return sj;
	}

	public void setSj(String sj) {
		this.sj = sj;
	}

	public String getCn() {
		return cn;
	}

	public void setCn(String cn) {
		this.cn = cn;
	}

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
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

	public int getRdcnt() {
		return rdcnt;
	}

	public void setRdcnt(int rdcnt) {
		this.rdcnt = rdcnt;
	}

	public boolean isPlusCount() {
		return plusCount;
	}

	public void setPlusCount(boolean plusCount) {
		this.plusCount = plusCount;
	}

	public int getCurrentFileCnt() {
		return currentFileCnt;
	}

	public void setCurrentFileCnt(int currentFileCnt) {
		this.currentFileCnt = currentFileCnt;
	}
}
