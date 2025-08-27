package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.util.List;

/**
 * @FileName : TbSdrsBsnsActPlnFileVO
 * @Date : 2016. 8. 8. 
 * @작성자 : "이정우"
 * @프로그램 설명 : 과제신청 사업계획서 관리 (첨부파일)
 * @변경이력 :
 */

public class TbSdrsBsnsActPlnFileVO {

	/**과제신청SEQ*/
	private BigDecimal taskReqstSeq;
	
	/**사업계획서SEQ*/
	private BigDecimal bsnsActplnFileSeq;
	
	/**버전*/
	private String version;
	
	/**문서제목*/
	private String docSj;
	
	/**첨부파일ID*/
	private String atchFileId;
	
	/**비고*/
	private String rm;
	
	/**등록일*/
	private String cdate;
	
	
	private List<TbSdrsBsnsActPlnFileVO> TbSdrsBsnsActPlnFileList;

	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public BigDecimal getBsnsActplnFileSeq() {
		return bsnsActplnFileSeq;
	}

	public void setBsnsActplnFileSeq(BigDecimal bsnsActplnFileSeq) {
		this.bsnsActplnFileSeq = bsnsActplnFileSeq;
	}

	public String getVersion() {
		return version;
	}

	public void setVersion(String version) {
		this.version = version;
	}

	public String getDocSj() {
		return docSj;
	}

	public void setDocSj(String docSj) {
		this.docSj = docSj;
	}

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}

	public String getRm() {
		return rm;
	}

	public void setRm(String rm) {
		this.rm = rm;
	}
	
	public String getCdate() {
		return cdate;
	}

	public void setCdate(String cdate) {
		this.cdate = cdate;
	}

	public List<TbSdrsBsnsActPlnFileVO> getTbSdrsBsnsActPlnFileList() {
		return TbSdrsBsnsActPlnFileList;
	}

	public void setTbSdrsBsnsActPlnFileList(
			List<TbSdrsBsnsActPlnFileVO> tbSdrsBsnsActPlnFileList) {
		TbSdrsBsnsActPlnFileList = tbSdrsBsnsActPlnFileList;
	}
}
