package egovframework.com.sppartners.efd.service;

import java.util.List;
import java.util.Map;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.FileVO;

/**
 * 전자결재 기안함 처리에 대한 Service Class
 * @author 임종호
 * @since 2016. 9. 2.
 * @version 1.0
 * @see
 *
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2016. 9. 2.  임종호          최초 생성
 *
 * </pre>
 */
public interface DraftingService {

	/**
	 * 기안문서 목록 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 작성자ID
	 * @throws Exception
	 */
	public List<CnsulVO> selectDraftingList(CnsulVO cnsulVO) throws Exception;

	/**
	 * 기안문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectDraftingTotCnt(CnsulVO cnsulVO) throws Exception;

	/**
	 * 기안문서를 등록한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @param param 히스토리정보가 담긴 객체
	 */
	public void insertDrafting(CnsulVO cnsulVO, Map<String, Object> param) throws Exception;

	/**
	 * 기안문서를 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @param param 히스토리정보가 담긴 객체
	 */
	public void updateDrafting(CnsulVO cnsulVO, Map<String, Object> param) throws Exception;

	/**
	 * 기안된 첨부문서를 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 */
	public void updateDraftingFile(CnsulVO cnsulVO) throws Exception;

	/**
	 * 기안문서 정보를 조회한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public CnsulVO selectDrafting(CnsulVO cnsulVO) throws Exception;

	/**
	 * 상신한 기안문을 취소한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDraftingCancel(CnsulVO cnsulVO) throws Exception;

	/**
	 * 결재이력 및 결재이력상세 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectSanctnHist(CnsulVO cnsulVO) throws Exception;

	/**
	 * 상위 문서 결재이력 및 결재이력상세 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectSanctnPrevHist(CnsulVO cnsulVO) throws Exception;

	/**
	 * 결재이력 본인(겸직자포함) 상세 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectSanctnMeHist(CnsulVO cnsulVO) throws Exception;

	/**
	 * 상신취소여부를 판단한다.(아무도 결재를 하지 않은 상태 일때)
	 * @param cnsulVO cnsulId : 품의정보ID
	 * @return 0 상신취소가능 1이상이면 상신취소불가
	 * @throws Exception
	 */
	public int isApprovalCancel(CnsulVO cnsulVO) throws Exception;

	/**
	 * 파일에 대한 상세정보를 조회한다.
	 * @param fileVO 파일정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public FileVO selectFileInf(FileVO fileVO) throws Exception;

	/**
	 * 품의정보ID로 파일에 대한 상세정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public FileVO selectFileInfWithCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 품의정보ID로 파일에 대한 상세정보를 조회한다.(첨부파일)
	 * @param CnsulVO 품의정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public List<FileVO> selectAtchFileInfWithCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 결재자선정보를 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return List
	 * @throws Exception
	 */
	public List<?> selectSanctnerLnList(SanctnVO sanctnVO) throws Exception;

	/**
	 * 결재정보를 등록한다.
	 * @param SanctnVO 결재정보가 담긴 객체
	 * @throws Exception
	 */
	public String insertSanctn(SanctnVO sanctnVO) throws Exception;

	/**
	 * 결재정보를 수정한다.(삭제)
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateSanctn(SanctnVO sanctnVO) throws Exception;

	/**
	 * 결재정보를 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return
	 * @throws Exception
	 */
	public SanctnVO selectSanctn(SanctnVO sanctnVO) throws Exception;

	/**
	 * 결재정보 목록을 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return
	 * @throws Exception
	 */
	public List<SanctnVO> selectSanctnList(SanctnVO sanctnVO) throws Exception;

	/**
	 * 결재이력 정보 목록을 조회한다.
	 * @param cnsulVO cnsulId : 품의정보id
	 * @return
	 * @throws Exception
	 */
	public List<Map<String, Object>> selectApprovalHistory(CnsulVO cnsulVO) throws Exception;

	/**
	 * 왼쪽 메뉴 badge 표시 정보 조회
	 * @param loginVO
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectMenuTotCnt(LoginVO loginVO) throws Exception;

	/**
	 * 품의공유정보를 등록 수정한다.
	 * @param cnsulCnrs
	 * @throws Exception
	 */
	public void updateCnsulCnrs(CnsulCnrs cnsulCnrs) throws Exception;

	/**
	 * 품의를 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 결재양식에 대한 마지막 결재 정보를 조회한다.
	 * @param cnsulVO applcntId, docFormId
	 * @return
	 * @throws Exception
	 */
	public String selectAutoSanctn(CnsulVO cnsulVO) throws Exception;

	/**
	 * 문서번호를 생성한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public CnsulVO selectCnsulDocNo(CnsulVO cnsulVO) throws Exception;

	/**
	 * 문서번호를 생성한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public CnsulVO selectCnsulDocNoNaming(CnsulVO cnsulVO) throws Exception;

	/**
	 * 임시저장문서를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 특정한 양식으로 기안문 작성시 필요한 데이터를 조회한다.
	 * @param param
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectDraftingTargetData(Map<String, Object> param) throws Exception;

	/**
	 * 특정한 양식으로 기안문 작성시 필요한 상세 데이터를 조회한다.
	 * @param param
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectDraftingTargetFundDetail(Map<String, Object> param) throws Exception;

	/**
	/**
	 * 메인화면에 보여주기 위한 카운팅을 구한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectMainApprovalCnt(CnsulVO cnsulVO) throws Exception;

	/**
	 * 메인화면에 보여주기 위한 전자결재 목록 정보를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectMainApprovalList(CnsulVO cnsulVO) throws Exception;

	////////////////////////////////////폼양식///////////////////////////////////
	/**
	 * 품의서에 대한 폼양식명을 조회한다.(접수문서일 경우 수신문서의 폼양식명을 조회)
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public String selectDocFormCnsulAndRecver(CnsulVO cnsulVO) throws Exception;

	/**
	 * 폼양식(국내출장품의서) 데이터를 조회한다.
	 * @param dtCnsul
	 * @return
	 * @throws Exception
	 */
	public DtCnsul selectDtCnsul(CnsulVO cnsulVO) throws Exception;


	/**
	 * 출장복명서에 필요한 출장품의서 정보를 가져온다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectDtCnsulList(CnsulVO cnsulVO) throws Exception;

	/**
	 * 폼양식(출장복명서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public BtResult selectBtResult(CnsulVO cnsulVO) throws Exception;

	/**
	 * 폼양식(초과근무명령서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public OtoCnsul selectOtoCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 초과근무내역서에 필요한 초과근무명령서 정보를 가져온다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectOtoCnsulList(CnsulVO cnsulVO) throws Exception;

	/**
	 * 폼양식(초과근무내역서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public OtsCnsul selectOtsCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 폼양식(검사조서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public ErCnsul selectErCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 폼양식(교육신청서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public EduCnsul selectEduCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 폼양식(해외출장품의서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public BtCnsul selectBtCnsul(CnsulVO cnsulVO) throws Exception;

	/**
	 * 프로필에 사용되는 전자결재 정보(국내출장, 해외출장, 초과근무)
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectCnsulProfile(String esntlId) throws Exception;

	/**
	 * 겸직부서 및 하위 부서의 목록 정보를 조회한다.
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public List<LoginVO> selectAuthorCheckHiddenForOrgnzt(String esntlId, String author) throws Exception;

	/**
	 * 기안문서 조회한다.
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public LoginVO selectDraftCnsul(String cnsulId) throws Exception;

	/**
	 * 기안자 정보를 조회한다.
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public LoginVO selectDraftDate(String esntlId) throws Exception;

	/**
	 * 수신함에서 결재이력에서 반려 상태값만 수정한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public void updateSantcnHamPrevHist(SanctnHist sanctnHist) throws Exception;

	/**
	 * 결재정보를 등록한다.
	 * @param SanctnVO 결재정보가 담긴 객체
	 * @throws Exception
	 */
	public String selectApproKey(CnsulVO cnsulVO) throws Exception;
}
