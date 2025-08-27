package egovframework.com.pohangTp.TbSpmg.service;

import java.math.BigDecimal;
import java.util.List;

/**
* @FileName : bsnsplancService.java
* @Project : gbict
* @최초작성일 : 20160811
* @작성자 : 채종욱"
* @변경이력 :
* @프로그램 설명: 공고 관리를 관리하기 위한 Service interface
*/
/**
  * @FileName : BsnspblancService.java
  * @Project : gbict
  * @Date : 2016. 10. 10. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 :
  */
public interface BsnspblancService {
	
	/**
	 * @Method Name : insertBsnspblanc
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 지원사업 공고관리 insert
	 * @param 등록할 정보가 담긴 bsnspblancVO
	 * @return void
	 * @throws Exception
	 */
    BigDecimal insertBsnspblanc(BsnspblancVO vo) throws Exception;    
    
    /**
	 * @Method Name : selectBsnspblanc_progres
	 * @작성자 : 전한석
	 * @작성일 : 20160907
	 * @변경이력 :
	 * @Method 설명 : 목록을 조회한다
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return 조회한 List
	 * @throws Exception
	 */    
    List<?> selectBsnspblanc_complt(BsnspblancDefaultVO vo) throws Exception;
    
    /**
	 * @Method Name : selectBsnspblanc_progres_cnt
	 * @작성자 : 전한석
	 * @작성일 : 20160907
	 * @변경이력 :
	 * @Method 설명 : 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return selectBsnspblanc_progres_cnt 총 갯수
	 * @throws Exception
	 */    
    int selectBsnspblanc_complt_cnt(BsnspblancDefaultVO vo) throws Exception;    
    
    /**
   	 * @Method Name : selectBsnspblanc_progres
   	 * @작성자 : 전한석
   	 * @작성일 : 20160907
   	 * @변경이력 :
   	 * @Method 설명 : 목록을 조회한다
   	 * @param searchVO - 조회할 정보가 담긴 VO
   	 * @return 조회한 List
   	 * @throws Exception
   	 */    
       List<?> selectBsnspblanc_progres(BsnspblancDefaultVO vo) throws Exception;
       
       /**
   	 * @Method Name : selectBsnspblanc_progres_cnt
   	 * @작성자 : 전한석
   	 * @작성일 : 20160907
   	 * @변경이력 :
   	 * @Method 설명 : 총 갯수를 조회한다.
   	 * @param searchVO - 조회할 정보가 담긴 VO
   	 * @return selectBsnspblanc_progres_cnt 총 갯수
   	 * @throws Exception
   	 */    
       int selectBsnspblanc_progres_cnt(BsnspblancDefaultVO vo) throws Exception;    
    
    /**
   	 * @Method Name : selectBsnspblanc_s
   	 * @작성자 : 채종욱
   	 * @작성일 : 20160811
   	 * @변경이력 :
   	 * @Method 설명 : 목록을 조회한다
   	 * @param searchVO - 조회할 정보가 담긴 VO
   	 * @return 조회한 List
   	 * @throws Exception
   	 */    
       List<?> selectBsnspblanc_S(BsnspblancDefaultVO vo) throws Exception;
       
       /**
   	 * @Method Name : selectBsnspblanc_cnt
   	 * @작성자 : 채종욱
   	 * @작성일 : 20160811
   	 * @변경이력 :
   	 * @Method 설명 : 총 갯수를 조회한다.
   	 * @param searchVO - 조회할 정보가 담긴 VO
   	 * @return tb_spmgbsnspblanc 총 갯수
   	 * @throws Exception
   	 */    
       int selectBsnspblanc_cnt(BsnspblancDefaultVO vo) throws Exception;    
    
    /**
	 * @Method Name : selectBsnspblanc_Detail
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : bsnspblancVO를 조회한다
	 * @param 조회할 정보가 담긴 TbSpmgbsnspblancVO
	 * @return 조회한 bsnspblancVO
	 * @throws Exception
	 */
    BsnspblancVO selectBsnspblanc_Detail(BsnspblancVO vo) throws Exception;
    
    /**
	 * @Method Name : selectBsnspblancListTotCnt
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgbsnspblanc 총 갯수
	 * @throws Exception
	 */    
    int selectBsnspblanc_totalCnt() throws Exception;
    //int selectBsnspblanc_totalCnt(bsnspblancDefaultVO vo) throws Exception;    
    
    /**
	 * @Method Name : ModifyBsnspblanc_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 지원사업 공고관리 update
	 * @param 등록할 정보가 담긴 bsnspblancVO
	 * @return void형
	 * @throws Exception
	 */
    void updateBsnspblanc_S(BsnspblancVO vo) throws Exception;
    
    /**
      * @Method Name : updateBsnspblanc_Apply
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 9. 8.
      * @변경이력 : 
      * @Method 설명 : 사업완료처리
      * @param vo
      * @throws Exception
      */
    void updateBsnspblanc_Apply(BsnspblancVO vo) throws Exception;
    
    /**
	 * @Method Name : deleteBsnspblanc_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 지원사업 공고관리 delete
	 * @param 저장할 정보가 담긴 bsnspblancVO
	 * @return void형
	 * @throws Exception
	 */
    void deleteBsnspblanc_S(BsnspblancVO vo) throws Exception;
 
    /**
      * @Method Name : selectBsnspblanc_checkAuth
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 10. 10.
      * @변경이력 : 
      * @Method 설명 : 지원사업공고의 게시물에 대한 권한 조회
      * @param vo
      * @return
      * @throws Exception
      */
    int selectBsnspblanc_checkAuth(BsnspblancVO vo) throws Exception;

    /**
      * @Method Name : selectIsTask
      * @작성자 : "JeonHanSeok"
      * @작성일 : 2016. 11. 1.
      * @변경이력 : 
      * @Method 설명 : 지원서업 -과제 신청 여부
      * @param vo
      * @return
      * @throws Exception
      */
    int selectIsTask(BsnspblancVO vo)throws Exception;
    
    void insertBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) throws Exception;
    
    void updateBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) throws Exception;
    
    void deleteBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) throws Exception;
    
    List<?> selectBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) throws Exception;
    
    List<?> selectBsnsProgressCmtGroupBy() throws Exception;
        
}
