package egovframework.com.sppartners.efd.service;

import java.util.List;
import java.util.Map;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.dam.per.service.KnoPersonalVO;

/**
 * 전자결재 문서함 처리에 대한 Service Class
 * @author 임종호
 * @since 2016. 9. 3.
 * @version 1.0
 * @see
 * 
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2016.9.3.  임종호          최초 생성
 *
 * </pre>
 */
public interface DocumentService {
	
	/**
	 * 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectDocumentList(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentTotCnt(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectDocumentMasterList(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentMasterTotCnt(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 이전데이터 포함한 문서관리 정보 목록을 가져온다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectDocumentAndPreList(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 이전데이터 포함한 문서관리정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public int selectDocumentAndPreTotCnt(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 근거문서로 가져온 데이터 들을 조회한다.
	 * @param cnsulVO cnsulId, cnsulSttus
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectBasisDocAndPreList(CnsulVO cnsulVO) throws Exception;
}
