package egovframework.com.sppartners.efd.service;

import java.util.List;
import java.util.Map;

import egovframework.com.cmm.service.FileVO;
import egovframework.com.dam.per.service.KnoPersonalVO;

/**
 * 전자결재 접수함 처리에 대한 Service Class
 * @author 임종호
 * @since 2016. 9. 22.
 * @version 1.0
 * @see
 * 
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 *   2016.9.22.  임종호          최초 생성
 *
 * </pre>
 */
public interface ReceiveService {
	
	/**
	 * 접수대기정보 목록을 조회한다.(자신이 수신자이면서 완료된 문서)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	public List<CnsulVO> selectWaitingList(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 접수대기정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectWaitingTotCnt(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 접수된 문서의 수신문서 정보를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectReceiveCnsul(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 공문접수신청 정보를 등록한다.
	 * @param odRequestVO
	 * @throws Exception
	 */
	public void insertOdRequest(OdRequestVO odRequestVO) throws Exception;
	
	/**
	 * 공문접수신청 정보를 삭제한다.
	 * @param odRequestVO
	 * @throws Exception
	 */
	public void deleteOdRequest(OdRequestVO odRequestVO) throws Exception;
	
	/**
	 * 공문접수신청 정보 목록을 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	public List<OdRequestVO> selectOdRequestList(OdRequestVO odRequestVO) throws Exception;
	
	/**
	 * 공문접수신청 정보 총 개수를 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectOdRequestTotCnt(OdRequestVO odRequestVO) throws Exception;
	
	/**
	 * 공문접수신청 정보를 조회한다.
	 * @param odRequestVO
	 * @return
	 * @throws Exception
	 */
	public OdRequestVO selectOdRequest(OdRequestVO odRequestVO) throws Exception;
	
	/**
	 * 특정 양식에 대한 모든 문서 목록을 조회한다.(외부강의신고서)
	 * @param cnsulVO 품의정보가 담긴 객체 loginVO.uniqId : 접속자 uniqId
	 * @throws Exception
	 */
	public List<CnsulVO> selectCnsulDocFormList(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 특정 양식에 대한 모든 문서 목록 총 갯수를 조회한다.(외부강의신고서)
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectCnsulDocFormTotCnt(CnsulVO cnsulVO) throws Exception;
	
	/**
	 * 증명서발급신청 정보를 등록한다.
	 * @param certificateVO
	 * @throws Exception
	 */
	public void insertCertificate(CertificateVO certificateVO) throws Exception;
	
	/**
	 * 증명서발급신청 정보를 삭제한다.
	 * @param certificateVO
	 * @throws Exception
	 */
	public void deleteCertificate(CertificateVO certificateVO) throws Exception;
	
	/**
	 * 증명서발급신청 정보 목록을 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	public List<CertificateVO> selectCertificateList(CertificateVO certificateVO) throws Exception;
	
	/**
	 * 증명서발급신청 정보 총 개수를 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectCertificateTotCnt(CertificateVO certificateVO) throws Exception;
	
	/**
	 * 증명서발급신청 정보를 조회한다.
	 * @param certificateVO
	 * @return
	 * @throws Exception
	 */
	public CertificateVO selectCertificate(CertificateVO certificateVO) throws Exception;
}
