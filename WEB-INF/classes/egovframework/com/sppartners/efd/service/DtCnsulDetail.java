package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 국내출장품의상세정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 18.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 18.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class DtCnsulDetail implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 출장자ID */
	private String esntlId;
	
	/** 출장자명 */
	private String userNm;
	
	/** 출장자직책 */
	private String rspofcNm;
	
	/** 출장자소속 */
	private String orgnztNm;
	
	/** 출장목적 */
	private String dtPurpose;
	
	/** 출장기간 시각 */
	private String sDate;
	
	/** 출장기간 끝 */
	private String eDate;
	
	/** 출장지 */
	private String dtLocation;

	/** 교통수단1 */
	private String trans;
	
	/** 교통수단2 */
	private String transSub;
	
	/** 숙박 */
	private String dtHouse;
	
	/** 교통비 */
	private String transCost;
	
	/** 일비 */
	private String dayCost;
	
	/** 숙박비 */
	private String houseCost;
	
	/** 식비 */
	private String eatCost;
	
	/** 합계 */
	private String totalCost;
	
	/** 등록순서 */
	private Integer regNum;
	
	/** 유가정보 평균가격 */
	private Integer price;
	
	/** 킬로미터 */
	private Integer kilometer;

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getDtPurpose() {
		return dtPurpose;
	}

	public void setDtPurpose(String dtPurpose) {
		this.dtPurpose = dtPurpose;
	}

	public String getDtLocation() {
		return dtLocation;
	}

	public void setDtLocation(String dtLocation) {
		this.dtLocation = dtLocation;
	}

	public String getTrans() {
		return trans;
	}

	public void setTrans(String trans) {
		this.trans = trans;
	}

	public String getTransSub() {
		return transSub;
	}

	public void setTransSub(String transSub) {
		this.transSub = transSub;
	}

	public String getDtHouse() {
		return dtHouse;
	}

	public void setDtHouse(String dtHouse) {
		this.dtHouse = dtHouse;
	}

	public String getTransCost() {
		return transCost;
	}

	public void setTransCost(String transCost) {
		this.transCost = transCost;
	}

	public String getDayCost() {
		return dayCost;
	}

	public void setDayCost(String dayCost) {
		this.dayCost = dayCost;
	}

	public String getHouseCost() {
		return houseCost;
	}

	public void setHouseCost(String houseCost) {
		this.houseCost = houseCost;
	}

	public String getEatCost() {
		return eatCost;
	}

	public void setEatCost(String eatCost) {
		this.eatCost = eatCost;
	}

	public String getTotalCost() {
		return totalCost;
	}

	public void setTotalCost(String totalCost) {
		this.totalCost = totalCost;
	}

	public String getUserNm() {
		return userNm;
	}

	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}

	public String getRspofcNm() {
		return rspofcNm;
	}

	public void setRspofcNm(String rspofcNm) {
		this.rspofcNm = rspofcNm;
	}

	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}

	public String getsDate() {
		return sDate;
	}

	public void setsDate(String sDate) {
		this.sDate = sDate;
	}

	public String geteDate() {
		return eDate;
	}

	public void seteDate(String eDate) {
		this.eDate = eDate;
	}

	public Integer getRegNum() {
		return regNum;
	}

	public void setRegNum(Integer regNum) {
		this.regNum = regNum;
	}

	public Integer getPrice() {
		return price;
	}

	public void setPrice(Integer price) {
		this.price = price;
	}

	public Integer getKilometer() {
		return kilometer;
	}

	public void setKilometer(Integer kilometer) {
		this.kilometer = kilometer;
	}
	
}
