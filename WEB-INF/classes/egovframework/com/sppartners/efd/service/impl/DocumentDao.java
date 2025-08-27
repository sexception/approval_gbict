package egovframework.com.sppartners.efd.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.efd.service.CnsulVO;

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
@Repository("DocumentDao")
public class DocumentDao extends EgovComAbstractDAO{

	/**
	 * 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectDocumentList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("DocumentDAO.selectDocumentList", cnsulVO);
	}
	
	/**
	 * 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentTotCnt(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("DocumentDAO.selectDocumentTotCnt", cnsulVO);
	}
	
	/**
	 * 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectDocumentMasterList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("DocumentDAO.selectDocumentMasterList", cnsulVO);
	}
	
	/**
	 * 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentMasterTotCnt(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("DocumentDAO.selectDocumentMasterTotCnt", cnsulVO);
	}
	
	/**
	 * 이전데이터 포함한 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectDocumentAndPreList(CnsulVO cnsulVO) throws Exception {
		if (cnsulVO.getClassification() == 1) {
			return (List<CnsulVO>) list("DocumentDAO.selectDocumentAndDraftingList", cnsulVO); //기안문서
		} else if (cnsulVO.getClassification() == 2) {
			return (List<CnsulVO>) list("DocumentDAO.selectDocumentAndProceedingList", cnsulVO); //결재문서
		} else if (cnsulVO.getClassification() == 3) {
			return (List<CnsulVO>) list("DocumentDAO.selectDocumentAndAgentList", cnsulVO); //(대결&후열) 문서
		} else if (cnsulVO.getClassification() == 4) {
			return (List<CnsulVO>) list("DocumentDAO.selectDocumentAndCCList", cnsulVO); //참조문서
		} else if (cnsulVO.getClassification() == 5) {
			return (List<CnsulVO>) list("DocumentDAO.selectDocumentAndShareList", cnsulVO); //전달문서
		} else {
			return (List<CnsulVO>) list("DocumentDAO.selectDocumentAndPreList", cnsulVO); //문서대장
		}
	}
	
	/**
	 * 이전데이터 포함한 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentAndPreTotCnt(CnsulVO cnsulVO) throws Exception {
		if (cnsulVO.getClassification() == 1) {
			return (Integer) select("DocumentDAO.selectDocumentAndDraftingTotCnt", cnsulVO); //기안문서
		} else if (cnsulVO.getClassification() == 2) {
			return (Integer) select("DocumentDAO.selectDocumentAndProceedingTotCnt", cnsulVO); //결재문서
		} else if (cnsulVO.getClassification() == 3) {
			return (Integer) select("DocumentDAO.selectDocumentAndAgentTotCnt", cnsulVO); //(대결&후열) 문서
		} else if (cnsulVO.getClassification() == 4) {
			return (Integer) select("DocumentDAO.selectDocumentAndCCTotCnt", cnsulVO); //(대결&후열) 문서
		} else if (cnsulVO.getClassification() == 5) {
			return (Integer) select("DocumentDAO.selectDocumentAndShareTotCnt", cnsulVO); //(대결&후열) 문서
		} else {
			return (Integer) select("DocumentDAO.selectDocumentAndPreTotCnt", cnsulVO); //문서대장
		}
	}
	
	/**
	 * 근거문서로 가져온 데이터 들을 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectBasisDocAndPreList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("DocumentDAO.selectBasisDocAndPreList", cnsulVO);
	}
}
