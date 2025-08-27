package egovframework.com.sppartners.efd.service;

import java.util.List;
import java.util.Map;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.dam.per.service.KnoPersonalVO;

/**
 * 전자결재 결재함 처리에 대한 Service Class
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
public interface ApprovalService {
	
	/**
	 * 결재대기정보 목록을 조회한다.(협조, 참조 포함)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	public List<CnsulVO> selectWaitingList(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 결재대기정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectWaitingTotCnt(CnsulVO cnsulVO) throws Exception;
	
	
	/**
	 * 진행문서 목록을 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 작성자ID
	 * @throws Exception
	 */
	public List<CnsulVO> selectProceedingList(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 진행문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectProceedingTotCnt(CnsulVO cnsulVO) throws Exception;
	
	
	
	
}
