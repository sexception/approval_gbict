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
@Service("approvalService")
public class ApprovalServiceImpl extends EgovAbstractServiceImpl implements ApprovalService {
	
	@Resource(name = "ApprovalDao")
	private ApprovalDao dao;
	
	/** 품의정보 키 생성 */
	@Resource(name = "cnsulIdGnrService")
	private EgovIdGnrService cnsulIdGnrService;
	
	/** 결재이력 키 생성 */
	@Resource(name = "sanctnHistIdGnrService")
	private EgovIdGnrService sanctnHistIdGnrService;
	
	/** 결재정보 키 생성 */
	@Resource(name = "sanctnIdGnrService")
	private EgovIdGnrService sanctnIdGnrService;
	
	/** 휴가사용정보 키 생성 */
	@Resource(name = "vcatnUseIdGnrService")
	private EgovIdGnrService vcatnUseIdGnrService;

	
	/**
	 * 결재대기문서 목록을 조회한다.(협조, 참조포함)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	public List<CnsulVO> selectWaitingList(CnsulVO cnsulVO) throws Exception {
		return dao.selectWaitingList(cnsulVO);
	}
	
	/**
	 * 결재대기문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectWaitingTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectWaitingTotCnt(cnsulVO);
	}
	
	/**
	 * 진행문서 목록을 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 작성자ID
	 * @throws Exception
	 */
	public List<CnsulVO> selectProceedingList(CnsulVO cnsulVO) throws Exception {
		return dao.selectProceedingList(cnsulVO);
	}
	
	/**
	 * 진행문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectProceedingTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectProceedingTotCnt(cnsulVO);
	}
	
	
}
