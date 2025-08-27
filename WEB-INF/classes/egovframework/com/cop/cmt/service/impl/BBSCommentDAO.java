package egovframework.com.cop.cmt.service.impl;

import java.util.List;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.cop.bbs.service.Comment;
import egovframework.com.cop.bbs.service.CommentVO;

import org.springframework.stereotype.Repository;

/**
 * 댓글관리를 위한 데이터 접근 클래스
 * @author 공통컴포넌트개발팀 한성곤
 * @since 2009.06.29
 * @version 1.0
 * @see
 *
 * <pre>
 * << 개정이력(Modification Information) >>
 *   
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2009.06.29  한성곤          최초 생성
 *
 * </pre>
 */
@Repository("BBSCommentDAO")
public class BBSCommentDAO extends EgovComAbstractDAO {

    /**
     * 댓글에 대한 목록을 조회 한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    @SuppressWarnings("unchecked")
    public List<CommentVO> selectCommentList(CommentVO commentVO) throws Exception {
	return (List<CommentVO>) list("BBSCommentDAO.selectCommentList", commentVO);
    }
    
    /**
     * 댓글에 대한 목록을 조회 한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    @SuppressWarnings("unchecked")
    public List<CommentVO> selectCommentList_A(CommentVO commentVO) throws Exception {
	return (List<CommentVO>) list("BBSCommentDAO.selectCommentList_A", commentVO);
    }
    
    
    /**
     * 댓글에 대한 목록 건수를 조회 한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    public int selectCommentListCnt(CommentVO commentVO) throws Exception {
	return (Integer)select("BBSCommentDAO.selectCommentListCnt", commentVO);
    }
    
    
    /**
     * 댓글에 대한 목록 건수를 조회 한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    public int selectCommentListCnt_A(CommentVO commentVO) throws Exception {
	return (Integer)select("BBSCommentDAO.selectCommentListCnt_A", commentVO);
    }
    /**
     * 댓글을 등록한다.
     * 
     * @param comment
     * @throws Exception
     */
    public void insertComment(Comment comment) throws Exception {	
	insert("BBSCommentDAO.insertComment", comment);
    }
    
    /**
     * 댓글을 등록한다.
     * 
     * @param comment
     * @throws Exception
     */
    public void insertComment_A(Comment comment) throws Exception {	
	insert("BBSCommentDAO.insertComment_A", comment);
    }
    /**
     * 댓글을 삭제한다.
     * 
     * @param commentVO
     * @throws Exception
     */
    public void deleteComment(CommentVO commentVO) throws Exception {
	update("BBSCommentDAO.deleteComment", commentVO);
    }
    
    /**
     * 댓글을 삭제한다.
     * 
     * @param commentVO
     * @throws Exception
     */
    public void deleteComment_A(CommentVO commentVO) throws Exception {
	update("BBSCommentDAO.deleteComment_A", commentVO);
    }
    
    /**
     * 댓글에 대한 내용을 조회한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    public Comment selectComment(CommentVO commentVO) throws Exception {
	return (Comment)select("BBSCommentDAO.selectComment", commentVO);
    }
    
    /**
     * 댓글에 대한 내용을 수정한다.
     * 
     * @param comment
     * @throws Exception
     */
    public void updateComment(Comment comment) throws Exception {	
	insert("BBSCommentDAO.updateComment", comment);
    }
    
    /**
     * 댓글에 대한 패스워드를 조회 한다.
     * 
     * @param comment
     * @return
     * @throws Exception
     */
    public String getCommentPassword(Comment comment) throws Exception {
	return (String)select("BBSCommentDAO.getCommentPassword", comment);
    }

    
    /**
     * 댓글에 대한 목록 건수를 조회 한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    public int selectCommentListCnt_B(CommentVO commentVO) throws Exception {
	return (Integer)select("BBSCommentDAO.selectCommentListCnt_B", commentVO);
    }
	 /**
     * 댓글을 등록한다.
     * 
     * @param comment
     * @throws Exception
     */
    public void insertComment_B(Comment comment) throws Exception {	
	insert("BBSCommentDAO.insertComment_B", comment);
    }
    
    /**
     * 댓글을 삭제한다.
     * 
     * @param commentVO
     * @throws Exception
     */
    public void deleteComment_B(CommentVO commentVO) throws Exception {
	update("BBSCommentDAO.deleteComment_B", commentVO);
    }

	 /**
     * 댓글에 대한 목록을 조회 한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    @SuppressWarnings("unchecked")
    public List<CommentVO> selectCommentList_B(CommentVO commentVO) throws Exception {
	return (List<CommentVO>) list("BBSCommentDAO.selectCommentList_B", commentVO);
    }
    
    
    
    /**
     * 댓글에 대한 목록 건수를 조회 한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    public int selectCommentListCnt_G(CommentVO commentVO) throws Exception {
	return (Integer)select("BBSCommentDAO.selectCommentListCnt_G", commentVO);
    }
	 /**
     * 댓글을 등록한다.
     * 
     * @param comment
     * @throws Exception
     */
    public void insertComment_G(Comment comment) throws Exception {	
	insert("BBSCommentDAO.insertComment_G", comment);
    }
    
    public String selectBBSTitle(Comment comment) throws Exception {	
    	return (String) select("BBSCommentDAO.selectBBSTitle", comment);
    }
    
    public String selectBBSWritor(Comment comment) throws Exception {	
    	return (String) select("BBSCommentDAO.selectBBSWritor", comment);
    }
    
    /**
     * 댓글을 삭제한다.
     * 
     * @param commentVO
     * @throws Exception
     */
    public void deleteComment_G(CommentVO commentVO) throws Exception {
	update("BBSCommentDAO.deleteComment_G", commentVO);
    }

	 /**
     * 댓글에 대한 목록을 조회 한다.
     * 
     * @param commentVO
     * @return
     * @throws Exception
     */
    @SuppressWarnings("unchecked")
    public List<CommentVO> selectCommentList_G(CommentVO commentVO) throws Exception {
	return (List<CommentVO>) list("BBSCommentDAO.selectCommentList_G", commentVO);
    }
}
