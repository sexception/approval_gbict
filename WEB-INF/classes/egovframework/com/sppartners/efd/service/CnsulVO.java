package egovframework.com.sppartners.efd.service;

import java.util.List;
import java.util.Map;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundVO;

/**
 * 품의정보에 대한 VO 클래스를 정의한다.
 *
 * @author 임종호
 * @since 2016. 7. 7.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 7.  임종호         최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class CnsulVO extends Cnsul {
	/** 페이징 사용 유무 */
	private String pagingAt = "Y";

	/** 명령어 */
	private String cmd = "";

	/** 검색조건 */
	private String searchCondition = "";

	/** 검색Keyword */
	private String searchKeyword = "";

	/** 페이지갯수 */
	private int pageUnit = 20;

	/** 페이지사이즈 */
	private int pageSize = 10;

	/** 현재페이지 */
	private int pageIndex = 1;

	/** firstIndex */
	private int firstIndex = 1;

	/** lastIndex */
	private int lastIndex = 1;

	/** recodeCountPerPage */
	private int recordCountPerPage = 10;

	/** 문서양식정보 */
	private DocFormVO docFormVO;

	/** 결재이력정보 */
	private SanctnHist sanctnHist;

	/** 결재 정보 */
	private SanctnVO sanctnVO;

	/** 결재자선정보 */
	private SanctnerLnVO sanctnerLnVO;

	/** 사용자 정보 */
	private LoginVO loginVO;

	/** 첨부파일 정보 */
	private List<FileVO> fileList;

	/** 품의정보 상태명 */
	private String cnsulSttusNm;

	/** 공유정보 */
	private List<CnsulCnrs> cnsulCnrsList;

	/** 결재이력 */
	private List<Map<String, Object>> historyList;

	/** 국내출장품의정보 */
	private DtCnsul dtCnsul;

	/** 해외출장품의정보 */
	private BtCnsul btCnsul;

	/** 출장복명정보 */
	private BtResult btResult;

	/** 초과근무명령정보 */
	private OtoCnsul otoCnsul;

	/** 초과근무내역정보 */
	private OtsCnsul otsCnsul;

	/** 검사조서정보 */
	private ErCnsul erCnsul;

	/** 교육신청정보 */
	private EduCnsul eduCnsul;

	/** 공문접수신청 */
	private OdRequestVO odRequestVO;

	/** 전표관리정보 */
	private TbLocalfundVO localfundVO;

	/** 이전데이터 첨부파일 **/
	private List<PreAttachFileVO> attachfileList;

	/** 권한정보 **/
	private String author;

	/** 함정보 **/
	private int classification = 0;

	/** 담당자UID **/
	private String managerChange;

	/** 문서 Type ***/
	private String formTy;

	/** 결재이력정보 리스트 */
	private List<SanctnHist> sanctnHistList;

	public String getCmd() {
		return cmd;
	}

	public void setCmd(String cmd) {
		this.cmd = cmd;
	}

	public String getSearchCondition() {
		return searchCondition;
	}

	public void setSearchCondition(String searchCondition) {
		this.searchCondition = searchCondition;
	}

	public String getSearchKeyword() {
		return searchKeyword;
	}

	public void setSearchKeyword(String searchKeyword) {
		this.searchKeyword = searchKeyword;
	}

	public int getPageUnit() {
		return pageUnit;
	}

	public void setPageUnit(int pageUnit) {
		this.pageUnit = pageUnit;
	}

	public int getPageSize() {
		return pageSize;
	}

	public void setPageSize(int pageSize) {
		this.pageSize = pageSize;
	}

	public int getPageIndex() {
		return pageIndex;
	}

	public void setPageIndex(int pageIndex) {
		this.pageIndex = pageIndex;
	}

	public int getFirstIndex() {
		return firstIndex;
	}

	public void setFirstIndex(int firstIndex) {
		this.firstIndex = firstIndex;
	}

	public int getLastIndex() {
		return lastIndex;
	}

	public void setLastIndex(int lastIndex) {
		this.lastIndex = lastIndex;
	}

	public int getRecordCountPerPage() {
		return recordCountPerPage;
	}

	public void setRecordCountPerPage(int recordCountPerPage) {
		this.recordCountPerPage = recordCountPerPage;
	}

	public DocFormVO getDocFormVO() {
		return docFormVO;
	}

	public void setDocFormVO(DocFormVO docFormVO) {
		this.docFormVO = docFormVO;
	}

	public SanctnHist getSanctnHist() {
		return sanctnHist;
	}

	public void setSanctnHist(SanctnHist sanctnHist) {
		this.sanctnHist = sanctnHist;
	}

	public SanctnVO getSanctnVO() {
		return sanctnVO;
	}

	public void setSanctnVO(SanctnVO sanctnVO) {
		this.sanctnVO = sanctnVO;
	}

	public LoginVO getLoginVO() {
		return loginVO;
	}

	public void setLoginVO(LoginVO loginVO) {
		this.loginVO = loginVO;
	}

	public String getPagingAt() {
		return pagingAt;
	}

	public void setPagingAt(String pagingAt) {
		this.pagingAt = pagingAt;
	}

	public SanctnerLnVO getSanctnerLnVO() {
		return sanctnerLnVO;
	}

	public void setSanctnerLnVO(SanctnerLnVO sanctnerLnVO) {
		this.sanctnerLnVO = sanctnerLnVO;
	}

	public List<FileVO> getFileList() {
		return fileList;
	}

	public void setFileList(List<FileVO> fileList) {
		this.fileList = fileList;
	}

	public String getCnsulSttusNm() {
		return cnsulSttusNm;
	}

	public void setCnsulSttusNm(String cnsulSttusNm) {
		this.cnsulSttusNm = cnsulSttusNm;
	}

	public List<CnsulCnrs> getCnsulCnrsList() {
		return cnsulCnrsList;
	}

	public void setCnsulCnrsList(List<CnsulCnrs> cnsulCnrsList) {
		this.cnsulCnrsList = cnsulCnrsList;
	}

	public DtCnsul getDtCnsul() {
		return dtCnsul;
	}

	public void setDtCnsul(DtCnsul dtCnsul) {
		this.dtCnsul = dtCnsul;
	}

	public BtResult getBtResult() {
		return btResult;
	}

	public void setBtResult(BtResult btResult) {
		this.btResult = btResult;
	}

	public OtoCnsul getOtoCnsul() {
		return otoCnsul;
	}

	public void setOtoCnsul(OtoCnsul otoCnsul) {
		this.otoCnsul = otoCnsul;
	}

	public OtsCnsul getOtsCnsul() {
		return otsCnsul;
	}

	public void setOtsCnsul(OtsCnsul otsCnsul) {
		this.otsCnsul = otsCnsul;
	}

	public ErCnsul getErCnsul() {
		return erCnsul;
	}

	public void setErCnsul(ErCnsul erCnsul) {
		this.erCnsul = erCnsul;
	}

	public EduCnsul getEduCnsul() {
		return eduCnsul;
	}

	public void setEduCnsul(EduCnsul eduCnsul) {
		this.eduCnsul = eduCnsul;
	}

	public BtCnsul getBtCnsul() {
		return btCnsul;
	}

	public void setBtCnsul(BtCnsul btCnsul) {
		this.btCnsul = btCnsul;
	}

	public OdRequestVO getOdRequestVO() {
		return odRequestVO;
	}

	public void setOdRequestVO(OdRequestVO odRequestVO) {
		this.odRequestVO = odRequestVO;
	}

	public List<Map<String, Object>> getHistoryList() {
		return historyList;
	}

	public void setHistoryList(List<Map<String, Object>> historyList) {
		this.historyList = historyList;
	}

	public List<PreAttachFileVO> getAttachfileList() {
		return attachfileList;
	}

	public void setAttachfileList(List<PreAttachFileVO> attachfileList) {
		this.attachfileList = attachfileList;
	}

	public String getAuthor() {
		return author;
	}

	public void setAuthor(String author) {
		this.author = author;
	}

	public int getClassification() {
		return classification;
	}

	public void setClassification(int classification) {
		this.classification = classification;
	}

	public String getManagerChange() {
		return managerChange;
	}

	public void setManagerChange(String managerChange) {
		this.managerChange = managerChange;
	}

	public TbLocalfundVO getLocalfundVO() {
		return localfundVO;
	}

	public void setLocalfundVO(TbLocalfundVO localfundVO) {
		this.localfundVO = localfundVO;
	}

	public String getFormTy() {
		return formTy;
	}

	public void setFormTy(String formTy) {
		this.formTy = formTy;
	}

	public List<SanctnHist> getSanctnHistList() {
		return sanctnHistList;
	}

	public void setSanctnHistList(List<SanctnHist> sanctnHistList) {
		this.sanctnHistList = sanctnHistList;
	}

}