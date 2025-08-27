package egovframework.com.sppartners.efd.service.impl;

import java.io.InputStream;
import java.math.BigDecimal;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Scanner;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovFileMngPortalService;
import egovframework.com.cmm.service.FileVO;
import egovframework.com.cop.smt.djm.service.impl.DeptJobDAO;
import egovframework.com.cop.smt.sim.service.IndvdlSchdulManageVO;
import egovframework.com.cop.smt.sim.service.impl.IndvdlSchdulManageDao;
import egovframework.com.dam.per.service.KnoPersonal;
import egovframework.com.dam.per.service.impl.KnoPersonalDAO;
import egovframework.com.pohangTp.TbDti.service.TbDtiVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.fund.service.FundVO;
import egovframework.com.pohangTp.fund.service.TbLocalfundVO;
import egovframework.com.sppartners.adb.dao.AdbUserDAO;
import egovframework.com.sppartners.efd.service.BtCnsul;
import egovframework.com.sppartners.efd.service.BtResult;
import egovframework.com.sppartners.efd.service.BtResultDetail;
import egovframework.com.sppartners.efd.service.CertificateVO;
import egovframework.com.sppartners.efd.service.CnsulCnrs;
import egovframework.com.sppartners.efd.service.CnsulVO;
import egovframework.com.sppartners.efd.service.ConfigService;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.efd.service.DtCnsul;
import egovframework.com.sppartners.efd.service.DtCnsulDetail;
import egovframework.com.sppartners.efd.service.EduCnsul;
import egovframework.com.sppartners.efd.service.EduCnsulDetail;
import egovframework.com.sppartners.efd.service.ErCnsul;
import egovframework.com.sppartners.efd.service.OdRequestVO;
import egovframework.com.sppartners.efd.service.OtoCnsul;
import egovframework.com.sppartners.efd.service.OtoCnsulDetail;
import egovframework.com.sppartners.efd.service.OtsCnsul;
import egovframework.com.sppartners.efd.service.OtsCnsulDetail;
import egovframework.com.sppartners.efd.service.SanctnHist;
import egovframework.com.sppartners.efd.service.SanctnVO;
import egovframework.com.sppartners.efd.service.SanctnerLn;
import egovframework.com.sppartners.efd.service.SanctnerLnVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 전자결재 기안함 처리에 대한 ServiceImpl Class 구현
 *
 * @author 임종호
 * @since 2016. 7. 7.
 * @version 1.0
 * @see <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 7.  임종호         최초 생성
 *
 * </pre>
 */
@Service("draftingService")
public class DraftingServiceImpl extends EgovAbstractServiceImpl implements
		DraftingService {

	@Resource(name = "EgovFileMngPortalService")
	private EgovFileMngPortalService fileMngService;

	@Resource(name = "bsnspblancService")
	protected BsnspblancService bsnspblancService;

	@Resource(name = "DeptJobDAO")
	private DeptJobDAO deptJobDAO;

	@Resource(name = "adbUserDAO")
	private AdbUserDAO adbUserDAO;

	@Resource(name = "DraftingDao")
	private DraftingDao dao;

	@Resource(name = "ApprovalOtherDao")
	private ApprovalOtherDao approvalOtherDao;

	@Resource(name = "ReceiveDao")
	private ReceiveDao receiveDao;

	@Resource(name = "KnoPersonalDAO")
	private KnoPersonalDAO KnoPersonalDAO;

	/** 일정정보DAO */
	@Resource(name = "indvdlSchdulManageDao")
	private IndvdlSchdulManageDao indvdlSchdulManageDao;

	/** 품의정보 키 생성 */
	@Resource(name = "cnsulIdGnrService")
	private EgovIdGnrService cnsulIdGnrService;

	/** 결재이력 키 생성 */
	@Resource(name = "sanctnHistIdGnrService")
	private EgovIdGnrService sanctnHistIdGnrService;

	/** 결재정보 키 생성 */
	@Resource(name = "sanctnIdGnrService")
	private EgovIdGnrService sanctnIdGnrService;

	/** 휴가사용정보 키 생성 */
	@Resource(name = "vcatnUseIdGnrService")
	private EgovIdGnrService vcatnUseIdGnrService;

	/** 일정정보 키 생성 */
	@Resource(name = "deptSchdulManageIdGnrService")
	private EgovIdGnrService idgenService;

	/** ID Generation */
	@Resource(name = "egovDamManageIdGnrService")
	private EgovIdGnrService egovDamManageIdGnrService;

	/** 문서조회용 */
	@Resource(name = "draftingService")
	private DraftingService draftingService;

	/** 문서양식 조회 */
	@Resource(name = "configService")
	private ConfigService configService;

	/** 전표관리 조회 */
//	@Resource(name = "fundDAO")
//	private FundDAO fundDAO;

	/**
	 * 기안문서 목록 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulSttus : 상태, applcntId : 작성자ID
	 * @throws Exception
	 */
	public List<CnsulVO> selectDraftingList(CnsulVO cnsulVO) throws Exception {
		return dao.selectDraftingList(cnsulVO);
	}

	/**
	 * 품의정보 목록 총 갯수를 조회한다.
	 * @param cnsulVO - 품의정보가 담긴 객체
	 * @return int - 품의정보 토탈 카운트 수
	 * @throws Exception
	 */
	public int selectDraftingTotCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectDraftingTotCnt(cnsulVO);
	}

	/**
	 * 품의정보와 결재히스토리를 등록한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @param param 히스토리정보가 담긴 객체
	 */
	@Override
	public void insertDrafting(CnsulVO cnsulVO, Map<String, Object> param) throws Exception {

		// 접수시 접수하는 문서의 기안자 상태 변경 부분
		if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) {
			receiveDao.updateReceiveHist(cnsulVO);
			CnsulVO tmpCnsul = new CnsulVO();
			tmpCnsul.setRcverCnsulId(cnsulVO.getRcverCnsulId());
			tmpCnsul.setCnsulSj(cnsulVO.getCnsulSj());
			tmpCnsul.setCnsulSttus("06");
			receiveDao.updateReceiveCnsul(tmpCnsul);
		}

		// 품의정보 등록
		if (cnsulVO.getCnsulId() == null) {
			String cnsulId = cnsulIdGnrService.getNextStringId(); // 품의정보ID 생성
			cnsulVO.setCnsulId(cnsulId);
		}
		dao.insertCnsul(cnsulVO);

		// 공문시행
		if (cnsulVO.getOdRequestVO() != null) {
			OdRequestVO odRequestVO = cnsulVO.getOdRequestVO();
			odRequestVO.setCnsulId(cnsulVO.getCnsulId());
			receiveDao.insertOdRequest(odRequestVO);
		}

		// 폼데이터 삽입
		if (cnsulVO.getDtCnsul() != null) { // 국내출장품의서
			DtCnsul dtCnsul = cnsulVO.getDtCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				dtCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				dtCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertDtCnsul(dtCnsul);
			dao.deleteDtCnsulDetail(dtCnsul);
			Integer cnt = 1;
			for (DtCnsulDetail dtCnsulDetail : dtCnsul.getDtCnsulDetailList()) {
				dtCnsulDetail.setCnsulId(dtCnsul.getCnsulId());
				dtCnsulDetail.setRegNum(cnt);
				dao.insertDtCnsulDetail(dtCnsulDetail);
				cnt++;
			}
		}

		if (cnsulVO.getBtCnsul() != null) { // 해외출장품의서
			BtCnsul btCnsul = cnsulVO.getBtCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				btCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				btCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertBtCnsul(btCnsul);
		}
		if (cnsulVO.getBtResult() != null) { // 출장복명서
			BtResult btResult = cnsulVO.getBtResult();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				btResult.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				btResult.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertBtResult(btResult);
			dao.deleteBtResultDetail(btResult);
			Integer cnt = 1;
			for (BtResultDetail btResultDetail : btResult.getBtResultDetailList()) {
				btResultDetail.setCnsulId(btResult.getCnsulId());
				btResultDetail.setRegNum(cnt);
				dao.insertBtResultDetail(btResultDetail);
				cnt++;
			}
		}
		if (cnsulVO.getOtoCnsul() != null) { // 초과근무명령서
			OtoCnsul otoCnsul = cnsulVO.getOtoCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				otoCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				otoCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertOtoCnsul(otoCnsul);
			dao.deleteOtoCnsulDetail(otoCnsul);
			Integer cnt = 1;
			for (OtoCnsulDetail otoCnsulDetail : otoCnsul.getOtoCnsulDetailList()) {
				otoCnsulDetail.setCnsulId(otoCnsul.getCnsulId());
				otoCnsulDetail.setRegNum(cnt);
				dao.insertOtoCnsulDetail(otoCnsulDetail);
				cnt++;
			}
		}
		if (cnsulVO.getOtsCnsul() != null) { // 초과근무내역서
			OtsCnsul otsCnsul = cnsulVO.getOtsCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				otsCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				otsCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertOtsCnsul(otsCnsul);
			dao.deleteOtsCnsulDetail(otsCnsul);
			Integer cnt = 1;
			for (OtsCnsulDetail otsCnsulDetail : otsCnsul.getOtsCnsulDetailList()) {
				otsCnsulDetail.setCnsulId(otsCnsul.getCnsulId());
				otsCnsulDetail.setRegNum(cnt);
				dao.insertOtsCnsulDetail(otsCnsulDetail);
				cnt++;
			}
		}
		if (cnsulVO.getErCnsul() != null) { // 검사조서
			ErCnsul erCnsul = cnsulVO.getErCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				erCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				erCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertErCnsul(erCnsul);
		}
		if (cnsulVO.getEduCnsul() != null) { // 교육신청서
			EduCnsul eduCnsul = cnsulVO.getEduCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				eduCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				eduCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertEduCnsul(eduCnsul);
			dao.deleteEduCnsulDetail(eduCnsul);
			Integer cnt = 1;
			for (EduCnsulDetail eduCnsulDetail : eduCnsul.getEduCnsulDetailList()) {
				eduCnsulDetail.setCnsulId(eduCnsul.getCnsulId());
				eduCnsulDetail.setRegNum(cnt);
				dao.insertEduCnsulDetail(eduCnsulDetail);
				cnt++;
			}
		}

		// 결재이력 등록
		// 결재이력 기안자 등록
		SanctnHist hist = cnsulVO.getSanctnHist();
		String sanctnHistId = sanctnHistIdGnrService.getNextStringId(); // 결재이력ID 생성
		hist.setAgentId(null);
		hist.setSanctnHistId(sanctnHistId);
		hist.setCnsulId(cnsulVO.getCnsulId());
		hist.setSanctnOrdr("0");
		dao.insertSantcnHist(hist);

		// 각 양식별 데이터 등록
		// 파라메터가 있는 기안만 추가 데이터 입력
		if (param.get("tableName") != null && !param.get("tableName").equals("") && param.size() > 0) {
			Map<String, Object> sqlParam = new HashMap<String, Object>();
			sqlParam.put("SANCTN_HIST_ID", sanctnHistId);
			if ("SP_TNCFUNDSULHIST".equals(param.get("tableName"))) { // 전표관리일 때만 사용
				sqlParam.put("NO_DOC", cnsulVO.getCnsulId());
			}
			for (String key : param.keySet()) {
				if ("SP_TNCFUNDSULHIST".equals(param.get("tableName"))) { // 전표관리일 때만 사용
					if ("localfundVO.approKey".equals(key)) {
						sqlParam.put("APPRO_KEY", cnsulVO.getLocalfundVO().getApproKey()); // 상태값이 있으면 넣기
					} else if ("cnsulSttus".equals(key)) {
						sqlParam.put("APPRO_STATE", param.get(key)); // 상태값이 있으면 넣기
					} else if ("applcntId".equals(key)) {
						sqlParam.put("ESNTL_ID", param.get(key)); // 담당자 즉 기안자 정보 넣기
					} else if ("cnsulSj".equals(key)) {
						sqlParam.put("SUBJECT", cnsulVO.getCnsulSj() + " - ( 대 체 ) 전표"); // 제목 넣기
					}
				}
				if (key.matches("^[A-Z_]*$")) {
					sqlParam.put(key, param.get(key)); // 테이블 명을 제외한 컬럼이름은 대문자로 정함
				}
			}
			// 쿼리문 생성
			StringBuilder sql = new StringBuilder();
			sql.append("INSERT INTO" + " \n");
			sql.append(param.get("tableName") + " \n");
			sql.append(" ( ");
			int index = 1;
			for (String key : sqlParam.keySet()) {
				sql.append(key + " \n");
				if (sqlParam.keySet().size() > index) {
					sql.append(", ");
					index++;
				}
			}
			index = 1;
			sql.append(" ) VALUES ( ");
			for (String key : sqlParam.keySet()) {
				sql.append("'");
				String tmpVal = (String) sqlParam.get(key);
				tmpVal = tmpVal.replaceAll("'", "''");
				sql.append(tmpVal);
				sql.append("'" + " \n");
				if (sqlParam.keySet().size() > index) {
					sql.append(", ");
					index++;
				}
			}
			sql.append(" ) " + " \n");
			sqlParam.put("sql", sql.toString());
			dao.insertSantcnHistDetail(sqlParam);

			// 각 양식별로 결재요청시 처리
			String tableNm = (String) param.get("tableName");
			switch (tableNm) {
			case "SP_TNCFUNDSULHIST": // 전표관리
				/*
				 * 결재상신코드 변경 (DZICUBE > DB > 전표관리)
				 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
				 */
				FundVO fundVO = new FundVO();

				List<String> approKeyTempList = new ArrayList<String>();
				String[] approKey = (cnsulVO.getLocalfundVO().getApproKey()).split(",");
				for (int i = 0, n = approKey.length; i < n; i++) {
					approKeyTempList.add(approKey[i]);
				}

				fundVO.setApproState("0");
				fundVO.setApproKeyList(approKeyTempList);
//				fundDAO.updateInNotApproFund(fundVO);

				/*
				 * 결재상신코드 변경 (전표관리)
				 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
				 */
				TbLocalfundVO localfundVO = new TbLocalfundVO();
				localfundVO.setApproState("0");
				localfundVO.setApproKeyList(approKeyTempList);
				approvalOtherDao.updateFund(localfundVO);
				break;
			case "SP_TNPBLANCCNSULHIST": // 공고정보
				/*
				 * 결재상신코드 변경
				 * 01 작성, 02 상신, 03 반려, 04 결재완료
				 */

				TbSdrsPblancVO vo = new TbSdrsPblancVO();
				vo.setSanctnCode("02");
				vo.setPblancseq(new BigDecimal((String) param.get("PBLANC_SEQ")));
				approvalOtherDao.updateTbSdrsPblanc(vo);
				break;
			case "SP_TNBSNSCNSULHIST": // 사업공고정보
				/*
				 * 결재상신코드 변경
				 * 01 작성, 02 상신, 03 반려, 04 결재완료
				 */

				BsnspblancVO bsnsVO = new BsnspblancVO();
				bsnsVO.setSanctnCode("02");
				bsnsVO.setBsnsStatusCd("BS002");
				bsnsVO.setBsnsPblanc(new BigDecimal((String) param.get("BSNS_PBLANC")));
				approvalOtherDao.updateBsnspblanc(bsnsVO);
				break;
			case "SP_TNDTICNSULHIST": // 수요조사
				/*
				 * 결재상신코드 변경 01 작성, 02 상신, 03 반려, 04 결재완료
				 */

				TbDtiVO tbDtiVO = new TbDtiVO();
				tbDtiVO.setSanctnCode("02");
				tbDtiVO.setDtiSeq(new BigDecimal((String) param.get("DTI_SEQ")));
				approvalOtherDao.updateTbDti(tbDtiVO);
				break;
			case "SP_TNODRCNSULHIST": // 공문접수
				OdRequestVO odRequestVO = new OdRequestVO();
				odRequestVO.setOdrCnsulId(cnsulVO.getCnsulId());
				odRequestVO.setOdrId((String) param.get("ODR_ID"));
				receiveDao.insertOdRequest(odRequestVO);
				break;
			case "SP_TNCFCCNSULHIST": // 증명서발급
				CertificateVO certificateVO = new CertificateVO();
				certificateVO.setCnsulId(cnsulVO.getCnsulId());
				certificateVO.setCfcId((String) param.get("CFC_ID"));
				certificateVO.setGubun((String) param.get("GUBUN"));
				receiveDao.insertCertificate(certificateVO);
				break;
			default:
				break;
			}
		}

		// 결재이력 결재자라인 등록
		SanctnVO sanctnVO = new SanctnVO();
		sanctnVO.setSanctnId(cnsulVO.getSanctnId());
		List<SanctnerLn> resultList = (List<SanctnerLn>) dao.selectSanctnerLnList(sanctnVO);
		SanctnHist lineHist = null;
		for (SanctnerLn item : resultList) {
			lineHist = new SanctnHist();
			sanctnHistId = sanctnHistIdGnrService.getNextStringId();

			lineHist.setSanctnHistId(sanctnHistId);
			lineHist.setCnsulId(cnsulVO.getCnsulId());
			lineHist.setSanctnId(item.getSanctnId());
			lineHist.setSanctnOrdr(item.getSanctnOrdr());
			lineHist.setSanctnerId(item.getSanctnerId());
			if ("공석".equals(item.getUserNm())) {
				lineHist.setSanctnTy("VACANCY");
			} else {
				lineHist.setSanctnTy(item.getSanctnTy());
			}
			lineHist.setHistOrdr(hist.getHistOrdr());
			lineHist.setHwpFileId(hist.getHwpFileId());

			dao.insertSantcnHist(lineHist);
		}
	}

	/**
	 * 품의정보와 결재히스토리를 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @param param 히스토리정보가 담긴 객체
	 */
	@Override
	public void updateDrafting(CnsulVO cnsulVO, Map<String, Object> param) throws Exception {

		// 품의정보 수정
		dao.updateCnsul(cnsulVO);

		// 접수문서의 경우 수신문서의 제목 변경
		if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) {
			CnsulVO tmpCnsul = new CnsulVO();
			tmpCnsul.setRcverCnsulId(cnsulVO.getRcverCnsulId());
			tmpCnsul.setCnsulSj(cnsulVO.getCnsulSj());
			tmpCnsul.setCnsulSttus(null);
			receiveDao.updateReceiveCnsul(tmpCnsul);
		}

		// 폼데이터 삽입
		if (cnsulVO.getDtCnsul() != null) { // 국내출장품의서
			DtCnsul dtCnsul = cnsulVO.getDtCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				dtCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				dtCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertDtCnsul(dtCnsul);
			dao.deleteDtCnsulDetail(dtCnsul);
			Integer cnt = 1;
			for (DtCnsulDetail dtCnsulDetail : dtCnsul.getDtCnsulDetailList()) {
				dtCnsulDetail.setCnsulId(dtCnsul.getCnsulId());
				dtCnsulDetail.setRegNum(cnt);
				dao.insertDtCnsulDetail(dtCnsulDetail);
				cnt++;
			}
		}
		if (cnsulVO.getBtCnsul() != null) { // 해외출장품의서
			BtCnsul btCnsul = cnsulVO.getBtCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				btCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				btCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertBtCnsul(btCnsul);
		}
		if (cnsulVO.getBtResult() != null) { // 출장복명서
			BtResult btResult = cnsulVO.getBtResult();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				btResult.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				btResult.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertBtResult(btResult);
			dao.deleteBtResultDetail(btResult);
			Integer cnt = 1;
			for (BtResultDetail btResultDetail : btResult.getBtResultDetailList()) {
				btResultDetail.setCnsulId(btResult.getCnsulId());
				btResultDetail.setRegNum(cnt);
				dao.insertBtResultDetail(btResultDetail);
				cnt++;
			}
		}
		if (cnsulVO.getOtoCnsul() != null) { // 초과근무명령서
			OtoCnsul otoCnsul = cnsulVO.getOtoCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				otoCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				otoCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertOtoCnsul(otoCnsul);
			dao.deleteOtoCnsulDetail(otoCnsul);
			Integer cnt = 1;
			for (OtoCnsulDetail otoCnsulDetail : otoCnsul.getOtoCnsulDetailList()) {
				otoCnsulDetail.setCnsulId(otoCnsul.getCnsulId());
				otoCnsulDetail.setRegNum(cnt);
				dao.insertOtoCnsulDetail(otoCnsulDetail);
				cnt++;
			}
		}
		if (cnsulVO.getOtsCnsul() != null) { // 초과근무내역서
			OtsCnsul otsCnsul = cnsulVO.getOtsCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				otsCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				otsCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertOtsCnsul(otsCnsul);
			dao.deleteOtsCnsulDetail(otsCnsul);
			Integer cnt = 1;
			for (OtsCnsulDetail otsCnsulDetail : otsCnsul.getOtsCnsulDetailList()) {
				otsCnsulDetail.setCnsulId(otsCnsul.getCnsulId());
				otsCnsulDetail.setRegNum(cnt);
				dao.insertOtsCnsulDetail(otsCnsulDetail);
				cnt++;
			}
		}
		if (cnsulVO.getErCnsul() != null) { // 검사조서
			ErCnsul erCnsul = cnsulVO.getErCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				erCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				erCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertErCnsul(erCnsul);
		}
		if (cnsulVO.getEduCnsul() != null) { // 교육신청서
			EduCnsul eduCnsul = cnsulVO.getEduCnsul();
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
				eduCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
			} else { // 기안문서일떄
				eduCnsul.setCnsulId(cnsulVO.getCnsulId());
			}
			dao.insertEduCnsul(eduCnsul);
			dao.deleteEduCnsulDetail(eduCnsul);
			Integer cnt = 1;
			for (EduCnsulDetail eduCnsulDetail : eduCnsul.getEduCnsulDetailList()) {
				eduCnsulDetail.setCnsulId(eduCnsul.getCnsulId());
				eduCnsulDetail.setRegNum(cnt);
				dao.insertEduCnsulDetail(eduCnsulDetail);
				cnt++;
			}
		}

		SanctnHist hist = cnsulVO.getSanctnHist();
		if (hist.getSanctnHistId() == null) { // 임시저장 수정 상태
			// 기존 결재이력 상세 삭제
			// 일반 내부 결재일때(파라메터 테이블이 없을때 체크)
			if (param.get("tableName") != null && !param.get("tableName").equals("")) {
				Map<String, Object> sanctnHistDetailParam = new HashMap<String, Object>();
				sanctnHistDetailParam.put("tableName", param.get("tableName"));
				sanctnHistDetailParam.put("cnsulId", cnsulVO.getCnsulId());
				dao.deleteSanctnHistDetail(sanctnHistDetailParam);
			}
			// 기존 결재이력 삭제
			hist.setCnsulId(cnsulVO.getCnsulId());
			dao.deleteSanctnHist(hist);

			// 결재이력 등록
			// 결재이력 기안자 등록
			String sanctnHistId = sanctnHistIdGnrService.getNextStringId(); // 결재이력ID 생성
			hist.setSanctnHistId(sanctnHistId);
			hist.setSanctnOrdr("0");
			dao.insertSantcnHist(hist);

			// 각 양식별 데이터 등록
			// 파라메터가 있는 기안만 추가 데이터 입력
			if (param.get("tableName") != null && !param.get("tableName").equals("") && param.size() > 0) {
				Map<String, Object> sqlParam = new HashMap<String, Object>();
				sqlParam.put("SANCTN_HIST_ID", sanctnHistId);
				if ("SP_TNCFUNDSULHIST".equals(param.get("tableName"))) { // 전표관리일 때만 사용
					sqlParam.put("NO_DOC", cnsulVO.getCnsulId());
				}
				for (String key : param.keySet()) {
					if ("SP_TNCFUNDSULHIST".equals(param.get("tableName"))) { // 전표관리일 때만 사용
						if ("localfundVO.approKey".equals(key)) {
							sqlParam.put("APPRO_KEY", cnsulVO.getLocalfundVO().getApproKey()); // 상태값이 있으면 넣기
						} else if ("cnsulSttus".equals(key)) {
							sqlParam.put("APPRO_STATE", param.get(key)); // 상태값이 있으면 넣기
						} else if ("applcntId".equals(key)) {
							sqlParam.put("ESNTL_ID", param.get(key)); // 담당자 즉 기안자 정보 넣기
						} else if ("cnsulSj".equals(key)) {
							sqlParam.put("SUBJECT", cnsulVO.getCnsulSj() + " - ( 대 체 ) 전표"); // 제목 넣기
						}
					}
					if (key.matches("^[A-Z_]*$")) {
						sqlParam.put(key, param.get(key)); // 테이블 명을 제외한 컬럼이름은 대문자로 정함
					}
				}
				// 쿼리문 생성
				StringBuilder sql = new StringBuilder();
				sql.append("INSERT INTO" + " \n");
				sql.append(param.get("tableName") + " \n");
				sql.append(" ( ");
				int index = 1;
				for (String key : sqlParam.keySet()) {
					sql.append(key + " \n");
					if (sqlParam.keySet().size() > index) {
						sql.append(", ");
						index++;
					}
				}
				index = 1;
				sql.append(" ) VALUES ( ");
				for (String key : sqlParam.keySet()) {
					sql.append("'");
					String tmpVal = (String) sqlParam.get(key);
					tmpVal = tmpVal.replaceAll("'", "''");
					sql.append(tmpVal);
					sql.append("'" + " \n");
					if (sqlParam.keySet().size() > index) {
						sql.append(", ");
						index++;
					}
				}
				sql.append(" ) " + " \n");
				sqlParam.put("sql", sql.toString());

				dao.insertSantcnHistDetail(sqlParam);
			}

			// 결재이력 결재자라인 등록
			SanctnVO sanctnVO = new SanctnVO();
			sanctnVO.setSanctnId(cnsulVO.getSanctnId());
			List<SanctnerLn> resultList = (List<SanctnerLn>) dao.selectSanctnerLnList(sanctnVO);
			SanctnHist lineHist = null;
			for (SanctnerLn item : resultList) {
				lineHist = new SanctnHist();
				sanctnHistId = sanctnHistIdGnrService.getNextStringId();

				lineHist.setSanctnHistId(sanctnHistId);
				lineHist.setCnsulId(cnsulVO.getCnsulId());
				lineHist.setSanctnId(item.getSanctnId());
				lineHist.setSanctnOrdr(item.getSanctnOrdr());
				lineHist.setSanctnerId(item.getSanctnerId());
				//lineHist.setSanctnTy(item.getSanctnTy());
				if ("공석".equals(item.getUserNm())) {
					lineHist.setSanctnTy("VACANCY");
				} else {
					lineHist.setSanctnTy(item.getSanctnTy());
				}
				lineHist.setHistOrdr(hist.getHistOrdr());
				lineHist.setHwpFileId(hist.getHwpFileId());

				dao.insertSantcnHist(lineHist);
			}

			String tableNm = (String) param.get("tableName");
			switch (tableNm) {
			case "SP_TNCFUNDSULHIST": // 전표관리
				/*
				 * 결재상신코드 변경 (전표관리)
				 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
				 */
				FundVO fundVO = new FundVO();

				List<String> approKeyTempList = new ArrayList<String>();

				String ApproKey = cnsulVO.getLocalfundVO().getApproKey();

				String[] approKey = (ApproKey).split(",");
				for (int i = 0, n = approKey.length; i < n; i++) {
					approKeyTempList.add(approKey[i]);
				}

				fundVO.setApproState("0");
				fundVO.setApproKeyList(approKeyTempList);
//				fundDAO.updateInNotApproFund(fundVO);

				/*
				 * 결재상신코드 변경 (전표관리)
				 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
				 */
				/*TbLocalfundVO localfundVO = new TbLocalfundVO();
				localfundVO.setApproKeyList(approKeyTempList);
				approvalOtherDao.deleteFund(localfundVO);*/
				/*
				 * 결재상신코드 변경 (전표관리)
				 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
				 */
				TbLocalfundVO localfundVO = new TbLocalfundVO();
				localfundVO.setApproState("0");
				localfundVO.setApproKeyList(approKeyTempList);
				approvalOtherDao.updateFund(localfundVO);

				break;
			}
		} else { // 결재, 반려 상태
			if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("") && "03".equals(cnsulVO.getCnsulSttus())) { // 반려 시에만 타기 위해서 반려 상태값을 조건 처리 아닌걸로 조건 추가
				// 상위문서 결재선 정보 보여주기
				Map<String, Object> hisResult = draftingService.selectSanctnPrevHist(cnsulVO);

				if (!"".equals(hisResult)) {
					SanctnHist histPrev = hist;

					String sanctnHistId = (String) hisResult.get("SANCTN_HIST_ID"); // 결재선 아이디
					histPrev.setSanctnHistId(sanctnHistId);

					dao.updateSantcnPrevHist(histPrev);
				}
			}

			// 결재이력 수정
			dao.updateSantcnHist(hist);

			// 각 양식별 데이터 등록
			// 파라메터가 있는 기안만 추가 데이터 입력
			if (param.get("tableName") != null && !param.get("tableName").equals("") && param.size() > 0) {
				Map<String, Object> sqlParam = new HashMap<String, Object>();
				sqlParam.put("SANCTN_HIST_ID", hist.getSanctnHistId());
				if ("SP_TNCFUNDSULHIST".equals(param.get("tableName"))) { // 전표관리일 때만 사용
					sqlParam.put("NO_DOC", cnsulVO.getCnsulId());
				}
				for (String key : param.keySet()) {
					if ("SP_TNCFUNDSULHIST".equals(param.get("tableName"))) { // 전표관리일 때만 사용
						if ("localfundVO.approKey".equals(key)) {
							sqlParam.put("APPRO_KEY", cnsulVO.getLocalfundVO().getApproKey()); // 상태값이 있으면 넣기
						} else if ("cnsulSttus".equals(key)) {
							sqlParam.put("APPRO_STATE", param.get(key)); // 상태값이 있으면 넣기
						} else if ("applcntId".equals(key)) {
							sqlParam.put("ESNTL_ID", param.get(key)); // 담당자 즉 기안자 정보 넣기
						}
					}
					if (key.matches("^[A-Z_]*$")) {
						sqlParam.put(key, param.get(key)); // 테이블 명을 제외한 컬럼이름은 대문자로 정함
					}
				}
				// 쿼리문 생성
				StringBuilder sql = new StringBuilder();
				sql.append("INSERT INTO" + " \n");
				sql.append(param.get("tableName") + " \n");
				sql.append(" ( ");
				int index = 1;
				for (String key : sqlParam.keySet()) {
					sql.append(key + " \n");
					if (sqlParam.keySet().size() > index) {
						sql.append(", ");
						index++;
					}
				}
				index = 1;
				sql.append(" ) VALUES ( ");
				for (String key : sqlParam.keySet()) {
					sql.append("'");
					String tmpVal = (String) sqlParam.get(key);
					tmpVal = tmpVal.replaceAll("'", "''");
					sql.append(tmpVal);
					sql.append("'" + " \n");
					if (sqlParam.keySet().size() > index) {
						sql.append(", ");
						index++;
					}
				}
				sql.append(" ) " + " \n");
				sqlParam.put("sql", sql.toString());

				dao.insertSantcnHistDetail(sqlParam);
			}

			// 결재문서 반려처리
			if (cnsulVO.getCnsulSttus().equals("03")) {

				// 접수문서 반려처리(수신문서 반려처리, 수신상신문서 폐기)
				if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) {

					// 전자결제 프로세스 진행 후 등록된 일정 삭제
					IndvdlSchdulManageVO schdulVO = new IndvdlSchdulManageVO();
					schdulVO.setCnsulId(cnsulVO.getRcverCnsulId());
					indvdlSchdulManageDao.deleteCnsulIndvdlSchdulManage(schdulVO);

					CnsulVO tmpCnsul = new CnsulVO();
					tmpCnsul.setRcverCnsulId(cnsulVO.getRcverCnsulId());
					tmpCnsul.setCnsulSttus("03");
					receiveDao.updateReceiveCnsul(tmpCnsul);

					// 결재이력
					SanctnHist tmpHist = new SanctnHist();
					tmpHist.setCnsulId(cnsulVO.getCnsulId());
					dao.deleteSanctnHist(tmpHist);

					// 품의정보
					dao.deleteCnsul(cnsulVO);
				}

				// 각 양식별로 반려시 처리
				String tableNm = (String) param.get("tableName");
				switch (tableNm) {
				case "SP_TNCFUNDSULHIST": // 전표관리
					/*
					 * 결재상신코드 변경 (전표관리)
					 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
					 */
					FundVO fundVO = new FundVO();

					List<String> approKeyTempList = new ArrayList<String>();

					String ApproKey = (String) param.get("APPRO_KEY");
					String[] approKey;

					if (ApproKey != null) {
						approKey = (ApproKey).split(",");
					} else {
						approKey = (cnsulVO.getLocalfundVO().getApproKey()).split(",");
					}
					for (int i = 0, n = approKey.length; i < n; i++) {
						approKeyTempList.add(approKey[i]);
					}

					fundVO.setApproState("4");
					fundVO.setApproKeyList(approKeyTempList);
//					fundDAO.updateInNotApproFund(fundVO);

					/*
					 * 결재상신코드 변경 (전표관리)
					 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
					 */
					/*TbLocalfundVO localfundVO = new TbLocalfundVO();
					localfundVO.setApproKeyList(approKeyTempList);
					approvalOtherDao.deleteFund(localfundVO);*/
					/*
					 * 결재상신코드 변경 (전표관리)
					 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
					 */
					TbLocalfundVO localfundVO = new TbLocalfundVO();
					localfundVO.setApproState("2");
					localfundVO.setApproKeyList(approKeyTempList);
					approvalOtherDao.updateFund(localfundVO);

					break;
				case "SP_TNPBLANCCNSULHIST": // 공고정보
					/*
					 * 결재상신코드 변경
					 * 01 작성, 02 상신, 03 반려, 04 결재완료
					 */

					TbSdrsPblancVO vo = new TbSdrsPblancVO();
					vo.setSanctnCode("03");
					vo.setPblancseq(new BigDecimal((String) param.get("PBLANC_SEQ")));
					approvalOtherDao.updateTbSdrsPblanc(vo);
					break;
				case "SP_TNBSNSCNSULHIST": // 사업공고정보
					/*
					 * 결재상신코드 변경
					 * 01 작성, 02 상신, 03 반려, 04 결재완료
					 */

					BsnspblancVO bsnsVO = new BsnspblancVO();
					bsnsVO.setSanctnCode("03");
					bsnsVO.setBsnsPblanc(new BigDecimal((String) param.get("BSNS_PBLANC")));
					approvalOtherDao.updateBsnspblanc(bsnsVO);
					break;
				case "SP_TNDTICNSULHIST": // 수요조사
					/*
					 * 결재상신코드 변경
					 * 01 작성, 02 상신, 03 반려, 04 결재완료
					 */

					TbDtiVO tbDtiVO = new TbDtiVO();
					tbDtiVO.setSanctnCode("03");
					tbDtiVO.setDtiSeq(new BigDecimal((String) param.get("DTI_SEQ")));
					approvalOtherDao.updateTbDti(tbDtiVO);
					break;
				default:
					break;
				}
			} else if (cnsulVO.getCnsulSttus().equals("04")) { // 완료 처리
				// 수신처가 있는 경우 처리
				int cnt = dao.updateApprovalReceiveCheck(cnsulVO);
				if (cnt > 0) { // 결재문서 수신처리

					// 수신대기 상태일때(본인의 팀이 결재 완료) 일정에 추가
					if (cnsulVO.getDtCnsul() != null) { // 국내출장품의서
						// 일정관리 추가
						DtCnsul dtCnsul = cnsulVO.getDtCnsul();

						if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
							dtCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
						} else { // 기안문서일떄
							dtCnsul.setCnsulId(cnsulVO.getCnsulId());
						}

						CnsulVO tmp = new CnsulVO();
						tmp.setCnsulId(dtCnsul.getCnsulId());
						tmp = dao.selectCnsul(tmp);

						String sDate = dtCnsul.getDtCnsulDetailList().get(0).getsDate();
						sDate = sDate.replaceAll("-", "");
						String eDate = dtCnsul.getDtCnsulDetailList().get(0).geteDate();
						eDate = eDate.replaceAll("-", "");
						if (eDate == null || eDate.equals("")) {
							eDate = sDate;
						}

						String sj = "[국내출장] "
									+ dtCnsul.getDtCnsulDetailList().get(0).getUserNm() + " "
									+ dtCnsul.getDtCnsulDetailList().get(0).getDtLocation();
						if (dtCnsul.getDtCnsulDetailList().size() > 1) {
							sj += " 외" + new Integer(dtCnsul.getDtCnsulDetailList().size() - 1) + "명";
						}

						String userNm = "";
						String purpose = "";
						String location = "";
						for (int i = 0; i < dtCnsul.getDtCnsulDetailList().size(); i++) {
							DtCnsulDetail dtCnsulDetail = dtCnsul.getDtCnsulDetailList().get(i);
							if (i == 0) {
								userNm += dtCnsulDetail.getUserNm();
								purpose += dtCnsulDetail.getDtPurpose();
								location += dtCnsulDetail.getDtLocation();
							} else {
								userNm += ", " + dtCnsulDetail.getUserNm();
							}
						}
						String cn = "출장자 : " + userNm + "\r\n" + "목적 : " + purpose;

						// 출장가는 사람의 일정 등록(기안자 무시)
						for (int i = 0; i < dtCnsul.getDtCnsulDetailList().size(); i++) {
							DtCnsulDetail dtCnsulDetail = dtCnsul.getDtCnsulDetailList().get(i);

							String dtMakeId = idgenService.getNextStringId();
							IndvdlSchdulManageVO dtVO = new IndvdlSchdulManageVO();
							dtVO.setSchdulId(dtMakeId);
							dtVO.setSchdulSe("L"); // 종류(출장)
							dtVO.setSchdulKindCode("3"); // 공개범위(전체)
							dtVO.setSchdulBgnde(sDate + "0000"); // 시작일
							dtVO.setSchdulEndde(eDate + "0000"); // 종료일
							dtVO.setSchdulNm(sj); // 제목
							dtVO.setSchdulCn(cn); // 내용
							dtVO.setSchdulPlace(location); // 장소
							dtVO.setSchdulIpcrCode("C"); // 중요도(하)
							dtVO.setFrstRegisterId(dtCnsulDetail.getEsntlId()); // 등록자
							dtVO.setLastUpdusrId(dtCnsulDetail.getEsntlId()); // 수정자
							dtVO.setCnsulId(dtCnsulDetail.getCnsulId()); // CnsulId

							indvdlSchdulManageDao.insertIndvdlSchdulManage(dtVO);
						}

						/*
						 * 기존(기안자가 한번 일정 등록) String dtMakeId =
						 * idgenService.getNextStringId(); IndvdlSchdulManageVO
						 * dtVO = new IndvdlSchdulManageVO();
						 * dtVO.setSchdulId(dtMakeId); dtVO.setSchdulSe("L"); //
						 * 종류(출장) dtVO.setSchdulKindCode("3"); // 공개범위(전체)
						 * dtVO.setSchdulBgnde(sDate + "0000"); // 시작일
						 * dtVO.setSchdulEndde(eDate + "0000"); // 종료일
						 * dtVO.setSchdulNm(sj); // 제목 dtVO.setSchdulCn(cn); //
						 * 내용 dtVO.setSchdulPlace(location); // 장소
						 * dtVO.setSchdulIpcrCode("C"); // 중요도(하)
						 * dtVO.setFrstRegisterId(tmp.getApplcntId()); // 등록자
						 * dtVO.setLastUpdusrId(tmp.getApplcntId()); // 수정자
						 *
						 * indvdlSchdulManageDao.insertIndvdlSchdulManage(dtVO);
						 */

					}
					if (cnsulVO.getBtCnsul() != null) { // 해외출장품의서
						// 일정관리 추가
						BtCnsul btCnsul = cnsulVO.getBtCnsul();

						if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
							btCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
						} else { // 기안문서일떄
							btCnsul.setCnsulId(cnsulVO.getCnsulId());
						}

						CnsulVO tmp = new CnsulVO();
						tmp.setCnsulId(btCnsul.getCnsulId());
						tmp = dao.selectCnsul(tmp);

						String sDate = btCnsul.getsDate();
						sDate = sDate.replaceAll("-", "");
						String eDate = btCnsul.geteDate();
						eDate = eDate.replaceAll("-", "");

						String sj = "[해외출장] "
									+ btCnsul.getUserNm() + " "
									+ btCnsul.getBtLocation();

						String userNm = btCnsul.getUserNm();
						String purpose = btCnsul.getBtPurpose();
						String location = btCnsul.getBtLocation();

						String cn = "출장자 : " + userNm + "\r\n" + "목적 : " + purpose;

						String dtMakeId = idgenService.getNextStringId();
						IndvdlSchdulManageVO dtVO = new IndvdlSchdulManageVO();
						dtVO.setSchdulId(dtMakeId);
						dtVO.setSchdulSe("L"); // 종류(출장)
						dtVO.setSchdulKindCode("3"); // 공개범위(전체)
						dtVO.setSchdulBgnde(sDate + "0000"); // 시작일
						dtVO.setSchdulEndde(eDate + "0000"); // 종료일
						dtVO.setSchdulNm(sj); // 제목
						dtVO.setSchdulCn(cn); // 내용
						dtVO.setSchdulPlace(location); // 장소
						dtVO.setSchdulIpcrCode("C"); // 중요도(하)
						// 출장가는 사람의 일정 등록(기안자 무시)
						dtVO.setFrstRegisterId(btCnsul.getEsntlId()); // 등록자
						dtVO.setLastUpdusrId(btCnsul.getEsntlId()); // 수정자
						// 등록자가 일정 등록
						// dtVO.setFrstRegisterId(tmp.getApplcntId()); // 등록자
						// dtVO.setLastUpdusrId(tmp.getApplcntId()); // 수정자
						dtVO.setCnsulId(btCnsul.getCnsulId()); // CnsulId

						indvdlSchdulManageDao.insertIndvdlSchdulManage(dtVO);
					}

				} else { // 수신처가 없는 완료문서 처리
					// 접수문서 상태변경(receiveCnsulId가 있는 경우 04완료처리)
					receiveDao.updateReceiveComplete(cnsulVO);

					// 결재완료 메신저 알림이나 메일발송 부분

					// 지식관리 공개 시 처리
					if (cnsulVO.getKnwldgCnrsAt() != null && cnsulVO.getKnwldgCnrsAt().equals("Y")) {
						KnoPersonal knoPersonal = new KnoPersonal();
						CnsulVO knoCnsul = new CnsulVO();
						if (cnsulVO.getRcverCnsulId() != null && !cnsulVO.getRcverCnsulId().equals("")) { // 접수문서일때
							knoCnsul.setCnsulId(cnsulVO.getRcverCnsulId());
						} else { // 기안문서일떄
							knoCnsul.setCnsulId(cnsulVO.getCnsulId());
						}
						knoCnsul = dao.selectCnsul(knoCnsul);
						knoPersonal.setKnoNm(knoCnsul.getCnsulSj()); // 제목
						knoPersonal.setKnoTypeCd("app"); // 지식유형
						knoPersonal.setEmplyrId(knoCnsul.getLoginVO().getId()); // 사용자ID
						knoPersonal.setKnoSttemntAt("N"); // 신고유무확인
						knoPersonal.setKnoDeleteAt("N"); // 삭제유무확인
						knoPersonal.setFrstRegisterId(knoCnsul.getApplcntId());
						knoPersonal.setLastUpdusrId(knoCnsul.getApplcntId());
						knoPersonal.setTmprRegistAt("N"); // 임시저장유무
						knoPersonal.setOthbcAt("Y"); // 공개여부
						knoPersonal.setAtchFileId(knoCnsul.getAtchFileId()); // 첨부파일
						knoPersonal.setKnoOrigin(knoCnsul.getDocNo() + "(" + knoCnsul.getDocNoYear() + ")"); // 출처
						knoPersonal.setKnoCn("<a target='_blank' href='/efd/complete/DraftingView.do?cnsulSttus=04&cnsulId=" + knoCnsul.getCnsulId() + "'>문서보기</a>"); // 내용

						String knoId = egovDamManageIdGnrService.getNextStringId();
						knoPersonal.setKnoId(knoId);
						KnoPersonalDAO.insertKnoPersonal(knoPersonal);
					}

					String tableNm = (String) param.get("tableName");
					switch (tableNm) {
					case "SP_TNCFUNDSULHIST": // 전표관리
						/*
						 * 결재상신코드 변경 (전표관리)
						 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
						 */

						FundVO fundVO = new FundVO();

						List<String> approKeyTempList = new ArrayList<String>();

						String ApproKey = (String) param.get("APPRO_KEY");
						String[] approKey;

						if (ApproKey != null) {
							approKey = (ApproKey).split(",");
						} else {
							approKey = (cnsulVO.getLocalfundVO().getApproKey()).split(",");
						}

						for (int i = 0, n = approKey.length; i < n; i++) {
							approKeyTempList.add(approKey[i]);
						}

						fundVO.setApproState("1");
						fundVO.setApproKeyList(approKeyTempList);
//						fundDAO.updateInNotApproFund(fundVO);

						/*
						 * 결재상신코드 변경 (전표관리)
						 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
						 */
						TbLocalfundVO localfundVO = new TbLocalfundVO();
						localfundVO.setApproState("1");
						localfundVO.setApproKeyList(approKeyTempList);
						approvalOtherDao.updateFund(localfundVO);
						break;
					case "SP_TNPBLANCCNSULHIST": // 공고정보
						/*
						 * 결재상신코드 변경
						 * 01 작성, 02 상신, 03 반려, 04 결재완료
						 */

						TbSdrsPblancVO vo = new TbSdrsPblancVO();
						vo.setSanctnCode("04");
						vo.setPblancseq(new BigDecimal((String) param.get("PBLANC_SEQ")));
						approvalOtherDao.updateTbSdrsPblanc(vo);
						break;
					case "SP_TNBSNSCNSULHIST": // 사업공고정보
						/*
						 * 결재상신코드 변경
						 * 01 작성, 02 상신, 03 반려, 04 결재완료
						 */

						BsnspblancVO bsnsVO = new BsnspblancVO();
						bsnsVO.setSanctnCode("04");
						bsnsVO.setBsnsStatusCd("BS002");
						bsnsVO.setBsnsPblanc(new BigDecimal((String) param.get("BSNS_PBLANC")));
						approvalOtherDao.updateBsnspblanc(bsnsVO);

						//지원사업공고 결재완료시 php로 값넘김
						try{
							BsnspblancVO bsnspblancInfo = bsnspblancService.selectBsnspblanc_Detail(bsnsVO);
							FileVO fileVO = new FileVO();
							fileVO.setAtchFileId(bsnspblancInfo.getAtchFileId());
							List<FileVO> result = fileMngService.selectFileInfs(fileVO);
							String params =URLEncoder.encode("act","UTF-8")+"="+URLEncoder.encode("insert","UTF-8");
							params+="&" + URLEncoder.encode("subject","UTF-8")+"="+URLEncoder.encode(bsnspblancInfo.getBsnsName(),"UTF-8");
							params+="&" + URLEncoder.encode("content","UTF-8")+"="+URLEncoder.encode(bsnspblancInfo.getPblancCn(),"UTF-8");
							params+="&" + URLEncoder.encode("file_cnt","UTF-8")+"="+URLEncoder.encode(Integer.toString(result.size()),"UTF-8");
							for(int i=0;i<result.size();i++){
								params+="&" + URLEncoder.encode("bf_file"+i,"UTF-8")+"="+URLEncoder.encode("http://file.ptp.or.kr/portal/","UTF-8")+URLEncoder.encode(result.get(i).getStreFileNm(),"UTF-8");
								//params+="&" + URLEncoder.encode("bf_file"+i,"UTF-8")+"="+URLEncoder.encode("http://file.ptp.or.kr/portal/","UTF-8")+URLEncoder.encode("BSNS_201704110530200230","UTF-8");
								params+="&" + URLEncoder.encode("bf_file_nm"+i,"UTF-8")+"="+URLEncoder.encode(result.get(i).getOrignlFileNm(),"UTF-8");
							}
							 URL url = new URL("http://www.ptp.or.kr/api/biz_api.php?"+params);
							 //URL url = new URL("http://new.ptp.or.kr/api/biz_api.php?"+params);
							 URLConnection conn = url.openConnection();
							// conn.setUseCaches(false);

							 InputStream is = conn.getInputStream();
							 Scanner scan = new Scanner(is);
							 while(scan.hasNext()){
								 String str = scan.nextLine();
								 System.out.println(str+"-----");
							 }

							 scan.close();
						}catch(Exception e){

						}
						//지원사업공고 결재완료시 php로 값넘김 끝

						break;
					case "SP_TNDTICNSULHIST": // 수요조사
						/*
						 * 결재상신코드 변경
						 * 01 작성, 02 상신, 03 반려, 04 결재완료
						 */

						TbDtiVO tbDtiVO = new TbDtiVO();
						tbDtiVO.setSanctnCode("04");
						tbDtiVO.setDtiStatusCd("BS002");
						tbDtiVO.setDtiSeq(new BigDecimal((String) param.get("DTI_SEQ")));
						approvalOtherDao.updateTbDti(tbDtiVO);
						break;
					}
				}
			}
		}
	}

	/**
	 * 기안된 첨부문서를 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 */
	@Override
	public void updateDraftingFile(CnsulVO cnsulVO) throws Exception {
		// 품의 제목, 첨부파일, 상신일 수정
		dao.updateCnsulFile(cnsulVO);

		// 품의 상신일 수정
		dao.updateDraftingSanctn(cnsulVO);

		// 품의 결재일 수정
		if (cnsulVO.getSanctnHistList() != null) { // 결재 히스토리
			for(SanctnHist hist : cnsulVO.getSanctnHistList()) {
				hist.setCnsulId(cnsulVO.getCnsulId());
				hist.setSanctnId(cnsulVO.getSanctnId());
				dao.updateDraftingSanctnHist(hist);
			}
		}

		if (cnsulVO.getDtCnsul() != null) { // 국내출장품의서
			DtCnsul dtCnsul = cnsulVO.getDtCnsul();
			dtCnsul.setCnsulId(cnsulVO.getCnsulId());
			dao.updateDraftingDtCnsul(dtCnsul);
			if(dtCnsul.getDtCnsulDetailList() != null && dtCnsul.getDtCnsulDetailList().size() > 0) {
				for(DtCnsulDetail detail : dtCnsul.getDtCnsulDetailList()) {
					detail.setCnsulId(cnsulVO.getCnsulId());
					dao.updateDraftingDtCnsulDetail(detail);
				}
			}
		}

		if (cnsulVO.getBtResult() != null) { // 출장복명서
			BtResult btResult = cnsulVO.getBtResult();
			btResult.setCnsulId(cnsulVO.getCnsulId());
			dao.updateDraftingBtResult(btResult);
		}
	}

	/**
	 * 기안문서 정보를 조회한다.
	 * @param cnsulVO
	 * @throws Exception
	 */
	public CnsulVO selectDrafting(CnsulVO cnsulVO) throws Exception {
		return dao.selectCnsul(cnsulVO);
	}

	/**
	 * 상신한 기안문을 취소한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateDraftingCancel(CnsulVO cnsulVO) throws Exception {
		if ("전표관리양식".equals(cnsulVO.getDocFormVO().getFormTyNm())) { //보류
			/*
			 * 결재상신코드 변경 (DZICUBE > DB > 전표관리)
			 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
			 */
			FundVO fundVO = new FundVO();
			TbLocalfundVO localfundVO = new TbLocalfundVO();

			String ApproKeys = approvalOtherDao.selectFund(cnsulVO);

			List<String> approKeyTempList = new ArrayList<String>();

			String[] approKey = (ApproKeys).split(",");
			for (int i = 0, n = approKey.length; i < n; i++) {
				approKeyTempList.add(approKey[i]);
			}

			fundVO.setApproState("3");
			fundVO.setApproKeyList(approKeyTempList);
//			fundDAO.updateInNotApproFund(fundVO);

			/*
			 * 결재상신코드 변경 (전표관리)
			 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
			 */
			localfundVO.setApproState("3");
			localfundVO.setApproKeyList(approKeyTempList);
			approvalOtherDao.updateFund(localfundVO);
		}

		dao.updateCnsul(cnsulVO);
	}

	/**
	 * 결재이력 및 결재이력상세 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectSanctnHist(CnsulVO cnsulVO) throws Exception {
		return dao.selectSanctnHist(cnsulVO);
	}

	/**
	 * 상위 문서 결재이력 및 결재이력상세 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectSanctnPrevHist(CnsulVO cnsulVO) throws Exception {
		return dao.selectSanctnPrevHist(cnsulVO);
	}

	/**
	 * 결재이력 본인(겸직자포함) 상세 정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체 cnsulId, docForm.tableName
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectSanctnMeHist(CnsulVO cnsulVO) throws Exception {
		return dao.selectSanctnMeHist(cnsulVO);
	}

	/**
	 * 상신취소여부를 판단한다.(아무도 결재를 하지 않은 상태 일때)
	 * @param cnsulVO cnsulId : 품의정보ID
	 * @return 0 상신취소가능 1이상이면 상신취소불가
	 * @throws Exception
	 */
	public int isApprovalCancel(CnsulVO cnsulVO) throws Exception {
		return dao.isApprovalCancel(cnsulVO);
	}

	/**
	 * 파일에 대한 상세정보를 조회한다.
	 * @param fileVO 파일정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	@Override
	public FileVO selectFileInf(FileVO fileVO) throws Exception {
		return dao.selectFileInf(fileVO);
	}

	/**
	 * 품의정보ID로 파일에 대한 상세정보를 조회한다.
	 * @param cnsulVO 품의정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public FileVO selectFileInfWithCnsul(CnsulVO cnsulVO) throws Exception {
		return dao.selectFileInfWithCnsul(cnsulVO);
	}

	/**
	 * 품의정보ID로 파일에 대한 상세정보를 조회한다.(첨부파일)
	 * @param cnsulVO 품의정보가 담긴 객체
	 * @return FileVO 파일정보가 담긴 객체
	 * @throws Exception
	 */
	public List<FileVO> selectAtchFileInfWithCnsul(CnsulVO cnsulVO) throws Exception {
		return dao.selectAtchFileInfWithCnsul(cnsulVO);
	}

	/**
	 * 결재자선정보를 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return List
	 * @throws Exception
	 */
	@Override
	public List<?> selectSanctnerLnList(SanctnVO sanctnVO) throws Exception {
		return dao.selectSanctnerLnList(sanctnVO);
	}

	/**
	 * 결재정보를 등록한다.
	 * @param SanctnVO 결재정보가 담긴 객체
	 * @throws Exception
	 */
	@Override
	public String insertSanctn(SanctnVO sanctnVO) throws Exception {
		String sanctnId = sanctnIdGnrService.getNextStringId();
		sanctnVO.setSanctnId(sanctnId);
		dao.insertSanctn(sanctnVO);

		for (SanctnerLnVO sanctnerLnVO : sanctnVO.getSanctnerLnList()) {
			sanctnerLnVO.setSanctnId(sanctnId);
			/*if ("공석".equals(sanctnerLnVO.getUserNm())) {
				sanctnerLnVO.setSanctnTy("VACANCY");
			}*/
			dao.insertSanctnerLn(sanctnerLnVO);
		}
		return sanctnId;
	}

	/**
	 * 결재정보를 수정한다.(삭제)
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateSanctn(SanctnVO sanctnVO) throws Exception {
		dao.updateSanctn(sanctnVO);
	}

	/**
	 * 결재정보를 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return
	 * @throws Exception
	 */
	public SanctnVO selectSanctn(SanctnVO sanctnVO) throws Exception {
		return dao.selectSanctn(sanctnVO);
	}

	/**
	 * 결재정보 목록을 가져온다.
	 * @param sanctnVO 결재정보가 담긴 객체
	 * @return
	 * @throws Exception
	 */
	public List<SanctnVO> selectSanctnList(SanctnVO sanctnVO) throws Exception {
		return dao.selectSanctnList(sanctnVO);
	}

	/**
	 * 결재이력 정보 목록을 조회한다.
	 * @param cnsulVO cnsulId : 품의정보id
	 * @return
	 * @throws Exception
	 */
	public List<Map<String, Object>> selectApprovalHistory(CnsulVO cnsulVO) throws Exception {
		return dao.selectApprovalHistory(cnsulVO);
	}

	/**
	 * 왼쪽 메뉴 badge 표시 정보 조회
	 * @param loginVO
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectMenuTotCnt(LoginVO loginVO) throws Exception {
		return dao.selectMenuTotCnt(loginVO);
	}

	/**
	 * 품의공유정보를 등록 수정한다.
	 * @param cnsulCnrs
	 * @throws Exception
	 */
	public void updateCnsulCnrs(CnsulCnrs cnsulCnrs) throws Exception {
		dao.updateCnsulCnrs(cnsulCnrs);
	}

	/**
	 * 품의를 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateCnsul(CnsulVO cnsulVO) throws Exception {
		dao.updateCnsul(cnsulVO);
	}

	/**
	 * 수신함에서 결재이력에서 반려 상태값만 수정한다.
	 * @param cnsulVO 품의 정보가 담긴 객체
	 * @throws Exception
	 */
	public void updateSantcnHamPrevHist(SanctnHist sanctnHist) throws Exception {
		dao.updateSantcnHamPrevHist(sanctnHist);
	}

	/**
	 * 결재양식에 대한 마지막 결재 정보를 조회한다.
	 * @param cnsulVO applcntId, docFormId
	 * @return
	 * @throws Exception
	 */
	public String selectAutoSanctn(CnsulVO cnsulVO) throws Exception {
		return dao.selectAutoSanctn(cnsulVO);
	}

	/**
	 * 문서번호를 생성한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public CnsulVO selectCnsulDocNo(CnsulVO cnsulVO) throws Exception {
		return dao.selectCnsulDocNo(cnsulVO);
	}

	/**
	 * 문서번호를 생성한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public CnsulVO selectCnsulDocNoNaming(CnsulVO cnsulVO) throws Exception {
		return dao.selectCnsulDocNoNaming(cnsulVO);
	}

	/**
	 * 임시저장문서를 삭제한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public void deleteCnsul(CnsulVO cnsulVO) throws Exception { // 양식 데이터 삭제
		// 국내출장품의서
		DtCnsul dtCnsul = new DtCnsul();
		dtCnsul.setCnsulId(cnsulVO.getCnsulId());
		dao.deleteDtCnsulDetail(dtCnsul);
		dao.deleteDtCnsul(cnsulVO);

		// 해외출장품의서
		dao.deleteBtCnsul(cnsulVO);

		// 출장복명서
		BtResult btResult = new BtResult();
		btResult.setCnsulId(cnsulVO.getCnsulId());
		dao.deleteBtResultDetail(btResult);
		dao.deleteBtResult(cnsulVO);

		// 초과근무명령서
		OtoCnsul otoCnsul = new OtoCnsul();
		otoCnsul.setCnsulId(cnsulVO.getCnsulId());
		dao.deleteOtoCnsulDetail(otoCnsul);
		dao.deleteOtoCnsul(cnsulVO);

		// 초과근무내역서
		OtsCnsul otsCnsul = new OtsCnsul();
		otsCnsul.setCnsulId(cnsulVO.getCnsulId());
		dao.deleteOtsCnsulDetail(otsCnsul);
		dao.deleteOtsCnsul(cnsulVO);

		// 교육신청서
		EduCnsul eduCnsul = new EduCnsul();
		eduCnsul.setCnsulId(cnsulVO.getCnsulId());
		dao.deleteEduCnsulDetail(eduCnsul);
		dao.deleteEduCnsul(cnsulVO);

		// 검사조서
		dao.deleteErCnsul(cnsulVO);

		// 결재이력
		SanctnHist hist = new SanctnHist();
		hist.setCnsulId(cnsulVO.getCnsulId());
		dao.deleteSanctnHist(hist);

		// 품의정보
		dao.deleteCnsul(cnsulVO);

		// 전표관리
		if (cnsulVO.getDocFormVO() != null && "전표관리양식".equals(cnsulVO.getDocFormVO().getFormTyNm())) { //보류
			/*
			 * 결재상신코드 변경 (DZICUBE > DB > 전표관리)
			 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
			 */
			FundVO fundVO = new FundVO();
			TbLocalfundVO localfundVO = new TbLocalfundVO();

			String ApproKeys = approvalOtherDao.selectFund(cnsulVO);

			List<String> approKeyTempList = new ArrayList<String>();

			String[] approKey = (ApproKeys).split(",");
			for (int i = 0, n = approKey.length; i < n; i++) {
				approKeyTempList.add(approKey[i]);
			}

			fundVO.setApproState("4");
			fundVO.setApproKeyList(approKeyTempList);
//			fundDAO.updateInNotApproFund(fundVO);

			/*
			 * 결재상신코드 변경 (전표관리)
			 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
			 */
			/*localfundVO.setApproKeyList(approKeyTempList);
			approvalOtherDao.deleteFund(localfundVO);*/

			/*
			 * 결재상신코드 변경 (전표관리)
			 * 0 진행, 1 결재완료, 2 미상신, 3 보류, 4 반려
			 */
			localfundVO.setApproState("2");
			localfundVO.setApproKeyList(approKeyTempList);
			approvalOtherDao.updateFund(localfundVO);
		}
	}

	/**
	 * 특정한 양식으로 기안문 작성시 필요한 데이터를 조회한다.
	 * @param param
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectDraftingTargetData(Map<String, Object> param) throws Exception {
		String formTyNm = (String) param.get("formTyNm");
		StringBuilder sql = new StringBuilder();
		switch (formTyNm) {
		case "공고정보양식":
			sql.append("SELECT * FROM TB_SDRSPBLANC \n");
			sql.append("WHERE PBLANC_SEQ = \n");

			param.put("sql", sql);
			param.put("seq", param.get("pblancseq"));
			break;
		case "지원사업공고양식":
			sql.append("SELECT * FROM TB_SPMGBSNSPBLANC \n");
			sql.append("WHERE BSNS_PBLANC = \n");

			param.put("sql", sql);
			param.put("seq", param.get("bsnsPblanc"));
			break;
		case "수요조사양식":
			sql.append("SELECT * FROM TB_DTI \n");
			sql.append("WHERE DTI_SEQ = \n");

			param.put("sql", sql);
			param.put("seq", param.get("dtiSeq"));
			break;
		case "공문접수양식":
			sql.append("SELECT * FROM SP_TNODREQUEST \n");
			sql.append("WHERE ODR_ID = \n");

			param.put("sql", sql);
			param.put("seq", param.get("odrId"));
			break;
		case "재직증명서양식":
		case "경력증명서양식":
		case "위임장":
			sql.append("SELECT * FROM SP_TNCERTIFICATE \n");
			sql.append("WHERE CFC_ID = \n");

			param.put("sql", sql);
			param.put("seq", param.get("cfcId"));
			break;
		default:
			break;
		}
		return dao.selectDraftingTargetData(param);
	}

	/**
	 * 특정한 양식으로 기안문 작성시 필요한 데이터를 상세 조회한다. (전표관리 묶음상신 전용)
	 * @param param
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectDraftingTargetFundDetail(Map<String, Object> param) throws Exception {
		FundVO fundVO = new FundVO();
		String formTyNm = (String) param.get("formTyNm");

		Map<String, Object> map = new HashMap<String, Object>();

		if ("전표관리양식".equals(formTyNm)) {
			String[] approKey = ((String) param.get("approKey")).split(",");
			for (int i = 0, n = approKey.length; i < n; i++) {
				String key = approKey[i];
				fundVO.setApproKey(key);
//				map.put(key, fundDAO.selectFundDetail(fundVO));
			}
		}
		return map;
	}

	/**
	 * 메인화면에 보여주기 위한 카운팅을 구한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public Integer selectMainApprovalCnt(CnsulVO cnsulVO) throws Exception {
		return dao.selectMainApprovalCnt(cnsulVO);
	}

	/**
	 * 메인화면에 보여주기 위한 전자결재 목록 정보를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectMainApprovalList(CnsulVO cnsulVO) throws Exception {
		return dao.selectMainApprovalList(cnsulVO);
	}

	// //////////////////////////////////폼양식///////////////////////////////////

	/**
	 * 폼양식(국내출장품의서) 데이터를 조회한다.
	 * @param dtCnsul
	 * @return
	 * @throws Exception
	 */
	public DtCnsul selectDtCnsul(CnsulVO cnsulVO) throws Exception {
		return dao.selectDtCnsul(cnsulVO);
	}

	/**
	 * 품의서에 대한 폼양식명을 조회한다.(접수문서일 경우 수신문서의 폼양식명을 조회)
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public String selectDocFormCnsulAndRecver(CnsulVO cnsulVO) throws Exception {
		return dao.selectDocFormCnsulAndRecver(cnsulVO);
	}

	/**
	 * 출장복명서에 필요한 출장품의서 정보를 가져온다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectDtCnsulList(CnsulVO cnsulVO) throws Exception {
		return dao.selectDtCnsulList(cnsulVO);
	}

	/**
	 * 폼양식(출장복명서) 데이터를 조회한다.
	 * @param dtCnsul
	 * @return
	 * @throws Exception
	 */
	public BtResult selectBtResult(CnsulVO cnsulVO) throws Exception {
		return dao.selectBtResult(cnsulVO);
	}

	/**
	 * 폼양식(초과근무명령서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public OtoCnsul selectOtoCnsul(CnsulVO cnsulVO) throws Exception {
		return dao.selectOtoCnsul(cnsulVO);
	}

	/**
	 *
	 * 초과근무내역서에 필요한 초과근무명령서 정보를 가져온다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public List<CnsulVO> selectOtoCnsulList(CnsulVO cnsulVO) throws Exception {
		return dao.selectOtoCnsulList(cnsulVO);
	}

	/**
	 * 폼양식(초과근무내역서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public OtsCnsul selectOtsCnsul(CnsulVO cnsulVO) throws Exception {
		return dao.selectOtsCnsul(cnsulVO);
	}

	/**
	 * 폼양식(검사조서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public ErCnsul selectErCnsul(CnsulVO cnsulVO) throws Exception {
		return dao.selectErCnsul(cnsulVO);
	}

	/**
	 * 폼양식(교육신청서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public EduCnsul selectEduCnsul(CnsulVO cnsulVO) throws Exception {
		return dao.selectEduCnsul(cnsulVO);
	}

	/**
	 * 폼양식(해외출장품의서) 데이터를 조회한다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public BtCnsul selectBtCnsul(CnsulVO cnsulVO) throws Exception {
		return dao.selectBtCnsul(cnsulVO);
	}

	/**
	 * 프로필에 사용되는 전자결재 정보(국내출장, 해외출장, 초과근무)
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectCnsulProfile(String esntlId) throws Exception {
		Map<String, Object> result = new HashMap<String, Object>();
		result.put("dtCnsulList", dao.selectDtCnsulProfile(esntlId));
		result.put("btCnsulList", dao.selectBtCnsulProfile(esntlId));
		result.put("otoCnsulList", dao.selectOtoCnsulProfile(esntlId));
		return result;
	}

	/**
	 * 겸직부서 및 하위 부서의 목록 정보를 조회한다.
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public List<LoginVO> selectAuthorCheckHiddenForOrgnzt(String esntlId, String author) throws Exception {
		return dao.selectAuthorCheckHiddenForOrgnzt(esntlId, author);
	}

	/**
	 * 기안문서 조회한다.
	 * @param cnsulId
	 * @return
	 * @throws Exception
	 */
	public LoginVO selectDraftCnsul(String cnsulId) throws Exception {
		return dao.selectDraftCnsul(cnsulId);
	}

	/**
	 * 기안자 정보를 조회한다.
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public LoginVO selectDraftDate(String esntlId) throws Exception {
		return dao.selectDraftDate(esntlId);
	}

	/**
	 * 전표관리 ID값을 가져온다.
	 * @param cnsulVO
	 * @return
	 * @throws Exception
	 */
	public String selectApproKey(CnsulVO cnsulVO) throws Exception {
		return approvalOtherDao.selectFund(cnsulVO);
	}
}
