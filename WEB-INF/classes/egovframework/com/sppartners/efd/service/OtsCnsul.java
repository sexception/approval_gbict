package egovframework.com.sppartners.efd.service;

import java.io.Serializable;
import java.util.List;

/**
 * 초과근무내역정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 22.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 22.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class OtsCnsul implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 근무일자 */
	private String otsDate;
	
	/** 부서ID */
	private String orgnztId;
	
	/** 부서명 */
	private String orgnztNm;
	
	/** 초과근무내역상세 목록 */
	private List<OtsCnsulDetail> otsCnsulDetailList;

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getOtsDate() {
		return otsDate;
	}

	public void setOtsDate(String otsDate) {
		this.otsDate = otsDate;
	}

	public List<OtsCnsulDetail> getOtsCnsulDetailList() {
		return otsCnsulDetailList;
	}

	public void setOtsCnsulDetailList(List<OtsCnsulDetail> otsCnsulDetailList) {
		this.otsCnsulDetailList = otsCnsulDetailList;
	}

	public String getOrgnztId() {
		return orgnztId;
	}

	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}

	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}
}
