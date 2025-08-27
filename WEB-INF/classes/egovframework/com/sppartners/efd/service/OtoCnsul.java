package egovframework.com.sppartners.efd.service;

import java.io.Serializable;
import java.util.List;

/**
 * 초과근무명령정보에 대한 model 클래스를 정의한다.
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
public class OtoCnsul implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 근무일자 */
	private String otoDate;
	
	/** 부서ID */
	private String orgnztId;
	
	/** 부서명 */
	private String orgnztNm;
	
	/** 초과근무명령상세 목록 */
	private List<OtoCnsulDetail> otoCnsulDetailList;

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getOtoDate() {
		return otoDate;
	}

	public void setOtoDate(String otoDate) {
		this.otoDate = otoDate;
	}

	public List<OtoCnsulDetail> getOtoCnsulDetailList() {
		return otoCnsulDetailList;
	}

	public void setOtoCnsulDetailList(List<OtoCnsulDetail> otoCnsulDetailList) {
		this.otoCnsulDetailList = otoCnsulDetailList;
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
