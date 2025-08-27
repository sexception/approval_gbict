package egovframework.com.cop.bbs.service.impl;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.EgovFileMngService;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cop.bbs.service.Board;
import egovframework.com.cop.bbs.service.BoardVO;
import egovframework.com.cop.bbs.service.EgovBBSManageService;
import egovframework.com.cop.bbs.service.MileageVO;
import egovframework.com.cop.ems.service.AtchmnFileVO;
import egovframework.com.uss.umt.service.UserManageVO;
import egovframework.com.utl.fcc.service.EgovDateUtil;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.rte.fdl.property.EgovPropertyService;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

/**
 * 게시물 관리를 위한 서비스 구현 클래스
 * 
 * @author 공통서비스개발팀 이삼섭
 * @since 2009.06.01
 * @version 1.0
 * @see
 *
 *      <pre>
 * << 개정이력(Modification Information) >>
 * 
 *   수정일     	수정자           수정내용
 *  -----------    --------    ---------------------------
 *   2009.03.19  	이삼섭          최초 생성
 *  2011.09.22 	서준식          nttId IdGen 서비스로 변경
 *  2014.02.21		이기하          답글에 대한 nttId 생성
 * </pre>
 */
@Service("EgovBBSManageService")
public class EgovBBSManageServiceImpl extends EgovAbstractServiceImpl implements EgovBBSManageService {

	@Resource(name = "BBSManageDAO")
	private BBSManageDAO bbsMngDAO;

	@Resource(name = "EgovFileMngService")
	private EgovFileMngService fileService;
	
	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService filePortalService;

	@Resource(name = "propertiesService")
	protected EgovPropertyService propertyService;

	@Resource(name = "egovNttIdGnrService")
	private EgovIdGnrService nttIdgenService;

	@Resource(name = "BBSLoneMasterDAO")
	private BBSLoneMasterDAO masterDAO;
	
	@Resource(name = "portalFileIdGnrService")
	private EgovIdGnrService idgenServicePortal;

	/**
	 * 게시물 한 건을 삭제 한다.
	 *
	 * @see egovframework.com.cop.bbs.brd.service.EgovBBSManageService#deleteBoardArticle(egovframework.com.cop.bbs.brd.service.Board)
	 */
	public void deleteBoardArticle(Board board) throws Exception {
		FileVO fvo = new FileVO();

		fvo.setAtchFileId(board.getAtchFileId());

		board.setNttSj("이 글은 작성자에 의해서 삭제되었습니다.");

		String BoardDB = masterDAO.selectMasterLargeCodeInBoard(board);
		if (BoardDB == null) {	
			bbsMngDAO.deleteBoardArticle(board);			
		}else if(BoardDB.equals("A")){
			bbsMngDAO.deleteBoardArticle_A(board);
		}else if(BoardDB.equals("B")){
			bbsMngDAO.deleteBoardArticle_B(board);
		}else if(BoardDB.equals("C")){
			bbsMngDAO.deleteBoardArticle_C(board);
		}else{
			bbsMngDAO.deleteBoardArticle(board);
		}

		if (!"".equals(fvo.getAtchFileId()) || fvo.getAtchFileId() != null) {
			if(BoardDB.equals("C"))
			{
				filePortalService.deleteAllFileInf(fvo);
			}
			else
			{
				fileService.deleteAllFileInf(fvo);
			}
		}
	}

	/**
	 * 게시판에 게시물 또는 답변 게시물을 등록 한다.
	 *
	 * @see egovframework.com.cop.bbs.brd.service.EgovBBSManageService#insertBoardArticle(egovframework.com.cop.bbs.brd.service.Board)
	 */
	public void insertBoardArticle(Board board) throws Exception {
		// SORT_ORDR는 부모글의 소트 오더와 같게, NTT_NO는 순서대로 부여
		String BoardDB = masterDAO.selectMasterLargeCodeInBoard(board);
		
		if ("Y".equals(board.getReplyAt())) {
			// 답글인 경우 1. Parnts를 세팅, 2.Parnts의 sortOrdr을 현재글의 sortOrdr로 가져오도록,
			// 3.nttNo는 현재 게시판의 순서대로
			// replyLc는 부모글의 ReplyLc + 1
			board.setNttId(nttIdgenService.getNextIntegerId()); // 답글에 대한 nttId
			if (BoardDB == null) {				
				// 생성
				bbsMngDAO.replyBoardArticle(board);
			} else if (BoardDB.equals("A")) {
				// 생성
				bbsMngDAO.replyBoardArticle_A(board);
			} else if (BoardDB.equals("B")) {
				bbsMngDAO.replyBoardArticle_B(board);
			} else if (BoardDB.equals("C")) {
				bbsMngDAO.replyBoardArticle_C(board);
			}else{
				bbsMngDAO.replyBoardArticle(board);
			}
			
		} else {
			// 답글이 아닌경우 Parnts = 0, replyLc는 = 0, sortOrdr = nttNo(Query에서 처리)
			board.setParnts("0");
			board.setReplyLc("0");
			board.setReplyAt("N");
			board.setNttId(nttIdgenService.getNextIntegerId());// 2011.09.22
			if (BoardDB == null) {				
				bbsMngDAO.insertBoardArticle(board);
			} else if (BoardDB.equals("A")) {
				bbsMngDAO.insertBoardArticle_A(board);
			} else if (BoardDB.equals("B")) {
				bbsMngDAO.insertBoardArticle_B(board);
			} else if (BoardDB.equals("C")) {
				bbsMngDAO.insertBoardArticle_C(board);
			}else{
				bbsMngDAO.insertBoardArticle(board);
			}
			
		}
	}

	/**
	 * 게시물 대하여 상세 내용을 조회 한다.
	 *
	 * @see egovframework.com.cop.bbs.brd.service.EgovBBSManageService#selectBoardArticle(egovframework.com.cop.bbs.brd.service.BoardVO)
	 */
	public BoardVO selectBoardArticle(BoardVO boardVO) throws Exception {
		
		String BoardDB = masterDAO.selectMasterLargeCode(boardVO);
		if (BoardDB == null) {
			if (boardVO.isPlusCount()) {
				int iniqireCo = bbsMngDAO.selectMaxInqireCo(boardVO);

				boardVO.setInqireCo(iniqireCo);
				bbsMngDAO.updateInqireCo(boardVO);
			}

			return bbsMngDAO.selectBoardArticle(boardVO);
		} else if (BoardDB.equals("A")) {
			if (boardVO.isPlusCount()) {
				int iniqireCo = bbsMngDAO.selectMaxInqireCo_A(boardVO);

				boardVO.setInqireCo(iniqireCo);
				bbsMngDAO.updateInqireCo_A(boardVO);
			}
			return bbsMngDAO.selectBoardArticle_A(boardVO);
		} else if(BoardDB.equals("B")){    
			if (boardVO.isPlusCount()) {
				int iniqireCo = bbsMngDAO.selectMaxInqireCo_B(boardVO);

				boardVO.setInqireCo(iniqireCo);
				bbsMngDAO.updateInqireCo_B(boardVO);
			}

			return bbsMngDAO.selectBoardArticle_B(boardVO);
		} else if(BoardDB.equals("C")){    
			if (boardVO.isPlusCount()) {
				int iniqireCo = bbsMngDAO.selectMaxInqireCo_C(boardVO);
				
				boardVO.setInqireCo(iniqireCo);
				bbsMngDAO.updateInqireCo_C(boardVO);
			}
			
			return bbsMngDAO.selectBoardArticle_C(boardVO);
	    }else{
	    	if (boardVO.isPlusCount()) {
				int iniqireCo = bbsMngDAO.selectMaxInqireCo(boardVO);

				boardVO.setInqireCo(iniqireCo);
				bbsMngDAO.updateInqireCo(boardVO);
			}

			return bbsMngDAO.selectBoardArticle(boardVO);
		}		
	}

	/**
	 * 조건에 맞는 게시물 목록을 조회 한다.
	 *
	 * @see egovframework.com.cop.bbs.brd.service.EgovBBSManageService#selectBoardArticles(egovframework.com.cop.bbs.brd.service.BoardVO)
	 */
	public Map<String, Object> selectBoardArticles(BoardVO boardVO, String attrbFlag) throws Exception {

		List<BoardVO> list = null;
		String BoardDB = masterDAO.selectMasterLargeCode(boardVO);
		if (BoardDB == null) {
			list = bbsMngDAO.selectBoardArticleList(boardVO);
		} else if (BoardDB.equals("A")) {
			list = bbsMngDAO.selectBoardArticleList_A(boardVO);
		} else if(BoardDB.equals("B")){    
	    	list = bbsMngDAO.selectBoardArticleList_B(boardVO);
		} else if(BoardDB.equals("C")){    
			list = bbsMngDAO.selectBoardArticleList_C(boardVO);
	    }else{
			list = bbsMngDAO.selectBoardArticleList(boardVO);
		}
		List<BoardVO> result = new ArrayList<BoardVO>();

		if ("BBSA01".equals(attrbFlag)) {
			// 유효게시판 임
			String today = EgovDateUtil.getToday();

			BoardVO vo;
			Iterator<BoardVO> iter = list.iterator();
			while (iter.hasNext()) {
				vo = (BoardVO) iter.next();

				if (!"".equals(vo.getNtceBgnde()) || !"".equals(vo.getNtceEndde())) {
					if (EgovDateUtil.getDaysDiff(today, vo.getNtceBgnde()) > 0 || EgovDateUtil.getDaysDiff(today, vo.getNtceEndde()) < 0) {
						// 시작일이 오늘날짜보다 크거나, 종료일이 오늘 날짜보다 작은 경우
						vo.setIsExpired("Y");
					}
				}
				result.add(vo);
			}
		} else {
			result = list;
		}


		int cnt = 0;
		if(BoardDB == null){
			cnt = bbsMngDAO.selectBoardArticleListCnt(boardVO);
		}else if(BoardDB.equals("A")){
			cnt = bbsMngDAO.selectBoardArticleListCnt_A(boardVO);
		}else if(BoardDB.equals("B")){
			cnt = bbsMngDAO.selectBoardArticleListCnt_B(boardVO);
		}else if(BoardDB.equals("C")){
			cnt = bbsMngDAO.selectBoardArticleListCnt_C(boardVO);
		}else{
			cnt = bbsMngDAO.selectBoardArticleListCnt(boardVO);
		}
		Map<String, Object> map = new HashMap<String, Object>();

		map.put("resultList", result);
		map.put("resultCnt", Integer.toString(cnt));

		return map;

	}

	/**
	 * 게시물 한 건의 내용을 수정 한다.
	 *
	 * @see egovframework.com.cop.bbs.brd.service.EgovBBSManageService#updateBoardArticle(egovframework.com.cop.bbs.brd.service.Board)
	 */
	public void updateBoardArticle(Board board) throws Exception {
		
		String BoardDB = masterDAO.selectMasterLargeCodeInBoard(board);
		
		if (BoardDB == null) {				
			bbsMngDAO.updateBoardArticle(board);
		} else if (BoardDB.equals("A")) {
			bbsMngDAO.updateBoardArticle_A(board);
		} else if (BoardDB.equals("B")) {
			bbsMngDAO.updateBoardArticle_B(board);
		} else if (BoardDB.equals("C")) {
			bbsMngDAO.updateBoardArticle_C(board);
		}else{
			bbsMngDAO.updateBoardArticle(board);
		}
	}

	/**
	 * 방명록 내용을 삭제 한다.
	 *
	 * @see egovframework.com.cop.bbs.brd.service.EgovBBSManageService#deleteGuestList(egovframework.com.cop.bbs.brd.service.BoardVO)
	 */
	public void deleteGuestList(BoardVO boardVO) throws Exception {
		bbsMngDAO.deleteGuestList(boardVO);
	}

	/**
	 * 방명록에 대한 목록을 조회 한다.
	 *
	 * @see egovframework.com.cop.bbs.brd.service.EgovBBSManageService#selectGuestList(egovframework.com.cop.bbs.brd.service.BoardVO)
	 */
	public Map<String, Object> selectGuestList(BoardVO boardVO) throws Exception {
		List<BoardVO> result = bbsMngDAO.selectGuestList(boardVO);
		int cnt = bbsMngDAO.selectGuestListCnt(boardVO);

		Map<String, Object> map = new HashMap<String, Object>();

		map.put("resultList", result);
		map.put("resultCnt", Integer.toString(cnt));

		return map;
	}

	/**
	 * 방명록에 대한 패스워드를 조회 한다.
	 *
	 * @param board
	 * @return
	 * @throws Exception
	 */
	public String getPasswordInf(Board board) throws Exception {
		return bbsMngDAO.getPasswordInf(board);
	}


	@Override
	public BoardVO selectBoardArticle_A(BoardVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bbsMngDAO.selectBoardArticle_A(vo);
	}

	@Override
	public String getPasswordInf_A(Board Board) throws Exception {
		return bbsMngDAO.getPasswordInf_A(Board);
	}

	@Override
	public int getPwdInf_B(BoardVO boardVO) throws Exception {
		return bbsMngDAO.getPwdInf_B(boardVO);
	}

	@Override
	public void moveBbsContent(BoardVO boardVO) throws Exception {
		bbsMngDAO.moveBbsContent(boardVO);
		bbsMngDAO.moveBbsContentComment(boardVO);
		
	}

	@Override
	public MileageVO selectMileage(String bbsGbn) throws Exception {
		
		return bbsMngDAO.selectMileage(bbsGbn);
	}

	@Override
	public void insertMileage(MileageVO mileageVO) throws Exception {
		for(int i=0;i<mileageVO.getMileageVO().size();i++){
			bbsMngDAO.insertMileage(mileageVO.getMileageVO().get(i));
		}
		
	}

	@Override
	public void updateMileage(MileageVO mileageVO) throws Exception {
		// TODO Auto-generated method stub
		for(int i=0;i<mileageVO.getMileageVO().size();i++){
			bbsMngDAO.updateMileage(mileageVO.getMileageVO().get(i));
		}
		
	}

	@Override
	public List<?> selectMileageList() throws Exception {
		// TODO Auto-generated method stub
		return bbsMngDAO.selectMileageList();
	}

	@Override
	public void updateUserMileage(MileageVO mileageVO) throws Exception {
		bbsMngDAO.updateUserMileage(mileageVO);
		
	}
	
	@Override
	public int selectUserMileage(MileageVO mileageVO) throws Exception {
		return bbsMngDAO.selectUserMileage(mileageVO);
		
	}

	@Override
	public List<?> selectUserMileageList(UserManageVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bbsMngDAO.selectUserMileageList(vo);
	}

	@Override
	public int selectUserMileageListCnt(UserManageVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bbsMngDAO.selectUserMileageListCnt(vo);
	}
	
	@Override
	public List<?> selectOrgnztGroup() throws Exception {
		// TODO Auto-generated method stub
		return bbsMngDAO.selectOrgnztGroup();
	}
	
	
	@Override
	public void copyBbsContent(Board board) throws Exception {
		if(!board.getAtchFileId().equals("") || board.getAtchFileId() != null){
			board.setOldFileId(board.getAtchFileId());
			board.setAtchFileId(idgenServicePortal.getNextStringId());
			bbsMngDAO.insertAtchFileId(board);
		}		
		board.setNttIdNew(nttIdgenService.getNextIntegerId());		
		bbsMngDAO.copyBbsContent(board);
	}
	
}
