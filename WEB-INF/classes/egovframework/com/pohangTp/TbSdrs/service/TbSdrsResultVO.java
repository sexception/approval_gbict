package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.sql.Timestamp;

import org.apache.commons.lang3.builder.ToStringBuilder;

/**
  * @FileName : TbSdrsResultVO.java
  * @Project : gbict
  * @Date : 2016. 8. 12. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 연구성과 - 진행과제의 성과 VO
  */
public class TbSdrsResultVO extends TbSdrsResultDefaultVO{

	
	/** 과제신청 SEQ */   
	private BigDecimal taskReqstSeq;

	/** 성과 SEQ */
	private BigDecimal resultseq;

	/** 구분 */
	private String se;

	/** 지표명 */
	private String idx;
	
	/** 지표명 */
	private String idxNm;

	/** 지표명기타비교 */
	private String idxrm;
	
	/** 목표치 */
	private String goalpt;
	
	/** 달성치 */
	private String achivpt;
	
	/** 산출근거 */
	private String computbasis;

	/** 첨부파일ID */
	private String atchFileId;
	
	/** 작성일 */
	private Timestamp cdate;

	/** 작성자 */
	private String cname;
	
	private String pageTp;

	
	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public BigDecimal getResultseq() {
		return resultseq;
	}

	public void setResultseq(BigDecimal resultseq) {
		this.resultseq = resultseq;
	}

	public String getSe() {
		return se;
	}

	public void setSe(String se) {
		this.se = se;
	}

	public String getIdx() {
		return idx;
	}

	public void setIdx(String idx) {
		this.idx = idx;
	}

	public String getIdxNm() {
		return idxNm;
	}

	public void setIdxNm(String idxNm) {
		this.idxNm = idxNm;
	}

	public String getIdxrm() {
		return idxrm;
	}

	public void setIdxrm(String idxrm) {
		this.idxrm = idxrm;
	}

	public String getGoalpt() {
		return goalpt;
	}

	public void setGoalpt(String goalpt) {
		this.goalpt = goalpt;
	}

	public String getAchivpt() {
		return achivpt;
	}

	public void setAchivpt(String achivpt) {
		this.achivpt = achivpt;
	}

	public String getComputbasis() {
		return computbasis;
	}

	public void setComputbasis(String computbasis) {
		this.computbasis = computbasis;
	}

	public String getatchFileId() {
		return atchFileId;
	}

	public void setatchFileId(String atchFileId) {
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

	public String getPageTp() {
		return pageTp;
	}

	public void setPageTp(String pageTp) {
		this.pageTp = pageTp;
	}
	
	

	
}
