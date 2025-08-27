package egovframework.com.sppartners.efd.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DocFormParamVO;
import egovframework.com.sppartners.efd.service.DocFormSanctnLnVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 문서양식관리를 처리하는 ServiceImpl Class 구현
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
@Service("configService")
public class ConfigServiceImpl extends EgovAbstractServiceImpl implements ConfigService {
	
	@Resource(name = "ConfigDao")
	private ConfigDao dao;
	
	/** EgovIdGnrService */
	@Resource(name = "docFormIdGnrService")
	private EgovIdGnrService docFormIdGnrService;
	
	/** EgovIdGnrService */
	@Resource(name = "docFormParamIdGnrService")
	private EgovIdGnrService docFormParamIdGnrService;
	
	/**
	 * 문서양식 목록을 조회한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return List
	 * @throws Exception
	 */
	@Override
	public List<?> selectDocFormList(DocFormVO docFormVO) throws Exception {
		return dao.selectDocFormList(docFormVO);
	}
	
	/**
	 * 문서양식과 문서양식변수를 등록한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	@Override
	public void insertDocForm(DocFormVO docFormVO) throws Exception {
		String docFormId = docFormIdGnrService.getNextStringId();
		docFormVO.setDocFormId(docFormId);
		dao.insertDocForm(docFormVO);
		
		for( DocFormParamVO docFormParamVO : docFormVO.getDocFormParamList() ) {
			String docFormParamId = docFormParamIdGnrService.getNextStringId();
			docFormParamVO.setDocFormId(docFormId);
			docFormParamVO.setDocFormParamId(docFormParamId);
			dao.insertDocFormParam(docFormParamVO);
		}
		
		/*for( DocFormSanctnLn docFormSanctnLn : docFormVO.getDocFormsanctnLnList() ) {
			docFormSanctnLn.setDocFormId(docFormId);
			dao.insertDocFormSanctnLn(docFormSanctnLn);
		}*/
	}
	
	/**
	 * 문서양식과 문서양식변수를 수정한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	@Override
	public void updateDocForm(DocFormVO docFormVO) throws Exception {
		dao.updateDocForm(docFormVO);
		
		dao.deleteDocFormParam(docFormVO);
		for( DocFormParamVO docFormParamVO : docFormVO.getDocFormParamList() ) {
			String docFormParamId = docFormParamIdGnrService.getNextStringId();
			docFormParamVO.setDocFormId(docFormVO.getDocFormId());
			docFormParamVO.setDocFormParamId(docFormParamId);
			dao.insertDocFormParam(docFormParamVO);
		}
		
		/*dao.deleteDocFormSanctnLn(docFormVO);
		for( DocFormSanctnLn docFormSanctnLn : docFormVO.getDocFormsanctnLnList() ) {
			docFormSanctnLn.setDocFormId(docFormVO.getDocFormId());
			dao.insertDocFormSanctnLn(docFormSanctnLn);
		}*/
	}
	
	/**
	 * 문서양식를 상세조회 한다.
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	@Override
	public DocFormVO selectDocForm(DocFormVO docFormVO) throws Exception {
		return dao.selectDocForm(docFormVO);
	}

	/**
	 * 문서양식 목록 총 갯수를 조회한다.
	 * @param docFormVO - 문서양식 정보가 담긴 객체
	 * @return int - 문서양식 토탈 카운트 수
	 * @throws Exception
	 */
	@Override
	public int selectDocFormTotCnt(DocFormVO docFormVO) throws Exception {
		// TODO Auto-generated method stub
		return dao.selectDocFormTotCnt(docFormVO);
	}
	
	/**
	 * 문서양식에 대한 문서양식변수 목록을 조회한다.
	 * @param docFormVO 문서양식ID
	 * @return List
	 * @throws Exception
	 */
	@Override
	public List<?> selectDocFormParamList(DocFormVO docFormVO) throws Exception {
		return dao.selectDocFormParamList(docFormVO);
	}
	
	/**
	 * 본인의 대결자 지정 정보를 가져온다.
	 * @param sanctnAgent
	 * @return
	 * @throws Exception
	 */
	public SanctnAgent selectSanctnAgent(SanctnAgent sanctnAgent) throws Exception {
		return dao.selectSanctnAgent(sanctnAgent);
	}
	
	/**
	 * 본인의 대결자 시작/종료 한다.
	 * @param sanctnAgent
	 * @throws Exception
	 */
	public void updateSanctnAgent(SanctnAgent sanctnAgent) throws Exception {
		dao.updateSanctnAgent(sanctnAgent);
	}
	
	/**
	 * 문서양식결재선 정보를 조회한다.
	 * @param docFormVO
	 * @return
	 * @throws Exception
	 */
	public List<DocFormSanctnLnVO> selectDocFormSanctnLnList(DocFormVO docFormVO) throws Exception {
		return dao.selectDocFormSanctnLnList(docFormVO);
	}
	
	/**
	 * 특정 양식 문서를 조회한다.(상위 1)
	 * @param DocFormVO 문서양식 정보가 담긴 객체
	 * @return DocFormVO 문서양식 정보가 담긴 객체
	 * @throws Exception
	 */
	public DocFormVO selectDocFormOne(DocFormVO docFormVO) throws Exception {
		return dao.selectDocFormOne(docFormVO);
	}
}
