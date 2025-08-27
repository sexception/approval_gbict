package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 문서양식관리에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 5.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 5.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class DocForm implements Serializable {
	/** 문서양식 ID */
	private String docFormId;
	
	/** 양식구분 */
	private String formSe;
	
	/** 양식유형 (공통코드 COM101) */
	private String formTy;
	
	/** 양식명 */
	private String formSj;
	
	/** 양식설명 */
	private String formDc;
	
	/** 보존연한 */
	private Integer prsrvTrm;
	
	/** 보안구분 */
	private String scrtyAt;
	
	/** 사용여부 */
	private String useAt;
	
	/** 첨부파일 ID */
	private String atchFileId;
	
	/** 테이블명 */
	private String tableName;
	
	/** 양식순서 */
	private Integer formOrdr;
	
	public String getDocFormId() {
		return docFormId;
	}
	public void setDocFormId(String docFormId) {
		this.docFormId = docFormId;
	}
	public String getFormSe() {
		return formSe;
	}
	public void setFormSe(String formSe) {
		this.formSe = formSe;
	}
	public String getFormTy() {
		return formTy;
	}
	public void setFormTy(String formTy) {
		this.formTy = formTy;
	}
	public String getFormSj() {
		return formSj;
	}
	public void setFormSj(String formSj) {
		this.formSj = formSj;
	}
	public String getFormDc() {
		return formDc;
	}
	public void setFormDc(String formDc) {
		this.formDc = formDc;
	}
	public Integer getPrsrvTrm() {
		return prsrvTrm;
	}
	public void setPrsrvTrm(Integer prsrvTrm) {
		this.prsrvTrm = prsrvTrm;
	}
	public String getScrtyAt() {
		return scrtyAt;
	}
	public void setScrtyAt(String scrtyAt) {
		this.scrtyAt = scrtyAt;
	}
	public String getUseAt() {
		return useAt;
	}
	public void setUseAt(String useAt) {
		this.useAt = useAt;
	}
	public String getAtchFileId() {
		return atchFileId;
	}
	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}
	public String getTableName() {
		return tableName;
	}
	public void setTableName(String tableName) {
		this.tableName = tableName;
	}
	public Integer getFormOrdr() {
		return formOrdr;
	}
	public void setFormOrdr(Integer formOrdr) {
		this.formOrdr = formOrdr;
	}
}
