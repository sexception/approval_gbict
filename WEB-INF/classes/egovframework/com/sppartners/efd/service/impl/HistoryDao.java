package egovframework.com.sppartners.efd.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;

/**
 * 전자결재 기안작성 처리에 대한 Dao Class 구현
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
@Repository("HistoryDao")
public class HistoryDao extends EgovComAbstractDAO{
	
	/**
	 * 품의를 등록한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertCnsul(CnsulVO cnsulVO) throws Exception {
		insert("ApprovalDAO.insertCnsul", cnsulVO);
	}
	
	/**
	 * 파일에 대한 상세정보를 조회한다.
	 * @param fileVO 파일정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public FileVO selectFileInf(FileVO fileVO) throws Exception {
		return (FileVO) select("ApprovalDAO.selectFileInf", fileVO);
	}
	
	/**
	 * 결재정보를 등록한다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertSanctn(SanctnVO sanctnVO) throws Exception {
		insert("ApprovalDAO.insertSanctn", sanctnVO);
	}
	
	/**
	 * 결재자선정보를 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return List
	 * @throws Exception
	 */
	public List<?> selectSanctnerLnList(SanctnVO sanctnVO) throws Exception {
		return list("ApprovalDAO.selectSanctnerLnList", sanctnVO);
	}
	
	/**
	 * 결재이력을 등록한다.
	 * @param sanctnHist 결재이력정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertSantcnHist(SanctnHist sanctnHist) throws Exception {
		insert("ApprovalDAO.insertSantcnHist", sanctnHist);
	}
	
	
	/**
	 * 문서양식 목록을 조회한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return List
	 * @throws Exception
	 *//*
	public List<?> selectDocFormList(DocFormVO docFormVO) throws Exception {
		return list("DocFormDAO.selectDocFormList", docFormVO);
	}
	
	*//**
	 * 문서양식를 상세조회 한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 *//*
	public DocFormVO selectDocFormDetail(DocFormVO docFormVO) throws Exception {
		return (DocFormVO) select("DocFormDAO.selectDocForm", docFormVO);
	}
	
	*//**
	 * 문서양식을 등록한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 *//*
	public void insertDocForm(DocFormVO docFormVO) throws Exception {
		insert("DocFormDAO.insertDocForm", docFormVO);
	}
	
	*//**
	 * 문서양식을 수정한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 *//*
	public void updateDocForm(DocFormVO docFormVO) throws Exception {
		update("DocFormDAO.updateDocForm", docFormVO);
	}
	
	*//**
	 * 문서양식 목록 총 갯수를 조회한다.
	 * @param docFormVO - 문서양식 정보가 담긴 객체
	 * @return int - 문서양식 토탈 카운트 수
	 * @throws Exception
	 *//*
	int selectDocFormTotCnt(DocFormVO docFormVO) throws Exception {
		return (Integer) select("DocFormDAO.selectDocFormTotCnt", docFormVO);
	}*/
}
