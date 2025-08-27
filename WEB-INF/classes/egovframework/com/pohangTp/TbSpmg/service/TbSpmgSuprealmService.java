package egovframework.com.pohangTp.TbSpmg.service;

import java.math.BigDecimal;
import java.util.List;

/**
* @FileName : TbSpmgSuprealmService.java
* @Project : gbict
* @최초작성일 : 20160819
* @작성자 : 채종욱"
* @변경이력 :
* @프로그램 설명: 지원 유형을 관리하기 위한 Service interface
*/
public interface TbSpmgSuprealmService {
	
	/**
	 * @Method Name : insertTbSpmgSuprealm_S
	 * @작성자 : 채종욱
	 * @작성일 : 20160819
	 * @변경이력 :
	 * @Method 설명 : 
	 * @param 
	 * @return void
	 * @throws Exception
	 */
	void insertTbSpmgSuprealm_S(TbSpmgSuprealmVO vo) throws Exception;	
	
	/**
	 * @Method Name : selectTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160819
	 * @변경이력 :
	 * @Method 설명 : 
	 * @param 
	 * @return 
	 * @throws Exception
	 */
	List<?> selectTbSpmgSuprealm_s(BigDecimal bsnsPblanc) throws Exception;	
	
	/**
	 * @Method Name : updateTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 
	 * @param 
	 * @return void형
	 * @throws Exception
	 */
	void updateTbSpmgSuprealm_s(TbSpmgSuprealmVO vo) throws Exception;	
	
	/**
	 * @Method Name : deleteTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 
	 * @param 
	 * @return void형
	 * @throws Exception
	 */
	void deleteTbSpmgSuprealm_s(TbSpmgSuprealmVO vo) throws Exception;
	
	/**
	  * @Method Name : deleteTbSpmgSuprealm_all
	  * @작성자 : "JeonHanSeok"
	  * @작성일 : 2016. 9. 19.
	  * @변경이력 : 
	  * @Method 설명 : 지원사업관리 의 지원유형 삭제
	  * @param vo
	  * @throws Exception
	  */
	void deleteTbSpmgSuprealm_all(BigDecimal vo) throws Exception;
	
	/**
	 * @Method Name : selectTbSpmgSuprealm_option
	 * @작성자 : 채종욱
	 * @작성일 : 20160823
	 * @변경이력 :
	 * @Method 설명 : 지원유형을 select-option에 넣기 위해 불러오는 부분
	 * @param 
	 * @return 
	 * @throws Exception
	 */
	List<?> selectTbSpmgSuprealm_option(BigDecimal bsnsPblanc) throws Exception;	

}
