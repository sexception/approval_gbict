package egovframework.com.sppartners.issue.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.issue.vo.IssueRequestVO;
import egovframework.com.sppartners.issue.vo.IssueVO;

@Repository("issueDAO")
public class IssueDAO extends EgovComAbstractDAO {

	/**
	 * 증명서발급정보 목록 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<IssueVO> selectIssueList(IssueVO issueVO) throws Exception {
		return (List<IssueVO>) list("issueDAO.selectIssueList", issueVO);
	}

	/**
	 * 증명서발급정보 총 개수 조회
	 * 
	 * @param comCodeVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectIssueTotCnt(IssueVO issueVO) throws Exception {
		return (Integer) select("issueDAO.selectIssueTotCnt", issueVO);
	}
	
	/**
	 * 증명서발급정보 등록 및 수정
	 * @param issueVO
	 * @throws Exception
	 */
	public void updateIssue(IssueVO issueVO) throws Exception {
		update("issueDAO.updateIssue", issueVO);
	}
	
	/**
	 * 증명서 신청시 승인이 되면 발급가능 개수 수정
	 * @param issueRequestVO
	 * @throws Exception
	 */
	public void updateIssueCnt(IssueRequestVO issueRequestVO) throws Exception {
		update("issueDAO.updateIssueCnt", issueRequestVO);
	}
	
	/**
	 * 발급신청 목록을 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<IssueRequestVO> selectIssueRequestList(IssueRequestVO issueRequestVO) throws Exception {
		return (List<IssueRequestVO>) list("issueDAO.selectIssueRequestList", issueRequestVO);
	}
	
	/**
	 * 발급신청 총개수 정보를 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectIssueRequestTotCnt(IssueRequestVO issueRequestVO) throws Exception {
		return (Integer) select("issueDAO.selectIssueRequestTotCnt", issueRequestVO);
	}
	
	/**
	 * 발급신청정보를 등록/수정한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public void updateIssueRequest(IssueRequestVO issueRequestVO) throws Exception {
		update("issueDAO.updateIssueRequest", issueRequestVO);
	}
	
	/**
	 * 발급신청정보를 조회한다.
	 * @param issueRequestVO
	 * @return
	 * @throws Exception
	 */
	public IssueRequestVO selectIssueRequest(IssueRequestVO issueRequestVO) throws Exception {
		return (IssueRequestVO) select("issueDAO.selectIssueRequest", issueRequestVO);
	}
	
	/**
	 * 발급신청정보를 삭제한다.
	 * @param issueRequestVO
	 * @throws Exception
	 */
	public void deleteIssueRequest(IssueRequestVO issueRequestVO) throws Exception {
		delete("issueDAO.deleteIssueRequest", issueRequestVO);
	}
}
