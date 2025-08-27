package egovframework.com.pohangTp.TbSpmg.service;

import java.math.BigDecimal;
import java.util.List;


/**
  * @FileName : TbSpmgtaskVO.java
  * @Project : gbict
  * @Date : 2016. 9. 19. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 접수현황 엑셀 다운로드 VO
  */
public class TbSpmgExcelVO extends TbSpmgEvlTaskVO{
    private static final long serialVersionUID = 1L;
 
    /** bsnsPblanc */
    private BigDecimal bsnsPblanc;
    
	/** PBLANC_SJ */
    private java.lang.String pblancSj;
    
    /** ESNTL_ID */
    private java.lang.String esntlId;
  
    /** BSNS_NUM */
    private String BsnsNum;
    
    /** BSNS_NAME */
    private String BsnsName;
    
    /** CHARGER_NM */
    private java.lang.String chargerNm;
    
    /** CHARGER_OFCPS */
    private java.lang.String chargerTel;
    
    /** CHARGER_EMAIL */
    private java.lang.String chargerEmail;
    
    /** RCEPT_DATE */
    private java.util.Date rceptDate;
    
    public BigDecimal getBsnsPblanc() {
  		return bsnsPblanc;
  	}

  	public void setBsnsPblanc(BigDecimal bsnsPblanc) {
  		this.bsnsPblanc = bsnsPblanc;
  	}

	public java.lang.String getPblancSj() {
		return pblancSj;
	}

	public void setPblancSj(java.lang.String pblancSj) {
		this.pblancSj = pblancSj;
	}

	public java.lang.String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(java.lang.String esntlId) {
		this.esntlId = esntlId;
	}

	public String getBsnsNum() {
		return BsnsNum;
	}

	public void setBsnsNum(String bsnsNum) {
		BsnsNum = bsnsNum;
	}

	public String getBsnsName() {
		return BsnsName;
	}

	public void setBsnsName(String bsnsName) {
		BsnsName = bsnsName;
	}

	public java.lang.String getChargerTel() {
		return chargerTel;
	}

	public void setChargerTel(java.lang.String chargerTel) {
		this.chargerTel = chargerTel;
	}

	public java.lang.String getChargerNm() {
		return chargerNm;
	}

	public void setChargerNm(java.lang.String chargerNm) {
		this.chargerNm = chargerNm;
	}

	public java.lang.String getChargerOfcps() {
		return chargerTel;
	}

	public void setChargerOfcps(java.lang.String chargerOfcps) {
		this.chargerTel = chargerOfcps;
	}

	public java.lang.String getChargerEmail() {
		return chargerEmail;
	}

	public void setChargerEmail(java.lang.String chargerEmail) {
		this.chargerEmail = chargerEmail;
	}

	public java.util.Date getRceptDate() {
		return rceptDate;
	}

	public void setRceptDate(java.util.Date rceptDate) {
		this.rceptDate = rceptDate;
	}
    
    
    
}
