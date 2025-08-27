package egovframework.com.sppartners.efd.service;

import java.io.Serializable;
import java.util.List;

/**
 * 국내출장품의정보에 대한 model 클래스를 정의한다.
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
public class DtCnsul implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 사용예산유형 */
	private String budgetTy;
	
	/** 사용예산내용 */
	private String budgetCn;
	
	/** 이동경로(내용) */
	private String route;
	
	/** 내용(산정내역) */
	private String reportCn;
	
	/** 참석자 */
	private String participantCn;
	
	/** 일시 */
	private String dateCn;
	
	/** 장소 */
	private String locationCn;
	
	/** 품의정보상세 목록 */
	private List<DtCnsulDetail> dtCnsulDetailList;
	
	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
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

	public String getRoute() {
		return route;
	}

	public void setRoute(String route) {
		this.route = route;
	}

	public List<DtCnsulDetail> getDtCnsulDetailList() {
		return dtCnsulDetailList;
	}

	public void setDtCnsulDetailList(List<DtCnsulDetail> dtCnsulDetailList) {
		this.dtCnsulDetailList = dtCnsulDetailList;
	}

	public String getReportCn() {
		return reportCn;
	}

	public void setReportCn(String reportCn) {
		this.reportCn = reportCn;
	}

	public String getParticipantCn() {
		return participantCn;
	}

	public void setParticipantCn(String participantCn) {
		this.participantCn = participantCn;
	}

	public String getDateCn() {
		return dateCn;
	}

	public void setDateCn(String dateCn) {
		this.dateCn = dateCn;
	}

	public String getLocationCn() {
		return locationCn;
	}

	public void setLocationCn(String locationCn) {
		this.locationCn = locationCn;
	}
}
