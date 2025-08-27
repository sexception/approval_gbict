package egovframework.com.sppartners.efd.service.impl;

import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.efd.service.CertificateVO;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.DocFormVO;
import egovframework.com.sppartners.efd.service.OdRequest;
import egovframework.com.sppartners.efd.service.OdRequestVO;
import egovframework.com.sppartners.efd.service.SanctnAgent;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;

/**
 * 전자결재 수신함 처리에 대한 Dao Class 구현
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
@Repository("ReceiveDao")
public class ReceiveDao extends EgovComAbstractDAO{
	
	/**
	 * 접수대기문서 목록을 조회한다.(자신이 수신자이면서 완료된 문서)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectWaitingList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("ReceiveDAO.selectWaitingList", cnsulVO);
	}
	
	/**
	 * 접수대기문서 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectWaitingTotCnt(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("ReceiveDAO.selectWaitingTotCnt", cnsulVO);
	}
	
	/**
	 * 접수 기안 요청시 해당문서의 수신자의 접수완료 수정한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void updateReceiveHist(CnsulVO cnsulVO) throws Exception {
		update("ReceiveDAO.updateReceiveHist", cnsulVO);
	}
	
	/**
	 * 수신 문서 상태를 상신진행(수신) : 06 으로 변경한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void updateReceiveCnsul(CnsulVO cnsulVO) throws Exception {
		update("ReceiveDAO.updateReceiveCnsul", cnsulVO);
	}
	
	/**
	 * 접수문서가 완료되면 수신문서를 결재완료 상태로 변경한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public void updateReceiveComplete(CnsulVO cnsulVO) throws Exception {
		update("ReceiveDAO.updateReceiveComplete", cnsulVO);
		update("ReceiveDAO.updateReceiveCompleteHist", cnsulVO);
	}
	
	/**
	 * 접수된 문서의 수신문서 정보를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectReceiveCnsul(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("ReceiveDAO.selectReceiveCnsul", cnsulVO);
	}
	
	/**
	 * 공문접수신청 정보를 등록한다.
	 * @param odRequestVO
	 * @throws Exception
	 */
	public void insertOdRequest(OdRequestVO odRequestVO) throws Exception {
		update("ReceiveDAO.insertOdRequest", odRequestVO);
	}
	
	/**
	 * 공문접수신청 정보를 삭제한다.
	 * @param odRequestVO
	 * @throws Exception
	 */
	public void deleteOdRequest(OdRequestVO odRequestVO) throws Exception {
		delete("ReceiveDAO.deleteOdRequest", odRequestVO);
	}
	
	/**
	 * 공문접수신청 정보 목록을 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<OdRequestVO> selectOdRequestList(OdRequestVO odRequestVO) throws Exception {
		return (List<OdRequestVO>) list("ReceiveDAO.selectOdRequestList", odRequestVO);
	}
	
	/**
	 * 공문접수신청 정보 총 개수를 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectOdRequestTotCnt(OdRequestVO odRequestVO) throws Exception {
		return (Integer) select("ReceiveDAO.selectOdRequestTotCnt", odRequestVO);
	}
	
	/**
	 * 공문접수신청 정보를 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	public OdRequestVO selectOdRequest(OdRequestVO odRequestVO) throws Exception {
		return (OdRequestVO) select("ReceiveDAO.selectOdRequest", odRequestVO);
	}
	
	/**
	 * 특정 양식에 대한 모든 문서 목록을 조회한다.(외부강의신고서)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CnsulVO> selectCnsulDocFormList(CnsulVO cnsulVO) throws Exception {
		return (List<CnsulVO>) list("ReceiveDAO.selectCnsulDocFormList", cnsulVO);
	}
	
	/**
	 * 특정 양식에 대한 모든 문서 목록 총 갯수를 조회한다.(외부강의신고서)
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectCnsulDocFormTotCnt(CnsulVO cnsulVO) throws Exception {
		return (Integer) select("ReceiveDAO.selectCnsulDocFormTotCnt", cnsulVO);
	}
	
	/**
	 * 증명서발급신청 정보를 등록한다.
	 * @param certificateVO
	 * @throws Exception
	 */
	public void insertCertificate(CertificateVO certificateVO) throws Exception {
		update("ReceiveDAO.insertCertificate", certificateVO);
	}
	
	/**
	 * 증명서발급신청 정보를 삭제한다.
	 * @param certificateVO
	 * @throws Exception
	 */
	public void deleteCertificate(CertificateVO certificateVO) throws Exception {
		delete("ReceiveDAO.deleteCertificate", certificateVO);
	}
	
	/**
	 * 증명서발급신청 정보 목록을 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CertificateVO> selectCertificateList(CertificateVO certificateVO) throws Exception {
		return (List<CertificateVO>) list("ReceiveDAO.selectCertificateList", certificateVO);
	}
	
	/**
	 * 증명서발급신청 정보 총 개수를 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectCertificateTotCnt(CertificateVO certificateVO) throws Exception {
		return (Integer) select("ReceiveDAO.selectCertificateTotCnt", certificateVO);
	}
	
	/**
	 * 증명서발급신청 정보를 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	public CertificateVO selectCertificate(CertificateVO certificateVO) throws Exception {
		return (CertificateVO) select("ReceiveDAO.selectCertificate", certificateVO);
	}
}
