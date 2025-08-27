package egovframework.com.sppartners.efd.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.efd.service.DocFormParamVO;
import egovframework.com.sppartners.efd.service.DocFormSanctnLn;
import egovframework.com.sppartners.efd.service.DocFormSanctnLnVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.SanctnAgent;

/**
 * 문서양식관리를 처리하는 Dao Class 구현
 * 
 * @author 임종호
 * @since 2016. 7. 5.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 5.  임종호         최초 생성
 *
 * </pre>
 */
@Repository("ConfigDao")
public class ConfigDao extends EgovComAbstractDAO{
	/**
	 * 문서양식 목록을 조회한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return List
	 * @throws Exception
	 */
	public List<?> selectDocFormList(DocFormVO docFormVO) throws Exception {
		return list("ConfigDAO.selectDocFormList", docFormVO);
	}
	
	/**
	 * 문서양식를 상세조회 한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public DocFormVO selectDocForm(DocFormVO docFormVO) throws Exception {
		return (DocFormVO) select("ConfigDAO.selectDocForm", docFormVO);
	}
	
	/**
	 * 문서양식을 등록한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertDocForm(DocFormVO docFormVO) throws Exception {
		insert("ConfigDAO.insertDocForm", docFormVO);
	}
	
	/**
	 * 문서양식을 수정한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDocForm(DocFormVO docFormVO) throws Exception {
		update("ConfigDAO.updateDocForm", docFormVO);
	}
	
	/**
	 * 문서양식 목록 총 갯수를 조회한다.
	 * @param docFormVO - 문서양식 정보가 담긴 객체
	 * @return int - 문서양식 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectDocFormTotCnt(DocFormVO docFormVO) throws Exception {
		return (Integer) select("ConfigDAO.selectDocFormTotCnt", docFormVO);
	}
	
	/**
	 * 문서양식에 대한 문서양식변수 목록을 조회한다.
	 * @param docFormVO 문서양식ID
	 * @return List
	 * @throws Exception
	 */
	public List<?> selectDocFormParamList(DocFormVO docFormVO) throws Exception {
		return list("ConfigDAO.selectDocFormParamList", docFormVO);
	}
	
	/**
	 * 문서양식에 대한 문서양식변수를 등록한다.
	 * @param docFormParamVO 문서양식변수 정보가 담긴 객체
	 * @throws Exception
	 */
	public void insertDocFormParam(DocFormParamVO docFormParamVO) throws Exception {
		insert("ConfigDAO.insertDocFormParam", docFormParamVO);
	}
	
	/**
	 * 문서양식에 대한 문서양식변수를 삭제한다.
	 * @param docFormParamVO 문서양식변수 정보가 담긴 객체
	 * @throws Exception
	 */
	public void deleteDocFormParam(DocFormVO docFormVO) throws Exception {
		delete("ConfigDAO.deleteDocFormParam", docFormVO);
	}
	
	/**
	 * 본인의 대결자 지정 정보를 가져온다.
	 * @param sanctnAgent
	 * @return
	 * @throws Exception
	 */
	public SanctnAgent selectSanctnAgent(SanctnAgent sanctnAgent) throws Exception {
		return (SanctnAgent) select("ConfigDAO.selectSanctnAgent", sanctnAgent);
	}
	
	/**
	 * 본인의 대결자 시작/종료 한다.
	 * @param sanctnAgent
	 * @throws Exception
	 */
	public void updateSanctnAgent(SanctnAgent sanctnAgent) throws Exception {
		update("ConfigDAO.updateSanctnAgent", sanctnAgent);
	}
	
	/**
	 * 문서양식결재선 정보를 등록한다.
	 * @param docFormSanctnLn
	 * @throws Exception
	 */
	public void insertDocFormSanctnLn(DocFormSanctnLn docFormSanctnLn) throws Exception {
		insert("ConfigDAO.insertDocFormSanctnLn", docFormSanctnLn);
	}
	
	/**
	 * 문서양식결재선 정보를 삭제한다.
	 * @param docFormVO
	 * @throws Exception
	 */
	public void deleteDocFormSanctnLn(DocFormVO docFormVO) throws Exception {
		delete("ConfigDAO.deleteDocFormSanctnLn", docFormVO);
	}
	
	/**
	 * 문서양식결재선 정보를 조회한다.
	 * @param docFormVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<DocFormSanctnLnVO> selectDocFormSanctnLnList(DocFormVO docFormVO) throws Exception {
		return (List<DocFormSanctnLnVO>) list("ConfigDAO.selectDocFormSanctnLnList", docFormVO);
	}
	
	/**
	 * 특정 양식 문서를 조회한다.(상위 1)
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public DocFormVO selectDocFormOne(DocFormVO docFormVO) throws Exception {
		return (DocFormVO) select("ConfigDAO.selectDocFormOne", docFormVO);
	}
}
