package egovframework.com.pohangTp.TbSdrs.service;

import java.sql.Timestamp;

import org.apache.commons.lang3.builder.ToStringBuilder;

/**
 * @FileName : TbSdrsPblancVO.java
 * @Project : gbict
 * @Date : 2016. 8. 12.
 * @작성자 : "JeonHanSeok"
 * @변경이력 :
 * @프로그램 설명 : 연구성과 - 공고정보 VO
 */
public class TbSdrsPblancVO extends TbSdrsPblancDefaultVO {

	// 공고정보ID
	private java.math.BigDecimal pblancseq;

	// 사업년도
	private String bsnsnum;

	// 공고번호
	private String pblancnum;

	// 지원기관
	private String spnt;

	// 사업유형
	private String bsnstype;

	// 사업명
	private String bsnsname;

	// 총 사업기간 시작
	private String bsnstotsdate;

	// 총 사업기간 종료
	private String bsnstotedate;

	// 신청기간 시작
	private String rqstsdate;

	// 신청기간 종료
	private String rqstedate;

	// 공고내용
	private String pblanccn;

	// 첨부파일ID
	private String atchFileId;

	// 작성일
	private Timestamp cdate;

	// 작성자
	private String cname;

	// 결재상신일
	private String sanctnCode;

	// 삭제 여부
	private String DelTp;
	
	// 등록자 유니크ID
	private String EsntlId;

	public java.math.BigDecimal getPblancseq() {
		return pblancseq;
	}

	public void setPblancseq(java.math.BigDecimal pblancseq) {
		this.pblancseq = pblancseq;
	}

	public String getBsnsnum() {
		return bsnsnum;
	}

	public void setBsnsnum(String bsnsnum) {
		this.bsnsnum = bsnsnum;
	}

	public String getPblancnum() {
		return pblancnum;
	}

	public void setPblancnum(String pblancnum) {
		this.pblancnum = pblancnum;
	}

	public String getSpnt() {
		return spnt;
	}

	public void setSpnt(String spnt) {
		this.spnt = spnt;
	}

	public String getBsnstype() {
		return bsnstype;
	}

	public void setBsnstype(String bsnstype) {
		this.bsnstype = bsnstype;
	}

	public String getBsnsname() {
		return bsnsname;
	}

	public void setBsnsname(String bsnsname) {
		this.bsnsname = bsnsname;
	}

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}

	public String getBsnstotsdate() {
		return bsnstotsdate;
	}

	public void setBsnstotsdate(String bsnstotsdate) {
		this.bsnstotsdate = bsnstotsdate;
	}

	public String getBsnstotedate() {
		return bsnstotedate;
	}

	public void setBsnstotedate(String bsnstotedate) {
		this.bsnstotedate = bsnstotedate;
	}

	public String getRqstsdate() {
		return rqstsdate;
	}

	public void setRqstsdate(String rqstsdate) {
		this.rqstsdate = rqstsdate;
	}

	public String getRqstedate() {
		return rqstedate;
	}

	public void setRqstedate(String rqstedate) {
		this.rqstedate = rqstedate;
	}

	public String getPblanccn() {
		return pblanccn;
	}

	public void setPblanccn(String pblanccn) {
		this.pblanccn = pblanccn;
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

	public String getSanctnCode() {
		return sanctnCode;
	}

	public void setSanctnCode(String sanctnCode) {
		this.sanctnCode = sanctnCode;
	}

	public String getDelTp() {
		return DelTp;
	}

	public void setDelTp(String delTp) {
		DelTp = delTp;
	}

	public String getEsntlId() {
		return EsntlId;
	}

	public void setEsntlId(String esntlId) {
		EsntlId = esntlId;
	}

}
