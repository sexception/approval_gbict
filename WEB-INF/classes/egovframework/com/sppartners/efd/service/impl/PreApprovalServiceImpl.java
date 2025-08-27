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
import egovframework.com.sppartners.efd.service.PreApprovalService;
import egovframework.com.sppartners.efd.service.PreApprovalVO;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;
import egovframework.com.sppartners.efd.service.Vcatnuse;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 이전데이터 처리에 대한 ServiceImpl Class 구현
 * 
 * @author 임종호
 * @since 2016. 10. 11.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 11.  임종호         최초 생성
 *
 * </pre>
 */
@Service("preApprovalService")
public class PreApprovalServiceImpl extends EgovAbstractServiceImpl implements PreApprovalService {
	
	@Resource(name = "PreApprovalDao")
	private PreApprovalDao dao;
	
	/**
	 * 이전데이터 목록을 조회한다.
	 * @param 
	 * @throws Exception
	 */
	public List<PreApprovalVO> selectPreApprovalList(PreApprovalVO param) throws Exception {
		return dao.selectPreApprovalList(param);
	}
	
	/**
	 * 이전데이터 목록 총 갯수를 조회한다.
	 * @param 
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectPreApprovalTotCnt(PreApprovalVO param) throws Exception {
		return dao.selectPreApprovalTotCnt(param);
	}
	
	/**
	 * 이전데이터 양식 목록을 조회한다.
	 * @param param
	 * @return
	 * @throws Exception
	 */
	public List<Map<String, Object>> selectPreApprovalFormList(Map<String, Object> param) throws Exception {
		return dao.selectPreApprovalFormList(param);
	}
	
	/**
	 * 이전데이터 조회한다.(첨부파일 포함)
	 * @param param
	 * @return
	 * @throws Exception
	 */
	public PreApprovalVO selectPreApproval(PreApprovalVO param) throws Exception {
		return dao.selectPreApproval(param);
	}
}
