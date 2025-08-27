package egovframework.com.sppartners.efd.service;

import java.util.List;
import java.util.Map;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.dam.per.service.KnoPersonalVO;

/**
 * 이전데이터 처리에 대한 Service Class
 * @author 임종호
 * @since 2016. 10. 11.
 * @version 1.0
 * @see
 * 
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2016.10.11.  임종호          최초 생성
 *
 * </pre>
 */
public interface PreApprovalService {
	
	/**
	 * 이전데이터 목록을 조회한다.
	 * @param 
	 * @throws Exception
	 */
	public List<PreApprovalVO> selectPreApprovalList(PreApprovalVO param) throws Exception;
	
	/**
	 * 이전데이터 목록 총 갯수를 조회한다.
	 * @param 
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectPreApprovalTotCnt(PreApprovalVO param) throws Exception;
	
	/**
	 * 이전데이터 양식 목록을 조회한다.
	 * @param param
	 * @return
	 * @throws Exception
	 */
	public List<Map<String, Object>> selectPreApprovalFormList(Map<String, Object> param) throws Exception;
	
	/**
	 * 이전데이터 조회한다.(첨부파일 포함)
	 * @param param
	 * @return
	 * @throws Exception
	 */
	public PreApprovalVO selectPreApproval(PreApprovalVO param) throws Exception;
}
