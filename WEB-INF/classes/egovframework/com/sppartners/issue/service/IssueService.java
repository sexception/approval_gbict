package egovframework.com.sppartners.issue.service;

import java.util.List;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.sppartners.issue.vo.IssueRequestVO;
import egovframework.com.sppartners.issue.vo.IssueVO;

public interface IssueService {

	/**
	 * 증명서발급정보 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public List<IssueVO> selectIssueList(IssueVO issueVO) throws Exception;

	/**
	 * 증명서발급정보 총 개수 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectIssueTotCnt(IssueVO issueVO) throws Exception;
	
	/**
	 * 증명서발급정보 등록 및 수정
	 * @param issueVO
	 * @throws Exception
	 */
	public void updateIssue(IssueVO issueVO) throws Exception;
	
	/**
	 * 증명서 신청시 승인이 되면 발급가능 개수 수정
	 * @param issueRequestVO
	 * @throws Exception
	 */
	public void updateIssueCnt(IssueRequestVO issueRequestVO) throws Exception;
	
	/**
	 * 발급신청 목록을 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public List<IssueRequestVO> selectIssueRequestList(IssueRequestVO issueRequestVO) throws Exception;
	
	/**
	 * 발급신청 총개수 정보를 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectIssueRequestTotCnt(IssueRequestVO issueRequestVO) throws Exception;
	
	/**
	 * 발급신청정보를 등록/수정한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public void updateIssueRequest(IssueRequestVO issueRequestVO) throws Exception;
	
	/**
	 * 발급신청정보를 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public IssueRequestVO selectIssueRequest(IssueRequestVO issueRequestVO) throws Exception;
	
	/**
	 * 발급신청정보를 삭제한다.
	 * @param issueRequestVO
	 * @throws Exception
	 */
	public void deleteIssueRequest(IssueRequestVO issueRequestVO) throws Exception;
}
