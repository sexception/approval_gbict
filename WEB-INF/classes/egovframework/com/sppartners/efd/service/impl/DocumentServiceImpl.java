package egovframework.com.sppartners.efd.service.impl;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.sppartners.efd.service.ApprovalService;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.DocumentService;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;
import egovframework.com.sppartners.efd.service.Vcatnuse;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 전자결재 문서함 처리에 대한 ServiceImpl Class 구현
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
@Service("documentService")
public class DocumentServiceImpl extends EgovAbstractServiceImpl implements DocumentService {
	
	@Resource(name = "DocumentDao")
	private DocumentDao dao;

	/**
	 * 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectDocumentList(CnsulVO cnsulVO) throws Exception {
		return dao.selectDocumentList(cnsulVO);
	}
	
	/**
	 * 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectDocumentTotCnt(cnsulVO);
	}
	
	/**
	 * 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectDocumentMasterList(CnsulVO cnsulVO) throws Exception {
		return dao.selectDocumentMasterList(cnsulVO);
	}
	
	/**
	 * 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentMasterTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectDocumentMasterTotCnt(cnsulVO);
	}
	
	/**
	 * 이전데이터 포함한 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectDocumentAndPreList(CnsulVO cnsulVO) throws Exception {
		return dao.selectDocumentAndPreList(cnsulVO);
	}
	
	/**
	 * 이전데이터 포함한 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentAndPreTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectDocumentAndPreTotCnt(cnsulVO);
	}
	
	/**
	 * 근거문서로 가져온 데이터 들을 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectBasisDocAndPreList(CnsulVO cnsulVO) throws Exception {
		return dao.selectBasisDocAndPreList(cnsulVO);
	}
}
