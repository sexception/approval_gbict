package egovframework.com.cop.bbs.service;

import java.util.List;
import java.util.Map;

import egovframework.com.uss.umt.service.UserManageVO;
import egovframework.com.cop.bbs.service.MileageVO;


/**
 * 게시물 관리를 위한 서비스 인터페이스  클래스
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
 *
 * </pre>
 */
public interface EgovBBSManageService {

    /**
     * 게시물 한 건을 삭제 한다.
     *
     * @param Board
     * @throws Exception
     */
    public void deleteBoardArticle(Board Board) throws Exception;

    /**
     * 게시판에 게시물 또는 답변 게시물을 등록 한다.
     *
     * @param Board
     * @throws Exception
     */
    public void insertBoardArticle(Board Board) throws Exception;


    /**
     * 게시물 대하여 상세 내용을 조회 한다.
     *
     * @param boardVO
     * @return
     * @throws Exception
     */
    public BoardVO selectBoardArticle(BoardVO boardVO) throws Exception;

    /**
     * 조건에 맞는 게시물 목록을 조회 한다.
     *
     * @param boardVO
     * @return
     * @throws Exception
     */
    public Map<String, Object> selectBoardArticles(BoardVO boardVO, String attrbFlag) throws Exception;

    /**
     * 게시물 한 건의 내용을 수정 한다.
     *
     * @param Board
     * @throws Exception
     */
    public void updateBoardArticle(Board Board) throws Exception;

    /**
     * 방명록에 대한 목록을 조회 한다.
     *
     * @param boardVO
     * @return
     * @throws Exception
     */
    public Map<String, Object> selectGuestList(BoardVO boardVO) throws Exception;

    /**
     * 방명록 내용을 삭제 한다.
     *
     * @param boardVO
     * @throws Exception
     */
    public void deleteGuestList(BoardVO boardVO) throws Exception;

    /**
     * 방명록에 대한 패스워드를 조회 한다.
     *
     * @param Board
     * @return
     * @throws Exception
     */
    public String getPasswordInf(Board Board) throws Exception;

    /**
      * @Method Name : selectBoardArticle_A
      * @작성일 : 2016. 6. 9.
      * @변경이력 :
      * @Method 설명 : 게시물 조회
      * @param vo
      * @return
      * @throws Exception
      */
	public BoardVO selectBoardArticle_A(BoardVO vo) throws Exception;

	/**
     * 방명록에 대한 패스워드를 조회 한다.
     *
     * @param Board
     * @return
     * @throws Exception
     */
	 public String getPasswordInf_A(Board Board) throws Exception;


	 /**
     * 센터에게 바란다 게시판의 패스워드를 조회 한다.
     *
     * @param Board
     * @return
     * @throws Exception
     */
	public int getPwdInf_B(BoardVO boardVO) throws Exception;

	/**
	 * 게시판글 이동
	 * @param boardVO
	 * @throws Exception
	 */
	public void moveBbsContent(BoardVO boardVO) throws Exception;

	/**
	 * 정의된 마일리지를 조회한다.
	 * @param bbsGbn
	 * @param mileageGbn
	 * @return
	 * @throws Exception
	 */
	public MileageVO selectMileage(String bbsGbn) throws Exception;


	/**
	 * 사용자의 마일리지를 적립한다
	 * @param userId
	 * @param mileage
	 * @throws Exception
	 */
	public void updateUserMileage(MileageVO mileageVO) throws Exception;
	
	
	/**
	 * 게시판글 복사
	 * @param boardVO
	 * @throws Exception
	 */
	public void copyBbsContent(Board board) throws Exception;


	public void insertMileage(MileageVO mileageVO)throws Exception;

	public void updateMileage(MileageVO mileageVO)throws Exception;

	public List<?> selectMileageList()throws Exception;

	public int selectUserMileage(MileageVO mileageVO) throws Exception;

	public List<?> selectUserMileageList(UserManageVO vo) throws Exception;

	public int selectUserMileageListCnt(UserManageVO vo) throws Exception;

	public List<?> selectOrgnztGroup() throws Exception;

}
