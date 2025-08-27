package egovframework.com.sppartners.efd.service.impl;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.efd.service.BtCnsul;
import egovframework.com.sppartners.efd.service.BtResult;
import egovframework.com.sppartners.efd.service.BtResultDetail;
import egovframework.com.sppartners.efd.service.CnsulCnrs;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.DtCnsul;
import egovframework.com.sppartners.efd.service.DtCnsulDetail;
import egovframework.com.sppartners.efd.service.EduCnsul;
import egovframework.com.sppartners.efd.service.EduCnsulDetail;
import egovframework.com.sppartners.efd.service.ErCnsul;
import egovframework.com.sppartners.efd.service.OtoCnsul;
import egovframework.com.sppartners.efd.service.OtoCnsulDetail;
import egovframework.com.sppartners.efd.service.OtsCnsul;
import egovframework.com.sppartners.efd.service.OtsCnsulDetail;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;

/**
 * 전자결재 기안함 처리에 대한 Dao Class 구현
 *
 * @author 임종호
 * @since 2016. 9. 2.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 2.  임종호         최초 생성
 *
 * </pre>
 */
@Repository("DraftingDao")
public class DraftingDao extends EgovComAbstractDAO{

	/**
	 * 기안문서 목록 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 작성자ID
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectDraftingList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("DraftingDAO.selectDraftingList", cnsulVO);
	}

	/**
	 * 기안문서 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectDraftingTotCnt(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("DraftingDAO.selectDraftingTotCnt", cnsulVO);
	}

	/**
	 * 품의를 등록한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertCnsul(CnsulVO cnsulVO) throws Exception {
		insert("DraftingDAO.insertCnsul", cnsulVO);
	}

	/**
	 * 결재이력을 등록한다.
	 * @param sanctnHist 결재이력정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertSantcnHist(SanctnHist sanctnHist) throws Exception {
		insert("DraftingDAO.insertSantcnHist", sanctnHist);
	}

	/**
	 * 결재이력 상세를 등록한다.
	 * 동적으로 SQL을 생성
	 * SP_TNVCATNCNSULHIST: 휴가품의이력
	 * @param param 결재이력상세정보가 담긴 객체(sql)
	 * @throws Exception
	 */
	public void insertSantcnHistDetail(Map<String, Object> param) throws Exception {
		insert("DraftingDAO.insertSantcnHistDetail", param);
	}

	/**
	 * 품의를 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateCnsul(CnsulVO cnsulVO) throws Exception {
		update("DraftingDAO.updateCnsul", cnsulVO);
	}

	/**
	 * 기안된 제목, 첨부문서, 상신일을 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateCnsulFile(CnsulVO cnsulVO) throws Exception {
		update("DraftingDAO.updateCnsulFile", cnsulVO);
	}

	/**
	 * 품의 상신일 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDraftingSanctn(CnsulVO cnsulVO) throws Exception {
		update("DraftingDAO.updateDraftingSanctn", cnsulVO);
	}

	/**
	 * 품의 결재일 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDraftingSanctnHist(SanctnHist sanctnHist) throws Exception {
		update("DraftingDAO.updateDraftingSanctnHist", sanctnHist);
	}

	/**
	 * 출장품의서 정보 수정
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDraftingDtCnsul(DtCnsul dtCnsul) throws Exception {
		update("DraftingDAO.updateDraftingDtCnsul", dtCnsul);
	}

	/**
	 * 출장품의서 상세 정보 수정
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDraftingDtCnsulDetail(DtCnsulDetail dtCnsulDetail) throws Exception {
		update("DraftingDAO.updateDraftingDtCnsulDetail", dtCnsulDetail);
	}

	/**
	 * 출장복명서 정보 수정
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDraftingBtResult(BtResult btResult) throws Exception {
		update("DraftingDAO.updateDraftingBtResult", btResult);
	}

	/**
	 * 결재이력 상세를 삭제한다.
	 * 동적으로 SQL을 생성
	 * SP_TNVCATNCNSULHIST: 휴가품의이력
	 * @param param 결재이력상세정보가 담긴 객체(sql)
	 * @throws Exception
	 */
	public void deleteSanctnHistDetail(Map<String, Object> param) throws Exception {
		insert("DraftingDAO.deleteSanctnHistDetail", param);
	}

	/**
	 * 결재이력을 수정한다.
	 * @param sanctnHist 결재이력정보가 담긴 객체
	 * @throws Exception
	 */
	public void deleteSanctnHist(SanctnHist sanctnHist) throws Exception {
		insert("DraftingDAO.deleteSanctnHist", sanctnHist);
	}

	/**
	 * 결재이력을 수정한다.
	 * @param sanctnHist 결재이력정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateSantcnHist(SanctnHist sanctnHist) throws Exception {
		insert("DraftingDAO.updateSantcnHist", sanctnHist);
	}

	/**
	 * 결재이력에서 반려 상태값만 수정한다.
	 * @param sanctnHist 결재이력정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateSantcnPrevHist(SanctnHist sanctnHist) throws Exception {
		insert("DraftingDAO.updateSantcnPrevHist", sanctnHist);
	}

	/**
	 * 수신함에서 결재이력에서 반려 상태값만 수정한다.
	 * @param sanctnHist 결재이력정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateSantcnHamPrevHist(SanctnHist sanctnHist) throws Exception {
		insert("DraftingDAO.updateSantcnHamPrevHist", sanctnHist);
	}

	/**
	 * 결재완료 체크 및 처리를 한다.(결재자가 더이상 없는 경우 해당문서를 완료처리)
	 * @param cnsulVO cnsulId : 품의정보ID
	 * @throws Exception
	 */
	public int updateApprovalReceiveCheck(CnsulVO cnsulVO) throws Exception {
		return update("DraftingDAO.updateApprovalReceiveCheck", cnsulVO);
	}

	/**
	 * 품의정보를 가져온다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId
	 * @throws Exception
	 */
	public CnsulVO selectCnsul(CnsulVO cnsulVO) throws Exception {
		return (CnsulVO) select("DraftingDAO.selectCnsul", cnsulVO);
	}

	/**
	 * 결재이력 및 결재이력상세 정보를 가져온다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public Map<String, Object> selectSanctnHist(CnsulVO cnsulVO) throws Exception {
		return (Map<String, Object>) select("DraftingDAO.selectSanctnHist", cnsulVO);
	}

	/**
	 * 상위 문서 결재이력 및 결재이력상세 정보를 가져온다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public Map<String, Object> selectSanctnPrevHist(CnsulVO cnsulVO) throws Exception {
		return (Map<String, Object>) select("DraftingDAO.selectSanctnPrevHist", cnsulVO);
	}

	/**
	 * 결재이력 본인(겸직자포함) 상세 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public Map<String, Object> selectSanctnMeHist(CnsulVO cnsulVO) throws Exception {
		return (Map<String, Object>) select("DraftingDAO.selectSanctnMeHist", cnsulVO);
	}

	/**
	 * 상신취소여부를 판단한다.(아무도 결재를 하지 않은 상태 일때)
	 * @param cnsulVO cnsulId : 품의정보ID
	 * @return 0 상신취소가능 1이상이면 상신취소불가
	 * @throws Exception
	 */
	public int isApprovalCancel(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("DraftingDAO.isApprovalCancel", cnsulVO);
	}

	/**
	 * 파일에 대한 상세정보를 조회한다.
	 * @param fileVO 파일정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public FileVO selectFileInf(FileVO fileVO) throws Exception {
		return (FileVO) select("DraftingDAO.selectFileInf", fileVO);
	}

	/**
	 * 품의정보ID로 파일에 대한 상세정보를 조회한다.
	 * @param CnsulVO 품의정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public FileVO selectFileInfWithCnsul(CnsulVO cnsulVO) throws Exception {
		return (FileVO) select("DraftingDAO.selectFileInfWithCnsul", cnsulVO);
	}

	/**
	 * 품의정보ID로 파일에 대한 상세정보를 조회한다.(첨부파일)
	 * @param CnsulVO 품의정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public List<FileVO> selectAtchFileInfWithCnsul(CnsulVO cnsulVO) throws Exception {
		return (List<FileVO>) list("DraftingDAO.selectAtchFileInfWithCnsul", cnsulVO);
	}

	/**
	 * 결재자선정보를 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return List
	 * @throws Exception
	 */
	public List<?> selectSanctnerLnList(SanctnVO sanctnVO) throws Exception {
		return list("DraftingDAO.selectSanctnerLnList", sanctnVO);
	}

	/**
	 * 결재정보를 등록한다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertSanctn(SanctnVO sanctnVO) throws Exception {
		insert("DraftingDAO.insertSanctn", sanctnVO);
	}

	/**
	 * 결재선정보를 등록한다.
	 * @param sanctnerLnVO 결재선정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertSanctnerLn(SanctnerLnVO sanctnerLnVO) throws Exception {
		insert("DraftingDAO.insertSanctnerLn", sanctnerLnVO);
	}

	/**
	 * 결재정보를 수정한다.(삭제)
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateSanctn(SanctnVO sanctnVO) throws Exception {
		update("DraftingDAO.updateSanctn", sanctnVO);
	}

	/**
	 * 결재정보를 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return
	 * @throws Exception
	 */
	public SanctnVO selectSanctn(SanctnVO sanctnVO) throws Exception {
		return (SanctnVO) select("DraftingDAO.selectSanctn", sanctnVO);
	}

	/**
	 * 결재정보 목록을 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<SanctnVO> selectSanctnList(SanctnVO sanctnVO) throws Exception{
		return (List<SanctnVO>) list("DraftingDAO.selectSanctnList", sanctnVO);
	};

	/**
	 * 결재이력 정보 목록을 조회한다.
	 * @param cnsulVO cnsulId : 품의정보id
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<Map<String, Object>> selectApprovalHistory(CnsulVO cnsulVO) throws Exception {
		return (List<Map<String, Object>>) list("DraftingDAO.selectApprovalHistory", cnsulVO);
	}

	/**
	 * 왼쪽 메뉴 badge 표시 정보 조회
	 * @param loginVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public Map<String, Object> selectMenuTotCnt(LoginVO loginVO) throws Exception {
		return (Map<String, Object>) select("DraftingDAO.selectMenuTotCnt", loginVO);
	}

	/**
	 * 다음 결재자 정보 목록을 가져온다.(다음 결재자에 메일발송 및 푸쉬용)
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<Map<String, Object>> selectNextSanctner(CnsulVO cnsulVO) throws Exception {
		return (List<Map<String, Object>>) list("DraftingDAO.selectNextSancnterList", cnsulVO);
	}

	/**
	 * 품의공유정보를 등록 수정한다.
	 * @param cnsulCnrs
	 * @throws Exception
	 */
	public void updateCnsulCnrs(CnsulCnrs cnsulCnrs) throws Exception {
		update("DraftingDAO.updateCnsulCnrs", cnsulCnrs);
	}

	/**
	 * 결재양식에 대한 마지막 결재 정보를 조회한다.
	 * @param cnsulVO applcntId, docFormId
	 * @return
	 * @throws Exception
	 */
	public String selectAutoSanctn(CnsulVO cnsulVO) throws Exception {
		return (String) select("DraftingDAO.selectAutoSanctn", cnsulVO);
	}

	/**
	 * 문서번호를 생성한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public CnsulVO selectCnsulDocNo(CnsulVO cnsulVO) throws Exception {
		return (CnsulVO) select("DraftingDAO.selectCnsulDocNo", cnsulVO);
	}

	/**
	 * 문서번호를 생성한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public CnsulVO selectCnsulDocNoNaming(CnsulVO cnsulVO) throws Exception {
		return (CnsulVO) select("DraftingDAO.selectCnsulDocNoNaming", cnsulVO);
	}

	/**
	 * 임시저장문서를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteCnsul(CnsulVO cnsulVO) throws Exception {
		delete("DraftingDAO.deleteCnsul", cnsulVO);
	}

	/**
	 * 특정한 양식으로 기안문 작성시 필요한 데이터를 조회한다.
	 * @param param
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public Map<String, Object> selectDraftingTargetData(Map<String, Object> param) throws Exception {
		return (Map<String, Object>) select("DraftingDAO.selectDraftingTargetData", param);
	}

	/**
	 * 메인화면에 보여주기 위한 카운팅을 구한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectMainApprovalCnt(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("DraftingDAO.selectMainApprovalCnt", cnsulVO);
	}

	/**
	 * 메인화면에 보여주기 위한 전자결재 목록 정보를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectMainApprovalList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("DraftingDAO.selectMainApprovalList", cnsulVO);
	}

	////////////////////////////////////폼양식///////////////////////////////////
	/**
	 * 품의서에 대한 폼양식명을 조회한다.(접수문서일 경우 수신문서의 폼양식명을 조회)
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public String selectDocFormCnsulAndRecver(CnsulVO cnsulVO) throws Exception {
		return (String) select("DraftingDAO.selectDocFormCnsulAndRecver", cnsulVO);
	}

	/**
	 * 폼양식(국내출장품의서) 데이터를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteDtCnsul(CnsulVO cnsulVO) throws Exception {
		delete("DraftingDAO.deleteDtCnsul", cnsulVO);
	}

	/**
	 * 폼양식(국내출장품의서) 데이터를 등록한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void insertDtCnsul(DtCnsul dtCnsul) throws Exception {
		update("DraftingDAO.insertDtCnsul", dtCnsul);
	}

	/**
	 * 폼양식(국내출장품의서상세) 데이터를 등록한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void insertDtCnsulDetail(DtCnsulDetail dtCnsulDetail) throws Exception {
		insert("DraftingDAO.insertDtCnsulDetail", dtCnsulDetail);
	}

	/**
	 * 폼양식(국내출장품의서) 데이터를 조회한다.
	 * @param dtCnsul
	 * @return
	 * @throws Exception
	 */
	public DtCnsul selectDtCnsul(CnsulVO cnsulVO) throws Exception {
		return (DtCnsul) select("DraftingDAO.selectDtCnsul", cnsulVO);
	}

	/**
	 * 폼양식(국내출장품의서상세) 데이터를 삭제한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void deleteDtCnsulDetail(DtCnsul dtCnsul) throws Exception {
		delete("DraftingDAO.deleteDtCnsulDetail", dtCnsul);
	}

	/**
	 * 출장복명서에 필요한 출장품의서 정보를 가져온다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectDtCnsulList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("DraftingDAO.selectDtCnsulList", cnsulVO);
	}

	/**
	 * 폼양식(출장복명서) 데이터를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteBtResult(CnsulVO cnsulVO) throws Exception {
		delete("DraftingDAO.deleteBtResult", cnsulVO);
	}

	/**
	 * 폼양식(출장복명서) 데이터를 등록한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void insertBtResult(BtResult btResult) throws Exception {
		update("DraftingDAO.insertBtResult", btResult);
	}

	/**
	 * 폼양식(출장복명서상세) 데이터를 등록한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void insertBtResultDetail(BtResultDetail btResultDetail) throws Exception {
		insert("DraftingDAO.insertBtResultDetail", btResultDetail);
	}

	/**
	 * 폼양식(출장복명서) 데이터를 조회한다.
	 * @param dtCnsul
	 * @return
	 * @throws Exception
	 */
	public BtResult selectBtResult(CnsulVO cnsulVO) throws Exception {
		return (BtResult) select("DraftingDAO.selectBtResult", cnsulVO);
	}

	/**
	 * 폼양식(출장복명서상세) 데이터를 삭제한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void deleteBtResultDetail(BtResult btResult) throws Exception {
		delete("DraftingDAO.deleteBtResultDetail", btResult);
	}

	/**
	 * 폼양식(초과근무명령서) 데이터를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteOtoCnsul(CnsulVO cnsulVO) throws Exception {
		delete("DraftingDAO.deleteOtoCnsul", cnsulVO);
	}

	/**
	 * 폼양식(초과근무명령서) 데이터를 등록한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void insertOtoCnsul(OtoCnsul otoCnsul) throws Exception {
		update("DraftingDAO.insertOtoCnsul", otoCnsul);
	}

	/**
	 * 폼양식(초과근무명령서상세) 데이터를 등록한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void insertOtoCnsulDetail(OtoCnsulDetail otoCnsulDetail) throws Exception {
		insert("DraftingDAO.insertOtoCnsulDetail", otoCnsulDetail);
	}

	/**
	 * 폼양식(초과근무명령서) 데이터를 조회한다.
	 * @param dtCnsul
	 * @return
	 * @throws Exception
	 */
	public OtoCnsul selectOtoCnsul(CnsulVO cnsulVO) throws Exception {
		return (OtoCnsul) select("DraftingDAO.selectOtoCnsul", cnsulVO);
	}

	/**
	 * 폼양식(초과근무명령서상세) 데이터를 삭제한다.
	 * @param dtCnsul
	 * @throws Exception
	 */
	public void deleteOtoCnsulDetail(OtoCnsul otoCnsul) throws Exception {
		delete("DraftingDAO.deleteOtoCnsulDetail", otoCnsul);
	}

	/**
	 * 초과근무내역서에 필요한 초과근무명령서 정보를 가져온다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectOtoCnsulList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("DraftingDAO.selectOtoCnsulList", cnsulVO);
	}

	/**
	 * 폼양식(초과근무내역서) 데이터를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteOtsCnsul(CnsulVO cnsulVO) throws Exception {
		delete("DraftingDAO.deleteOtsCnsul", cnsulVO);
	}

	/**
	 * 폼양식(초과근무내역서) 데이터를 등록한다.
	 * @param otsCnsul
	 * @throws Exception
	 */
	public void insertOtsCnsul(OtsCnsul otsCnsul) throws Exception {
		update("DraftingDAO.insertOtsCnsul", otsCnsul);
	}

	/**
	 * 폼양식(초과근무내역서상세) 데이터를 등록한다.
	 * @param otsCnsulDetail
	 * @throws Exception
	 */
	public void insertOtsCnsulDetail(OtsCnsulDetail otsCnsulDetail) throws Exception {
		insert("DraftingDAO.insertOtsCnsulDetail", otsCnsulDetail);
	}

	/**
	 * 폼양식(초과근무내역서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public OtsCnsul selectOtsCnsul(CnsulVO cnsulVO) throws Exception {
		return (OtsCnsul) select("DraftingDAO.selectOtsCnsul", cnsulVO);
	}

	/**
	 * 폼양식(초과근무내역서상세) 데이터를 삭제한다.
	 * @param otsCnsul
	 * @throws Exception
	 */
	public void deleteOtsCnsulDetail(OtsCnsul otsCnsul) throws Exception {
		delete("DraftingDAO.deleteOtsCnsulDetail", otsCnsul);
	}

	/**
	 * 폼양식(검사조서) 데이터를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteErCnsul(CnsulVO cnsulVO) throws Exception {
		delete("DraftingDAO.deleteErCnsul", cnsulVO);
	}

	/**
	 * 폼양식(검사조서) 데이터를 등록한다.
	 * @param erCnsul
	 * @throws Exception
	 */
	public void insertErCnsul(ErCnsul erCnsul) throws Exception {
		update("DraftingDAO.insertErCnsul", erCnsul);
	}

	/**
	 * 폼양식(검사조서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public ErCnsul selectErCnsul(CnsulVO cnsulVO) throws Exception {
		return (ErCnsul) select("DraftingDAO.selectErCnsul", cnsulVO);
	}

	/**
	 * 폼양식(교육신청) 데이터를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteEduCnsul(CnsulVO cnsulVO) throws Exception {
		delete("DraftingDAO.deleteEduCnsul", cnsulVO);
	}

	/**
	 * 폼양식(교육신청) 데이터를 등록한다.
	 * @param eduCnsul
	 * @throws Exception
	 */
	public void insertEduCnsul(EduCnsul eduCnsul) throws Exception {
		update("DraftingDAO.insertEduCnsul", eduCnsul);
	}

	/**
	 * 폼양식(교육신청상세) 데이터를 등록한다.
	 * @param eduCnsulDetail
	 * @throws Exception
	 */
	public void insertEduCnsulDetail(EduCnsulDetail eduCnsulDetail) throws Exception {
		insert("DraftingDAO.insertEduCnsulDetail", eduCnsulDetail);
	}

	/**
	 * 폼양식(교육신청서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public EduCnsul selectEduCnsul(CnsulVO cnsulVO) throws Exception {
		return (EduCnsul) select("DraftingDAO.selectEduCnsul", cnsulVO);
	}

	/**
	 * 폼양식(교육신청상세) 데이터를 삭제한다.
	 * @param eduCnsul
	 * @throws Exception
	 */
	public void deleteEduCnsulDetail(EduCnsul eduCnsul) throws Exception {
		delete("DraftingDAO.deleteEduCnsulDetail", eduCnsul);
	}

	/**
	 * 폼양식(해외출장품의) 데이터를 삭제한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void deleteBtCnsul(CnsulVO cnsulVO) throws Exception {
		delete("DraftingDAO.deleteBtCnsul", cnsulVO);
	}

	/**
	 * 폼양식(해외출장품의) 데이터를 등록한다.
	 * @param btCnsul
	 * @throws Exception
	 */
	public void insertBtCnsul(BtCnsul btCnsul) throws Exception {
		update("DraftingDAO.insertBtCnsul", btCnsul);
	}

	/**
	 * 폼양식(해외출장품의) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public BtCnsul selectBtCnsul(CnsulVO cnsulVO) throws Exception {
		return (BtCnsul) select("DraftingDAO.selectBtCnsul", cnsulVO);
	}

	/**
	 * 프로필에서 사용하는 국내출장정보
	 * @param esntlId 사용자고유ID
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<Map<String, Object>> selectDtCnsulProfile(String esntlId) throws Exception {
		return (List<Map<String, Object>>) list("DraftingDAO.selectDtCnsulProfile", esntlId);
	}

	/**
	 * 프로필에서 사용하는 해외출장정보
	 * @param esntlId 사용자고유ID
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<Map<String, Object>> selectBtCnsulProfile(String esntlId) throws Exception {
		return (List<Map<String, Object>>) list("DraftingDAO.selectBtCnsulProfile", esntlId);
	}

	/**
	 * 프로필에서 사용하는 초과근무정보
	 * @param esntlId 사용자고유ID
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<Map<String, Object>> selectOtoCnsulProfile(String esntlId) throws Exception {
		return (List<Map<String, Object>>) list("DraftingDAO.selectOtoCnsulProfile", esntlId);
	}

	/**
	 * 겸직부서 및 하위 부서의 목록 정보를 조회한다.
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<LoginVO> selectAuthorCheckHiddenForOrgnzt(String esntlId, String author) throws Exception {
		if (author == null) {
			author = "";
		}
		if (author.indexOf("A") > -1 || author.indexOf("T") > -1 ) {
			return (List<LoginVO>) list("DraftingDAO.selectAdminHiddenForOrgnzt", esntlId);
		} else {
			return (List<LoginVO>) list("DraftingDAO.selectAuthorCheckHiddenForOrgnzt", esntlId);
		}
	}

	/**
	 * 기안문서 조회한다.
	 * @param cnsulId
	 * @return
	 * @throws Exception
	 */
	public LoginVO selectDraftCnsul(String cnsulId) throws Exception {
		return (LoginVO) select("DraftingDAO.selectDraftCnsul", cnsulId);
	}

	/**
	 * 기안자 정보를 조회한다.
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public LoginVO selectDraftDate(String esntlId) throws Exception {
		return (LoginVO) select("DraftingDAO.selectDraftDate", esntlId);
	}
}
