package egovframework.com.sppartners.efd.service;

import java.io.Serializable;
import java.util.List;

/**
 * 해외품의정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 26.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 26.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class BtCnsul implements Serializable {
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
	
	/** 사용예산유형 */
	private String budgetTy;
	
	/** 사용예산내용 */
	private String budgetCn;
	
	/** 출장지 */
	private String btLocation;
	
	/** 출장목적 */
	private String btPurpose;
	
	/** 출장기간 시각 */
	private String sDate;
	
	/** 출장기간 끝 */
	private String eDate;
	
	/** 출장일정 */
	private String btSchedule;
	
	/** 소요예산_항공임 */
	private String bTicketCost;
	
	/** 소요예산_현지교통비 */
	private String bTransCost;
	
	/** 소요예산_일비 */
	private String bDayCost;
	
	/** 소요예산_숙박비 */
	private String bHouseCost;
	
	/** 소요예산_식비 */
	private String bEatCost;
	
	/** 소요예산_활동비 */
	private String bPlayCost;

	/** 지급내역_항공임 */
	private String aTicketCost;
	
	/** 지급내역_현지교통비 */
	private String aTransCost;
	
	/** 지급내역_일비 */
	private String aDayCost;
	
	/** 지급내역_숙박비 */
	private String aHouseCost;
	
	/** 지급내역_식비 */
	private String aEatCost;
	
	/** 지급내역_활동비 */
	private String aPlayCost;
	
	/** 지급내역_합계 */
	private String aTotalCost;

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

	public String getBudgetTy() {
		return budgetTy;
	}

	public void setBudgetTy(String budgetTy) {
		this.budgetTy = budgetTy;
	}

	public String getBudgetCn() {
		return budgetCn;
	}

	public void setBudgetCn(String budgetCn) {
		this.budgetCn = budgetCn;
	}

	public String getBtLocation() {
		return btLocation;
	}

	public void setBtLocation(String btLocation) {
		this.btLocation = btLocation;
	}

	public String getBtPurpose() {
		return btPurpose;
	}

	public void setBtPurpose(String btPurpose) {
		this.btPurpose = btPurpose;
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

	public String getBtSchedule() {
		return btSchedule;
	}

	public void setBtSchedule(String btSchedule) {
		this.btSchedule = btSchedule;
	}

	public String getbTicketCost() {
		return bTicketCost;
	}

	public void setbTicketCost(String bTicketCost) {
		this.bTicketCost = bTicketCost;
	}

	public String getbTransCost() {
		return bTransCost;
	}

	public void setbTransCost(String bTransCost) {
		this.bTransCost = bTransCost;
	}

	public String getbDayCost() {
		return bDayCost;
	}

	public void setbDayCost(String bDayCost) {
		this.bDayCost = bDayCost;
	}

	public String getbHouseCost() {
		return bHouseCost;
	}

	public void setbHouseCost(String bHouseCost) {
		this.bHouseCost = bHouseCost;
	}

	public String getbEatCost() {
		return bEatCost;
	}

	public void setbEatCost(String bEatCost) {
		this.bEatCost = bEatCost;
	}

	public String getbPlayCost() {
		return bPlayCost;
	}

	public void setbPlayCost(String bPlayCost) {
		this.bPlayCost = bPlayCost;
	}

	public String getaTicketCost() {
		return aTicketCost;
	}

	public void setaTicketCost(String aTicketCost) {
		this.aTicketCost = aTicketCost;
	}

	public String getaTransCost() {
		return aTransCost;
	}

	public void setaTransCost(String aTransCost) {
		this.aTransCost = aTransCost;
	}

	public String getaDayCost() {
		return aDayCost;
	}

	public void setaDayCost(String aDayCost) {
		this.aDayCost = aDayCost;
	}

	public String getaHouseCost() {
		return aHouseCost;
	}

	public void setaHouseCost(String aHouseCost) {
		this.aHouseCost = aHouseCost;
	}

	public String getaEatCost() {
		return aEatCost;
	}

	public void setaEatCost(String aEatCost) {
		this.aEatCost = aEatCost;
	}

	public String getaPlayCost() {
		return aPlayCost;
	}

	public void setaPlayCost(String aPlayCost) {
		this.aPlayCost = aPlayCost;
	}

	public String getaTotalCost() {
		return aTotalCost;
	}

	public void setaTotalCost(String aTotalCost) {
		this.aTotalCost = aTotalCost;
	}
	
}
