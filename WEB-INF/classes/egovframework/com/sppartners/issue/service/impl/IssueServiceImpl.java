package egovframework.com.sppartners.issue.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.sppartners.issue.dao.IssueDAO;
import egovframework.com.sppartners.issue.service.IssueService;
import egovframework.com.sppartners.issue.vo.IssueRequestVO;
import egovframework.com.sppartners.issue.vo.IssueVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("issueService")
public class IssueServiceImpl implements IssueService {

	@Resource(name = "issueDAO")
	private IssueDAO issueDAO;
	
	/** 발급신청정보 키 생성 */
	@Resource(name="issueIdGnrService")
	private EgovIdGnrService issueIdGnrService;
	
	/** 발급신청정보 키 생성 */
	@Resource(name="reqIdGnrService")
	private EgovIdGnrService reqIdGnrService;
	
	/**
	 * 증명서발급정보 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public List<IssueVO> selectIssueList(IssueVO issueVO) throws Exception {
		return issueDAO.selectIssueList(issueVO);
	}

	/**
	 * 증명서발급정보 총 개수 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectIssueTotCnt(IssueVO issueVO) throws Exception {
		return issueDAO.selectIssueTotCnt(issueVO);
	}
	
	/**
	 * 증명서발급정보 등록 및 수정
	 * @param issueVO
	 * @throws Exception
	 */
	public void updateIssue(IssueVO issueVO) throws Exception {
		if( issueVO.getIssueId().equals("") ) {
			String issueId = issueIdGnrService.getNextStringId();
			issueVO.setIssueId(issueId);
		}
		issueDAO.updateIssue(issueVO);
	}
	
	/**
	 * 증명서 신청시 승인이 되면 발급가능 개수 수정
	 * @param issueRequestVO
	 * @throws Exception
	 */
	public void updateIssueCnt(IssueRequestVO issueRequestVO) throws Exception {
		issueDAO.updateIssueCnt(issueRequestVO);
	}
	
	/**
	 * 발급신청 목록을 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public List<IssueRequestVO> selectIssueRequestList(IssueRequestVO issueRequestVO) throws Exception {
		return issueDAO.selectIssueRequestList(issueRequestVO);
	}
	
	/**
	 * 발급신청 총개수 정보를 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectIssueRequestTotCnt(IssueRequestVO issueRequestVO) throws Exception {
		return issueDAO.selectIssueRequestTotCnt(issueRequestVO);
	}
	
	/**
	 * 발급신청정보를 등록/수정한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public void updateIssueRequest(IssueRequestVO issueRequestVO) throws Exception {
		if( issueRequestVO.getReqId().equals("") ) {
			String reqId = reqIdGnrService.getNextStringId();
			issueRequestVO.setReqId(reqId);
		}
		issueDAO.updateIssueRequest(issueRequestVO);
	}
	
	/**
	 * 발급신청정보를 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public IssueRequestVO selectIssueRequest(IssueRequestVO issueRequestVO) throws Exception {
		return issueDAO.selectIssueRequest(issueRequestVO);
	}
	
	/**
	 * 발급신청정보를 삭제한다.
	 * @param issueRequestVO
	 * @throws Exception
	 */
	public void deleteIssueRequest(IssueRequestVO issueRequestVO) throws Exception {
		issueDAO.deleteIssueRequest(issueRequestVO);;
	}
}
