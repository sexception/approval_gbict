package egovframework.com.cop.bbs.service.impl;

import java.util.Iterator;
import java.util.List;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.cop.bbs.service.Board;
import egovframework.com.cop.bbs.service.BoardVO;
import egovframework.com.cop.bbs.service.MileageVO;
import egovframework.com.uss.umt.service.UserManageVO;

import org.springframework.stereotype.Repository;

/**
 * 게시물 관리를 위한 데이터 접근 클래스
 * @author 공통서비스개발팀 이삼섭
 * @since 2009.06.01
 * @version 1.0
 * @see
 *
 * <pre>
 * << 개정이력(Modification Information) >>
 *   
 *   수정일      수정자           수정내용
 *  -------      --------    ---------------------------
 *   2009.3.19  이삼섭          최초 생성
 *   2011.09.22 서준식          nttId IdGen 서비스로 변경
 * </pre>
 */
@Repository("BBSManageDAO")
public class BBSManageDAO extends EgovComAbstractDAO {

    /**
     * 게시판에 게시물을 등록 한다.
     * 
     * @param board
     * @throws Exception
     */
    public void insertBoardArticle(Board board) throws Exception {
	//long nttId = (Long)select("BBSManageDAO.selectMaxNttId");//2011.09.22
	//board.setNttId(nttId);//2011.09.22
	
	insert("BBSManageDAO.insertBoardArticle", board);
    }
    
    public void insertBoardArticle_A(Board board) throws Exception {
    	//long nttId = (Long)select("BBSManageDAO.selectMaxNttId");//2011.09.22
    	//board.setNttId(nttId);//2011.09.22
    	
    	insert("BBSManageDAO.insertBoardArticle_A", board);
    }
        
    public void insertBoardArticle_B(Board board) throws Exception {
    	//long nttId = (Long)select("BBSManageDAO.selectMaxNttId");//2011.09.22
    	//board.setNttId(nttId);//2011.09.22
    	
    	insert("BBSManageDAO.insertBoardArticle_B", board);
    }
        


    /**
     * 게시판에 답변 게시물을 등록 한다.
     * 
     * @param board
     * @throws Exception
     */
    public long replyBoardArticle(Board board) throws Exception {
	long nttId = (Long)select("BBSManageDAO.selectMaxNttId");
	board.setNttId(nttId);
	
	insert("BBSManageDAO.replyBoardArticle", board);

	//----------------------------------------------------------
	// 현재 글 이후 게시물에 대한 NTT_NO를 증가 (정렬을 추가하기 위해)
	//----------------------------------------------------------
	//String parentId = board.getParnts();
	long nttNo = (Long)select("BBSManageDAO.getParentNttNo", board);

	board.setNttNo(nttNo);
	update("BBSManageDAO.updateOtherNttNo", board);

	board.setNttNo(nttNo + 1);
	update("BBSManageDAO.updateNttNo", board);

	return nttId;
    }
	
    /**
     * 게시판에 답변 게시물을 등록 한다.
     * 
     * @param board
     * @throws Exception
     */
    public long replyBoardArticle_A(Board board) throws Exception {
	long nttId = (Long)select("BBSManageDAO.selectMaxNttId_A");
	board.setNttId(nttId);
	
	insert("BBSManageDAO.replyBoardArticle_A", board);

	//----------------------------------------------------------
	// 현재 글 이후 게시물에 대한 NTT_NO를 증가 (정렬을 추가하기 위해)
	//----------------------------------------------------------
	//String parentId = board.getParnts();
	long nttNo = (Long)select("BBSManageDAO.getParentNttNo_A", board);

	board.setNttNo(nttNo);
	update("BBSManageDAO.updateOtherNttNo_A", board);

	board.setNttNo(nttNo + 1);
	update("BBSManageDAO.updateNttNo_A", board);

	return nttId;
    }
    
    public long replyBoardArticle_B(Board board) throws Exception {
	long nttId = (Long)select("BBSManageDAO.selectMaxNttId_B");
	board.setNttId(nttId);
	
	insert("BBSManageDAO.replyBoardArticle_B", board);

	//----------------------------------------------------------
	// 현재 글 이후 게시물에 대한 NTT_NO를 증가 (정렬을 추가하기 위해)
	//----------------------------------------------------------
	//String parentId = board.getParnts();
	long nttNo = (Long)select("BBSManageDAO.getParentNttNo_B", board);

	board.setNttNo(nttNo);
	update("BBSManageDAO.updateOtherNttNo_B", board);

	board.setNttNo(nttNo + 1);
	update("BBSManageDAO.updateNttNo_B", board);

	return nttId;
    }
    
    /**
     * 게시물 한 건에 대하여 상세 내용을 조회 한다.
     * 
     * @param boardVO
     * @return
     * @throws Exception
     */
    public BoardVO selectBoardArticle(BoardVO boardVO) throws Exception {
	return (BoardVO)select("BBSManageDAO.selectBoardArticle", boardVO);
    }

    /**
     * 조건에 맞는 게시물 목록을 조회 한다.
     * 
     * @param boardVO
     * @return
     * @throws Exception
     */
    @SuppressWarnings("unchecked")
    public List<BoardVO> selectBoardArticleList(BoardVO boardVO) throws Exception {
	return (List<BoardVO>) list("BBSManageDAO.selectBoardArticleList", boardVO);
    }

    /**
     * 조건에 맞는 게시물 목록에 대한 전체 건수를 조회 한다.
     * 
     * @param boardVO
     * @return
     * @throws Exception
     */
    public int selectBoardArticleListCnt(BoardVO boardVO) throws Exception {
	return (Integer)select("BBSManageDAO.selectBoardArticleListCnt", boardVO);
    }

    /**
     * 게시물 한 건의 내용을 수정 한다.
     * 
     * @param board
     * @throws Exception
     */
    public void updateBoardArticle(Board board) throws Exception {
	update("BBSManageDAO.updateBoardArticle", board);
    }
    
    /**
     * 게시물 한 건의 내용을 수정 한다.(클러스터)
     * 
     * @param board
     * @throws Exception
     */
    public void updateBoardArticle_A(Board board) throws Exception {
	update("BBSManageDAO.updateBoardArticle_A", board);
    }
    
    /**
     * 게시물 한 건의 내용을 수정 한다.(SW융합센터)
     * 
     * @param board
     * @throws Exception
     */
    public void updateBoardArticle_B(Board board) throws Exception {
	update("BBSManageDAO.updateBoardArticle_B", board);
    }

    /**
     * 게시물 한 건을 삭제 한다.
     * 
     * @param board
     * @throws Exception
     */
    public void deleteBoardArticle(Board board) throws Exception {
	update("BBSManageDAO.deleteBoardArticle", board);
    }

    /**
     * 게시물에 대한 조회 건수를 수정 한다.
     * 
     * @param board
     * @throws Exception
     */
    public void updateInqireCo(BoardVO boardVO) throws Exception {
	update("BBSManageDAO.updateInqireCo", boardVO);
    }

    /**
     * 게시물에 대한 현재 조회 건수를 조회 한다.
     * 
     * @param boardVO
     * @return
     * @throws Exception
     */
    public int selectMaxInqireCo(BoardVO boardVO) throws Exception {
	return (Integer)select("BBSManageDAO.selectMaxInqireCo", boardVO);
    }

    /**
     * 게시판에 대한 목록을 정렬 순서로 조회 한다.
     * 
     * @param boardVO
     * @return
     * @throws Exception
     */
    @SuppressWarnings("unchecked")
    public List<BoardVO> selectNoticeListForSort(Board board) throws Exception {
	return (List<BoardVO>) list("BBSManageDAO.selectNoticeListForSort", board);
    }

    /**
     * 게사판에 대한 정렬 순서를 수정 한다.
     * 
     * @param sortList
     * @throws Exception
     */
    public void updateSortOrder(List<BoardVO> sortList) throws Exception {
	BoardVO vo;
	Iterator<BoardVO> iter = sortList.iterator();
	while (iter.hasNext()) {
	    vo = (BoardVO)iter.next();
	    update("BBSManageDAO.updateSortOrder", vo);
	}
    }

    /**
     * 게시판에 대한 현재 게시물 번호의 최대값을 구한다.
     * 
     * @param boardVO
     * @return
     * @throws Exception
     */
    public long selectNoticeItemForSort(Board board) throws Exception {
	return (Long)select("BBSManageDAO.selectNoticeItemForSort", board);
    }

    /**
     * 방명록에 대한 목록을 조회 한다.
     * 
     * @param boardVO
     * @return
     * @throws Exception
     */
    @SuppressWarnings("unchecked")
    public List<BoardVO> selectGuestList(BoardVO boardVO) throws Exception {
	return (List<BoardVO>) list("BBSManageDAO.selectGuestList", boardVO);
    }

    /**
     * 방명록에 대한 목록 건수를 조회 한다.
     * 
     * @param boardVO
     * @return
     * @throws Exception
     */
    public int selectGuestListCnt(BoardVO boardVO) throws Exception {
	return (Integer)select("BBSManageDAO.selectGuestListCnt", boardVO);
    }

    /**
     * 방명록 내용을 삭제 한다.
     * 
     * @param boardVO
     * @throws Exception
     */
    public void deleteGuestList(BoardVO boardVO) throws Exception {
	update("BBSManageDAO.deleteGuestList", boardVO);
    }

    /**
     * 방명록에 대한 패스워드를 조회 한다.
     * 
     * @param board
     * @return
     * @throws Exception
     */
    public String getPasswordInf(Board board) throws Exception {
	return (String)select("BBSManageDAO.getPasswordInf", board);
    }
    
    public String getPasswordInf_A(Board board) throws Exception {
	return (String)select("BBSManageDAO.getPasswordInf_A", board);
    }
    
    public BoardVO selectBoardArticle_A(BoardVO vo) throws Exception {
    	return (BoardVO) select("BBSManageDAO.selectBoardArticle_A", vo);
    }
    
    public List<BoardVO> selectBoardArticleList_A(BoardVO boardVO) throws Exception {
    	return (List<BoardVO>) list("BBSManageDAO.selectBoardArticleList_A", boardVO);
    }
    
    public int selectBoardArticleListCnt_A(BoardVO boardVO) throws Exception {
    	return (Integer)select("BBSManageDAO.selectBoardArticleListCnt_A", boardVO);
    }
    
    public List<BoardVO> selectGuestList_A(BoardVO boardVO) {
    	return (List<BoardVO>) list("BBSManageDAO.selectGuestList_A", boardVO);
    }
    
    public int selectGuestListCnt_A(BoardVO boardVO) throws Exception {
    	return (Integer)select("BBSManageDAO.selectGuestListCnt_A", boardVO);
    }
    
    public List<BoardVO> selectBoardArticleList_B(BoardVO boardVO) throws Exception {
		return (List<BoardVO>) list("BBSManageDAO.selectBoardArticleList_B", boardVO);
    }
    
    public int selectBoardArticleListCnt_B(BoardVO boardVO) throws Exception {
    	return (Integer)select("BBSManageDAO.selectBoardArticleListCnt_B", boardVO);
    }

	public int selectMaxInqireCo_A(BoardVO boardVO) throws Exception {
		return (Integer)select("BBSManageDAO.selectMaxInqireCo_A", boardVO);
	}
	
	public void updateInqireCo_A(BoardVO boardVO) throws Exception {
		update("BBSManageDAO.updateInqireCo_A", boardVO);
	}
	
	public int selectMaxInqireCo_B(BoardVO boardVO) throws Exception {
		return (Integer)select("BBSManageDAO.selectMaxInqireCo_B", boardVO);
	}
	
	public void updateInqireCo_B(BoardVO boardVO) throws Exception {
		update("BBSManageDAO.updateInqireCo_B", boardVO);
	}
	
	public BoardVO selectBoardArticle_B(BoardVO vo) throws Exception {
    	return (BoardVO) select("BBSManageDAO.selectBoardArticle_B", vo);
    }
	
	/**
     * 게시물 한 건을 삭제 한다.
     * 
     * @param board
     * @throws Exception
     */
    public void deleteBoardArticle_A(Board board) throws Exception {
	update("BBSManageDAO.deleteBoardArticle_A", board);
    }
	
    /**
     * 게시물 한 건을 삭제 한다.
     * 
     * @param board
     * @throws Exception
     */
    public void deleteBoardArticle_B(Board board) throws Exception {
	update("BBSManageDAO.deleteBoardArticle_B", board);
    }

	public int getPwdInf_B(BoardVO boardVO) {
		return (int)select("BBSManageDAO.getPwdInf_B", boardVO);
	}

	
	
	/**
	 * 	포탈용 게시판 DAO 
	 **/
	public void deleteBoardArticle_C(Board board) {
		update("BBSManageDAO.deleteBoardArticle_C", board);
		
	}

	public long replyBoardArticle_C(Board board) {
		long nttId = (Long)select("BBSManageDAO.selectMaxNttId_C");
		board.setNttId(nttId);
		
		insert("BBSManageDAO.replyBoardArticle_C", board);

		//----------------------------------------------------------
		// 현재 글 이후 게시물에 대한 NTT_NO를 증가 (정렬을 추가하기 위해)
		//----------------------------------------------------------
		//String parentId = board.getParnts();
		long nttNo = (Long)select("BBSManageDAO.getParentNttNo_C", board);

		board.setNttNo(nttNo);
		update("BBSManageDAO.updateOtherNttNo_C", board);

		board.setNttNo(nttNo + 1);
		update("BBSManageDAO.updateNttNo_C", board);

		return nttId;
		
	}

	public void insertBoardArticle_C(Board board) {
		insert("BBSManageDAO.insertBoardArticle_C", board);
		
	}

	public int selectMaxInqireCo_C(BoardVO boardVO) {
		return (Integer)select("BBSManageDAO.selectMaxInqireCo_C", boardVO);
	}

	public BoardVO selectBoardArticle_C(BoardVO vo) {
		return (BoardVO) select("BBSManageDAO.selectBoardArticle_C", vo);
	}

	public List<BoardVO> selectBoardArticleList_C(BoardVO boardVO) {
		return (List<BoardVO>) list("BBSManageDAO.selectBoardArticleList_C", boardVO);
	}

	public int selectBoardArticleListCnt_C(BoardVO boardVO) {
		return (Integer)select("BBSManageDAO.selectBoardArticleListCnt_C", boardVO);
	}

	public void updateBoardArticle_C(Board board) {
		update("BBSManageDAO.updateBoardArticle_C", board);
		
	}

	public void updateInqireCo_C(BoardVO boardVO) {
		update("BBSManageDAO.updateInqireCo_C", boardVO);
	}
	
	public void moveBbsContent(BoardVO boardVO){
		update("BBSManageDAO.updateBbsId",boardVO);
	}
	public void moveBbsContentComment(BoardVO boardVO){
		update("BBSManageDAO.updateBbsCommentBbsId",boardVO);
	}
	
	public MileageVO selectMileage(String bbsGbn){
		return (MileageVO) select("BBSManageDAO.selectMileage",bbsGbn);
	}
	public void updateMileage(MileageVO mileageVO){
		update("BBSManageDAO.updateMileage",mileageVO);
	}
	public void insertMileage(MileageVO mileageVO){
		insert("BBSManageDAO.insertMileage",mileageVO);
	}
	public void updateUserMileage(MileageVO mileageVO){
		update("BBSManageDAO.updateUserMileage",mileageVO);
	}
	
	public List<?> selectMileageList() throws Exception {
		return (List<?>) list("BBSManageDAO.selectMileageList");
	}
	
	public int selectUserMileage(MileageVO mileageVO) throws Exception{
		return (int) select("BBSManageDAO.selectUserMileage" ,mileageVO);
	}
	
	public List<?> selectUserMileageList(UserManageVO vo) throws Exception {
		return (List<?>) list("BBSManageDAO.selectUserMileageList",vo);
	}
	
	public int selectUserMileageListCnt(UserManageVO vo) throws Exception{
		return (int) select("BBSManageDAO.selectUserMileageListCnt" ,vo);
	}
	public List<?> selectOrgnztGroup() throws Exception {
		return (List<?>) list("BBSManageDAO.selectOrgnztGroup");
	}

	public void copyBbsContent(Board board){
		insert("BBSManageDAO.copyBoardArticle_C", board);
	}
	
	public void insertAtchFileId(Board board){
		insert("BBSManageDAO.insertAtchFileId", board.getAtchFileId());
		insert("BBSManageDAO.insertAtchFileDetail", board);
	}
}
