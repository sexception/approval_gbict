package egovframework.com.sppartners.efd.service;

import java.io.Serializable;
import java.util.List;

/**
 * 출장복명정보에 대한 model 클래스를 정의한다.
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
public class BtResult implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 복명사항 */
	private String reportCn;
	
	/** 특기사항 */
	private String specialNote;
	
	/** 출장목적 */
	private String btPurpose;
	
	/** 출장기간 */
	private String btDate;
	
	/** 출장지 */
	private String btLocation;
	
	/** 출장구분 */
	private String btTy;
	
	/** 출장복명상세 목록 */
	private List<BtResultDetail> btResultDetailList;
	
	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getReportCn() {
		return reportCn;
	}

	public void setReportCn(String reportCn) {
		this.reportCn = reportCn;
	}

	public String getSpecialNote() {
		return specialNote;
	}

	public void setSpecialNote(String specialNote) {
		this.specialNote = specialNote;
	}

	public String getBtTy() {
		return btTy;
	}

	public void setBtTy(String btTy) {
		this.btTy = btTy;
	}

	public List<BtResultDetail> getBtResultDetailList() {
		return btResultDetailList;
	}

	public void setBtResultDetailList(List<BtResultDetail> btResultDetailList) {
		this.btResultDetailList = btResultDetailList;
	}

	public String getBtPurpose() {
		return btPurpose;
	}

	public void setBtPurpose(String btPurpose) {
		this.btPurpose = btPurpose;
	}

	public String getBtDate() {
		return btDate;
	}

	public void setBtDate(String btDate) {
		this.btDate = btDate;
	}

	public String getBtLocation() {
		return btLocation;
	}

	public void setBtLocation(String btLocation) {
		this.btLocation = btLocation;
	}
}
