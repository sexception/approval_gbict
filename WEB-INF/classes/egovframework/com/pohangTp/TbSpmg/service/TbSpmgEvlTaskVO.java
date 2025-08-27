package egovframework.com.pohangTp.TbSpmg.service;

import java.sql.Timestamp;
import java.util.List;

/**
  * @FileName : TbSpmgEvlMfcmngVO.java
  * @Project : gbict
  * @Date : 2016. 8. 30. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 평가위원관리 VO
  */
public class TbSpmgEvlTaskVO {

    
    /** 평가관리 SEQ */
    private java.math.BigDecimal evlMngSeq;
    
    /** 과제 SEQ    */
    private java.math.BigDecimal taskSeq;
    
    /** 합격여부    */
    private String psexamCd;
   
    /** 평가점수    */
    private java.math.BigDecimal evlPoint;
    
    private int idx = 0;
    
    List<TbSpmgEvlTaskVO> tbSpmgEvlTaskList;
    
	public java.math.BigDecimal getEvlMngSeq() {
		return evlMngSeq;
	}

	public void setEvlMngSeq(java.math.BigDecimal evlMngSeq) {
		this.evlMngSeq = evlMngSeq;
	}

	public java.math.BigDecimal getTaskSeq() {
		return taskSeq;
	}

	public void setTaskSeq(java.math.BigDecimal taskSeq) {
		this.taskSeq = taskSeq;
	}

	public String getPsexamCd() {
		return psexamCd;
	}

	public void setPsexamCd(String psexamCd) {
		this.psexamCd = psexamCd;
	}

	public java.math.BigDecimal getEvlPoint() {
		return evlPoint;
	}

	public void setEvlPoint(java.math.BigDecimal evlPoint) {
		this.evlPoint = evlPoint;
	}

	public int getIdx() {
		return idx;
	}

	public void setIdx(int idx) {
		this.idx = idx;
	}

	public List<TbSpmgEvlTaskVO> getTbSpmgEvlTaskList() {
		return tbSpmgEvlTaskList;
	}

	public void setTbSpmgEvlTaskList(List<TbSpmgEvlTaskVO> tbSpmgEvlTaskList) {
		this.tbSpmgEvlTaskList = tbSpmgEvlTaskList;
	}
}
