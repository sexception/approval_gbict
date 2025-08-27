package egovframework.com.sppartners.efd.service.impl;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.sppartners.efd.service.CertificateVO;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.OdRequestVO;
import egovframework.com.sppartners.efd.service.ReceiveService;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;
import egovframework.com.sppartners.efd.service.Vcatnuse;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 전자결재 접수함 처리에 대한 ServiceImpl Class 구현
 * 
 * @author 임종호
 * @since 2016. 9. 22.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 22.  임종호         최초 생성
 *
 * </pre>
 */
@Service("receiveService")
public class ReceiveServiceImpl extends EgovAbstractServiceImpl implements ReceiveService {
	
	@Resource(name = "ReceiveDao")
	private ReceiveDao dao;
	
	/** 품의정보 키 생성 */
	@Resource(name = "cnsulIdGnrService")
	private EgovIdGnrService cnsulIdGnrService;
	
	/** 공문접수신청 키 생성 */
	@Resource(name = "odrIdGnrService")
	private EgovIdGnrService odrIdGnrService;
	
	/** 증명서발급신청 키 생성 */
	@Resource(name = "cfcIdGnrService")
	private EgovIdGnrService cfcIdGnrService;
	
	/**
	 * 접수대기문서 목록을 조회한다.(자신이 수신자이면서 완료된 문서)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	public List<CnsulVO> selectWaitingList(CnsulVO cnsulVO) throws Exception {
		return dao.selectWaitingList(cnsulVO);
	}
	
	/**
	 * 접수대기문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectWaitingTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectWaitingTotCnt(cnsulVO);
	}
	
	/**
	 * 접수된 문서의 수신문서 정보를 조회한다.
	 * 수신문서의 접수된 문서 정보를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public List<CnsulVO> selectReceiveCnsul(CnsulVO cnsulVO) throws Exception {
		// TODO Auto-generated method stub
		return dao.selectReceiveCnsul(cnsulVO);
	}
	
	/**
	 * 공문접수신청 정보를 등록한다.
	 * @param odRequestVO
	 * @throws Exception
	 */
	public void insertOdRequest(OdRequestVO odRequestVO) throws Exception {
		if( odRequestVO.getOdrId() == null || odRequestVO.getOdrId().equals("") ) {
			String odrId = odrIdGnrService.getNextStringId();
			odRequestVO.setOdrId(odrId);
		}
		dao.insertOdRequest(odRequestVO);
	}
	
	/**
	 * 공문접수신청 정보를 삭제한다.
	 * @param odRequestVO
	 * @throws Exception
	 */
	public void deleteOdRequest(OdRequestVO odRequestVO) throws Exception {
		dao.deleteOdRequest(odRequestVO);
	}
	
	/**
	 * 공문접수신청 정보 목록을 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	public List<OdRequestVO> selectOdRequestList(OdRequestVO odRequestVO) throws Exception {
		return dao.selectOdRequestList(odRequestVO);
	}
	
	/**
	 * 공문접수신청 정보 총 개수를 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectOdRequestTotCnt(OdRequestVO odRequestVO) throws Exception {
		return dao.selectOdRequestTotCnt(odRequestVO);
	}
	
	/**
	 * 공문접수신청 정보를 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	public OdRequestVO selectOdRequest(OdRequestVO odRequestVO) throws Exception {
		return dao.selectOdRequest(odRequestVO);
	}
	
	/**
	 * 특정 양식에 대한 모든 문서 목록을 조회한다.(외부강의신고서, 출장복명서)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	public List<CnsulVO> selectCnsulDocFormList(CnsulVO cnsulVO) throws Exception {
		return dao.selectCnsulDocFormList(cnsulVO);
	}
	
	/**
	 * 특정 양식에 대한 모든 문서 목록 총 갯수를 조회한다.(외부강의신고서)
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectCnsulDocFormTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectCnsulDocFormTotCnt(cnsulVO);
	}
	
	/**
	 * 증명서발급신청 정보를 등록한다.
	 * @param certificateVO
	 * @throws Exception
	 */
	public void insertCertificate(CertificateVO certificateVO) throws Exception {
		if( certificateVO.getCfcId() == null || certificateVO.getCfcId().equals("") ) {
			String cfcId = cfcIdGnrService.getNextStringId();
			certificateVO.setCfcId(cfcId);
		}
		dao.insertCertificate(certificateVO);
	}
	
	/**
	 * 증명서발급신청 정보를 삭제한다.
	 * @param certificateVO
	 * @throws Exception
	 */
	public void deleteCertificate(CertificateVO certificateVO) throws Exception {
		dao.deleteCertificate(certificateVO);
	}
	
	/**
	 * 증명서발급신청 정보 목록을 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	public List<CertificateVO> selectCertificateList(CertificateVO certificateVO) throws Exception {
		return dao.selectCertificateList(certificateVO);
	}
	
	/**
	 * 증명서발급신청 정보 총 개수를 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectCertificateTotCnt(CertificateVO certificateVO) throws Exception {
		return dao.selectCertificateTotCnt(certificateVO);
	}
	
	/**
	 * 증명서발급신청 정보를 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	public CertificateVO selectCertificate(CertificateVO certificateVO) throws Exception {
		return dao.selectCertificate(certificateVO);
	}
}
