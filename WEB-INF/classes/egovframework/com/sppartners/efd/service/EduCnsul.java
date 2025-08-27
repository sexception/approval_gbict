package egovframework.com.sppartners.efd.service;

import java.io.Serializable;
import java.util.List;

/**
 * 교육신청정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 25.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 25.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class EduCnsul implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 과정명 */
	private String eduSj;
	
	/** 교육기간 */
	private String eduDate;
	
	/** 장소 */
	private String location;
	
	/** 주관처 */
	private String superNm;
	
	/** 교육비 */
	private String eduMoney;
	
	/** 예산과목 */
	private String budgetCn;
	
	/** 환급여부 */
	private String returnCn;
	
	/** 환급금액 */
	private String returnMoney;
	
	/** 교육수강사유 */
	private String eduReason;
	
	/** 교육신청상세 목록 */
	private List<EduCnsulDetail> eduCnsulDetailList;

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getEduSj() {
		return eduSj;
	}

	public void setEduSj(String eduSj) {
		this.eduSj = eduSj;
	}

	public String getEduDate() {
		return eduDate;
	}

	public void setEduDate(String eduDate) {
		this.eduDate = eduDate;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getSuperNm() {
		return superNm;
	}

	public void setSuperNm(String superNm) {
		this.superNm = superNm;
	}

	public String getEduMoney() {
		return eduMoney;
	}

	public void setEduMoney(String eduMoney) {
		this.eduMoney = eduMoney;
	}

	public String getBudgetCn() {
		return budgetCn;
	}

	public void setBudgetCn(String budgetCn) {
		this.budgetCn = budgetCn;
	}

	public String getReturnCn() {
		return returnCn;
	}

	public void setReturnCn(String returnCn) {
		this.returnCn = returnCn;
	}

	public String getReturnMoney() {
		return returnMoney;
	}

	public void setReturnMoney(String returnMoney) {
		this.returnMoney = returnMoney;
	}

	public String getEduReason() {
		return eduReason;
	}

	public void setEduReason(String eduReason) {
		this.eduReason = eduReason;
	}

	public List<EduCnsulDetail> getEduCnsulDetailList() {
		return eduCnsulDetailList;
	}

	public void setEduCnsulDetailList(List<EduCnsulDetail> eduCnsulDetailList) {
		this.eduCnsulDetailList = eduCnsulDetailList;
	}
}
