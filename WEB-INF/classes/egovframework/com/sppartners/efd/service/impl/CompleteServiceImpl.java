package egovframework.com.sppartners.efd.service.impl;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.sppartners.efd.service.ApprovalService;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.CompleteService;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;
import egovframework.com.sppartners.efd.service.Vcatnuse;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 전자결재 기안작성 처리에 대한 ServiceImpl Class 구현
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
@Service("completeService")
public class CompleteServiceImpl extends EgovAbstractServiceImpl implements CompleteService {
	
	@Resource(name = "CompleteDao")
	private CompleteDao dao;
	
	/**
	 * 완료된 대결/후열문서 목록을 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 접속한 사용자ID
	 * @throws Exception
	 */
	public List<CnsulVO> selectAgentList(CnsulVO cnsulVO) throws Exception {
		return dao.selectAgentList(cnsulVO);
	}
	
	/**
	 * 완료된 대결/후열문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectAgentTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectAgentTotCnt(cnsulVO);
	}
	
	/**
	 * 완료된 공유문서 목록을 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 접속한 사용자ID
	 * @throws Exception
	 */
	public List<CnsulVO> selectShareList(CnsulVO cnsulVO) throws Exception {
		return dao.selectShareList(cnsulVO);
	}
	
	/**
	 * 완료된 공유문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectShareTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectShareTotCnt(cnsulVO);
	}
	
	/**
	 * 참조문서 목록을 가져온다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 접속한 사용자ID
	 * @throws Exception
	 */
	public List<CnsulVO> selectCCList(CnsulVO cnsulVO) throws Exception {
		return dao.selectCCList(cnsulVO);
	}
	
	/**
	 * 참조문서 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectCCTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectCCTotCnt(cnsulVO);
	}
}
