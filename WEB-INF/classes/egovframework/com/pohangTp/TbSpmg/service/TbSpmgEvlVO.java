package egovframework.com.pohangTp.TbSpmg.service;

import java.sql.Timestamp;

/**
 * @FileName : TbSpmgEvlVO.java
 * @Project : gbict
 * @Date : 2016. 8. 28.
 * @작성자 : "JeonHanSeok"
 * @변경이력 :
 * @프로그램 설명 : 평가관리 VO
 */
public class TbSpmgEvlVO extends TbSpmgEvlDefaultVO{

	/** 사업공고 seq */
	private java.math.BigDecimal bsnsPblanc;

	/** 사업년도 */
	private String bsnsNum;

	/** 사업상태 */
	private String bsnsStatusCd;

	/** 지원사업명 */
	private String bsnsName;
	
	/** 평가관리 SEQ */
	private java.math.BigDecimal evlMngSeq;

	/** 평가정보_평가기간 시작 */
	private String evlSdate;

	/** 평가정보_평가기간 끝 */
	private String evlEdate;

	/** 평가정보_평가구분 */
	private String evlSe;

	/** 평가정보최종평가여부 */
	private String svlLast;

	/** 등록일 */
	private Timestamp cdate;

	/** 등록자 */
	private String cname;

	/** 등록 자 소속 id */
	private String psitn;

	public java.math.BigDecimal getBsnsPblanc() {
		return bsnsPblanc;
	}

	public void setBsnsPblanc(java.math.BigDecimal bsnsPblanc) {
		this.bsnsPblanc = bsnsPblanc;
	}

	public String getBsnsNum() {
		return bsnsNum;
	}

	public void setBsnsNum(String bsnsNum) {
		this.bsnsNum = bsnsNum;
	}

	public String getBsnsStatusCd() {
		return bsnsStatusCd;
	}

	public void setBsnsStatusCd(String bsnsStatusCd) {
		this.bsnsStatusCd = bsnsStatusCd;
	}

	public String getBsnsName() {
		return bsnsName;
	}

	public void setBsnsName(String bsnsName) {
		this.bsnsName = bsnsName;
	}

	public java.math.BigDecimal getEvlMngSeq() {
		return evlMngSeq;
	}

	public void setEvlMngSeq(java.math.BigDecimal evlMngSeq) {
		this.evlMngSeq = evlMngSeq;
	}

	public Timestamp getEvlSdate() {
		return Timestamp.valueOf(evlSdate);
	}

	public void setEvlSdate(String evlSdate) {
		this.evlSdate = evlSdate;
	}

	public Timestamp getEvlEdate() {
		return Timestamp.valueOf(evlEdate);
	}

	public void setEvlEdate(String evlEdate) {
		this.evlEdate = evlEdate;
	}

	public String getEvlSe() {
		return evlSe;
	}

	public void setEvlSe(String evlSe) {
		this.evlSe = evlSe;
	}

	public String getSvlLast() {
		return svlLast;
	}

	public void setSvlLast(String svlLast) {
		this.svlLast = svlLast;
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

	public String getPsitn() {
		return psitn;
	}

	public void setPsitn(String psitn) {
		this.psitn = psitn;
	}

}
