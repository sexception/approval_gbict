package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 결재정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 11.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 11.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class Sanctn implements Serializable {
	
	/** 결재정보ID */
	private String sanctnId;
	
	/** 즐겨찾기명 */
	private String bkmkSj;
	
	/** 즐겨찾기유무 */
	private String bkmkAt;
	
	/** 등록자ID */
	private String registerId;
	
	/** 등록일시 */
	private String registDt;
	
	/** 삭제여부 */
	private String deleteAt;

	public String getSanctnId() {
		return sanctnId;
	}

	public void setSanctnId(String sanctnId) {
		this.sanctnId = sanctnId;
	}

	public String getBkmkSj() {
		return bkmkSj;
	}

	public void setBkmkSj(String bkmkSj) {
		this.bkmkSj = bkmkSj;
	}

	public String getBkmkAt() {
		return bkmkAt;
	}

	public void setBkmkAt(String bkmkAt) {
		this.bkmkAt = bkmkAt;
	}

	public String getRegisterId() {
		return registerId;
	}

	public void setRegisterId(String registerId) {
		this.registerId = registerId;
	}

	public String getRegistDt() {
		return registDt;
	}

	public void setRegistDt(String registDt) {
		this.registDt = registDt;
	}

	public String getDeleteAt() {
		return deleteAt;
	}

	public void setDeleteAt(String deleteAt) {
		this.deleteAt = deleteAt;
	}
}
