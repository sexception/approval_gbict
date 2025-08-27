package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 문서양식변수에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 8.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 8.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class DocFormParam implements Serializable {
	
	/** 문서양식변수ID */
	private String docFormParamId;
	
	/** 문서양식ID */
	private String docFormId;
	
	/** 한글변수 */
	private String hwpParam;
	
	/** DB변수 */
	private String dbParam;
	
	/** 기능 */
	private String fnct;

	public String getDocFormParamId() {
		return docFormParamId;
	}

	public void setDocFormParamId(String docFormParamId) {
		this.docFormParamId = docFormParamId;
	}

	public String getDocFormId() {
		return docFormId;
	}

	public void setDocFormId(String docFormId) {
		this.docFormId = docFormId;
	}

	public String getHwpParam() {
		return hwpParam;
	}

	public void setHwpParam(String hwpParam) {
		this.hwpParam = hwpParam;
	}

	public String getDbParam() {
		return dbParam;
	}

	public void setDbParam(String dbParam) {
		this.dbParam = dbParam;
	}

	public String getFnct() {
		return fnct;
	}

	public void setFnct(String fnct) {
		this.fnct = fnct;
	}
}
