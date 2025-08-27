package egovframework.com.sppartners.efd.service;

import java.util.List;

import egovframework.com.dam.per.service.KnoPersonalVO;

/**
 * 문서양식을 처리하는 Service Class
 * @author 임종호
 * @since 2016. 7. 5.
 * @version 1.0
 * @see
 * 
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2016.07.05  임종호          최초 생성
 *
 * </pre>
 */
public interface ConfigService {
	
	/**
	 * 문서양식 목록을 조회한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return List
	 * @throws Exception
	 */
	public List<?> selectDocFormList(DocFormVO docFormVO) throws Exception;
	
	/**
	 * 문서양식과 문서양식변수를 등록한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertDocForm(DocFormVO docFormVO) throws Exception;
	
	/**
	 * 문서양식과 문서양식변수를 수정한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDocForm(DocFormVO docFormVO) throws Exception;
	
	/**
	 * 문서양식를 상세조회 한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public DocFormVO selectDocForm(DocFormVO docFormVO) throws Exception;
	
	/**
	 * 문서양식 목록 총 갯수를 조회한다.
	 * @param docFormVO - 문서양식 정보가 담긴 객체
	 * @return int - 문서양식 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectDocFormTotCnt(DocFormVO docFormVO) throws Exception;
	
	/**
	 * 문서양식에 대한 문서양식변수 목록을 조회한다.
	 * @param docFormVO 문서양식ID
	 * @return List
	 * @throws Exception
	 */
	public List<?> selectDocFormParamList(DocFormVO docFormVO) throws Exception;
	
	/**
	 * 본인의 대결자 지정 정보를 가져온다.
	 * @param sanctnAgent
	 * @return
	 * @throws Exception
	 */
	public SanctnAgent selectSanctnAgent(SanctnAgent sanctnAgent) throws Exception;
	
	/**
	 * 본인의 대결자 시작/종료 한다.
	 * @param sanctnAgent
	 * @throws Exception
	 */
	public void updateSanctnAgent(SanctnAgent sanctnAgent) throws Exception;
	
	/**
	 * 문서양식결재선 정보를 조회한다.
	 * @param docFormVO
	 * @return
	 * @throws Exception
	 */
	public List<DocFormSanctnLnVO> selectDocFormSanctnLnList(DocFormVO docFormVO) throws Exception;
	
	/**
	 * 특정 양식 문서를 조회한다.(상위 1)
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public DocFormVO selectDocFormOne(DocFormVO docFormVO) throws Exception;
}
