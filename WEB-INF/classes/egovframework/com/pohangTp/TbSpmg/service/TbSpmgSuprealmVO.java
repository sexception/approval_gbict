package egovframework.com.pohangTp.TbSpmg.service;

import java.sql.Timestamp;
import java.util.List;


/**
* @FileName : TbSpmgSuprealmVO.java
* @Project : gbict
* @최초작성일 : 20160819
* @작성자 : 채종욱
* @변경이력 :
* @프로그램 설명: 
*/
public class TbSpmgSuprealmVO extends TbSpmgSuprealmDefaultVO{
	
	/* 사업 공고 seq */ 
	private java.math.BigDecimal bsnsPblanc;
	
	/* 지원 분야 seq */
	private java.math.BigDecimal supRealmSeq;
	
	/* 지원 유형 */
	private String supType;
	
	/* 지원 항목 */
	private String supItem;
	
	/* 작성일  */
	private Timestamp cdate;
	
	/* 체크여부 */
	private String chk;
	
	/* 리스트 */
	private List<TbSpmgSuprealmVO> tbSpmgSuprealmVOList;

	/**
	 * @return the bsnsPblanc
	 */
	public java.math.BigDecimal getBsnsPblanc() {
		return bsnsPblanc;
	}

	/**
	 * @param bsnsPblanc the bsnsPblanc to set
	 */
	public void setBsnsPblanc(java.math.BigDecimal bsnsPblanc) {
		this.bsnsPblanc = bsnsPblanc;
	}

	/**
	 * @return the supRealmSeq
	 */
	public java.math.BigDecimal getSupRealmSeq() {
		return supRealmSeq;
	}

	/**
	 * @param supRealmSeq the supRealmSeq to set
	 */
	public void setSupRealmSeq(java.math.BigDecimal supRealmSeq) {
		this.supRealmSeq = supRealmSeq;
	}

	/**
	 * @return the supType
	 */
	public String getSupType() {
		return supType;
	}

	/**
	 * @param supType the supType to set
	 */
	public void setSupType(String supType) {
		this.supType = supType;
	}

	/**
	 * @return the supItem
	 */
	public String getSupItem() {
		return supItem;
	}

	/**
	 * @param supItem the supItem to set
	 */
	public void setSupItem(String supItem) {
		this.supItem = supItem;
	}

	/**
	 * @return the cdate
	 */
	public Timestamp getCdate() {
		return cdate;
	}

	/**
	 * @param cdate the cdate to set
	 */
	public void setCdate(Timestamp cdate) {
		this.cdate = cdate;
	}

	public String getChk() {
		return chk;
	}

	public void setChk(String chk) {
		this.chk = chk;
	}

	public List<TbSpmgSuprealmVO> getTbSpmgSuprealmVOList() {
		return tbSpmgSuprealmVOList;
	}

	public void setTbSpmgSuprealmVOList(List<TbSpmgSuprealmVO> tbSpmgSuprealmVOList) {
		this.tbSpmgSuprealmVOList = tbSpmgSuprealmVOList;
	}		

	
	
}
