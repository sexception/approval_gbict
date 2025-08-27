package egovframework.com.sppartners.efd.service.impl;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;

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
@Repository("ApprovalDao")
public class ApprovalDao extends EgovComAbstractDAO{
	
	/**
	 * 결재대기문서 목록을 가져온다.(협조, 참조 포함)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectWaitingList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("ApprovalDAO.selectWaitingList", cnsulVO);
	}
	
	/**
	 * 결재대기문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectWaitingTotCnt(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("ApprovalDAO.selectWaitingTotCnt", cnsulVO);
	}
	
	
	
	/**
	 * 진행문서 목록을 가져온다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 작성자ID
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectProceedingList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("ApprovalDAO.selectProceedingList", cnsulVO);
	}
	
	/**
	 * 진행문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectProceedingTotCnt(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("ApprovalDAO.selectProceedingTotCnt", cnsulVO);
	}
}
