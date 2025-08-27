package egovframework.com.eplatform.gscc.web;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import egovframework.com.cmm.ComDefaultCodeVO;
import egovframework.com.cmm.ComDefaultVO;
import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.CmmnDetailCode;
import egovframework.com.cmm.service.EgovCmmUseService;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.cmm.util.SubWidthReplace;
import egovframework.com.uss.olp.qmc.service.QustnrManageVO;
import egovframework.com.uss.olp.qri.service.EgovQustnrRespondInfoService;
import egovframework.com.uss.olp.qri.service.QustnrRespondInfoVO;
import egovframework.com.uss.olp.qri.web.EgovQustnrRespondInfoController;
import egovframework.com.uss.olp.qrm.service.EgovQustnrRespondManageService;
import egovframework.com.uss.olp.qrm.service.QustnrRespondManageVO;
import egovframework.com.utl.fcc.service.EgovStringUtil;
import egovframework.rte.fdl.property.EgovPropertyService;
import egovframework.rte.ptl.mvc.tags.ui.pagination.PaginationInfo;

@Controller
public class GsccContextController {

	private static final Logger LOGGER = LoggerFactory.getLogger(EgovQustnrRespondInfoController.class);

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	/** EgovQustnrRespondInfoService */
	@Resource(name = "egovQustnrRespondInfoService")
	private EgovQustnrRespondInfoService egovQustnrRespondInfoService;

	/** EgovCmmUseService */
	@Resource(name = "EgovCmmUseService")
	private EgovCmmUseService cmmUseService;

	@Resource(name = "egovQustnrRespondManageService")
	private EgovQustnrRespondManageService egovQustnrRespondManageService;

	@Resource(name = "SubWidthReplace")
	private SubWidthReplace subWidthReplace;

	/**
	 * 설문조사 전체 통계를 조회한다.
	 * 
	 * @param searchVO
	 * @param request
	 * @param commandMap
	 * @param model
	 * @return "egovframework/eplatform/gscc/context/qustr"
	 * @throws Exception
	 */
	@RequestMapping(value = "/eplatform/gscc/context/qustr.do")
	public String qustr(@ModelAttribute("searchVO") ComDefaultVO searchVO,
			HttpServletRequest request,
			HttpServletResponse response,
			@RequestParam Map<?, ?> commandMap,
    		ModelMap model) throws Exception {

		
		/** EgovPropertyService.sample */
    	searchVO.setPageUnit(propertiesService.getInt("pageUnit"));
    	searchVO.setPageSize(propertiesService.getInt("pageSize"));

    	/** pageing */
    	PaginationInfo paginationInfo = new PaginationInfo();
		paginationInfo.setCurrentPageNo(searchVO.getPageIndex());
		paginationInfo.setRecordCountPerPage(searchVO.getPageUnit());
		paginationInfo.setPageSize(searchVO.getPageSize());

		searchVO.setFirstIndex(paginationInfo.getFirstRecordIndex());
		searchVO.setLastIndex(paginationInfo.getLastRecordIndex());
		searchVO.setRecordCountPerPage(paginationInfo.getRecordCountPerPage());
		
		Map<String, Object> searchMap = new HashMap<String, Object>();
		searchMap.put("searchVO", searchVO);
		searchMap.put("QUSTNR_TMPLAT_ID", "QTMPLA_0000000000021");
		
        List<QustnrManageVO> sampleList = (List<QustnrManageVO>) egovQustnrRespondInfoService.selectQustnrRespondInfoManageList(searchMap);
        int totCnt = egovQustnrRespondInfoService.selectQustnrRespondInfoManageListCnt(searchMap);
        paginationInfo.setTotalRecordCount(totCnt);
        model.addAttribute("resultList", sampleList);

        model.addAttribute("searchKeyword", commandMap.get("searchKeyword") == null ? "" : (String)commandMap.get("searchKeyword"));
        model.addAttribute("searchCondition", commandMap.get("searchCondition") == null ? "" : (String)commandMap.get("searchCondition"));

        model.addAttribute("paginationInfo", paginationInfo);
        
        Boolean isAuthenticated = EgovUserDetailsHelper.isAuthenticated();
        model.addAttribute("isAuthenticated", isAuthenticated);

		
		return "egovframework/eplatform/gscc/context/qustr";

	}

	/**
	 * 설문조사(설문등록)를 등록한다.
	 * 
	 * @param searchVO
	 * @param commandMap
	 * @param model
	 * @return "egovframework/eplatform/gscc/context/qustrRegist"
	 * @throws Exception
	 */
	@SuppressWarnings({ "rawtypes", "unchecked" })
	@RequestMapping(value = "/eplatform/gscc/context/qustrRegist.do")
	public String egovQustnrRespondInfoManageRegist(@ModelAttribute("searchVO") ComDefaultVO searchVO, @RequestParam Map commandMap, ModelMap model) throws Exception {
		// 0. Spring Security 사용자권한 처리
		LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		// if(loginVO != null)
		// isAuthenticated = loginVO.isHomepageAdmin();
		// if(!isAuthenticated) {
		// model.addAttribute("message",
		// egovMessageSource.getMessage("fail.common.login"));
		// return "egovframework/com/uat/uia/EgovLoginUsr";
		// }

		// 로그인 객체 선언

		if (loginVO == null) {
			loginVO = new LoginVO();
		}

		String sLocationUrl = "egovframework/eplatform/gscc/context/qustrRegist";

		String sCmd = commandMap.get("cmd") == null ? "" : (String) commandMap.get("cmd");
		LOGGER.info("cmd => {}", sCmd);

		// 성별코드조회
		ComDefaultCodeVO voComCode = new ComDefaultCodeVO();
		voComCode.setCodeId("COM014");
		List<CmmnDetailCode> listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode014", listComCode);

		// 직업코드조회
		voComCode.setCodeId("COM034");
		listComCode = cmmUseService.selectCmmCodeDetail(voComCode);
		model.addAttribute("comCode034", listComCode);

		if (sCmd.equals("save")) {

			// 설문조사 처리 START
			String sKey = "";
			String sVal = "";
			for (Object key : commandMap.keySet()) {

				sKey = key.toString();

				// 설문문항정보 추출
				if (sKey.length() > 6 && sKey.substring(0, 6).equals("QQESTN")) {

					// 설문조사 등록
					// 객관식 답안 처리
					if (commandMap.get("TY_" + key).equals("1")) {

						if (commandMap.get(key) instanceof String) {
							sVal = (String) commandMap.get(key);

							QustnrRespondInfoVO qustnrRespondInfoVO = new QustnrRespondInfoVO();

							qustnrRespondInfoVO.setQestnrTmplatId((String) commandMap.get("qestnrTmplatId"));
							qustnrRespondInfoVO.setQestnrId((String) commandMap.get("qestnrId"));
							qustnrRespondInfoVO.setQestnrQesitmId(sKey);
							qustnrRespondInfoVO.setQustnrIemId(sVal);

							qustnrRespondInfoVO.setRespondAnswerCn("");

							qustnrRespondInfoVO.setRespondNm((String) commandMap.get("respondNm"));
							qustnrRespondInfoVO.setEtcAnswerCn((String) commandMap.get("ETC_" + sVal));

							qustnrRespondInfoVO.setFrstRegisterId(loginVO.getUniqId());
							qustnrRespondInfoVO.setLastUpdusrId(loginVO.getUniqId());

							egovQustnrRespondInfoService.insertQustnrRespondInfo(qustnrRespondInfoVO);
						} else {
							String[] arrVal = (String[]) commandMap.get(key);
							for (int g = 0; g < arrVal.length; g++) {
								// ("QQESTN arr :" + arrVal[g]);
								QustnrRespondInfoVO qustnrRespondInfoVO = new QustnrRespondInfoVO();

								qustnrRespondInfoVO.setQestnrTmplatId((String) commandMap.get("qestnrTmplatId"));
								qustnrRespondInfoVO.setQestnrId((String) commandMap.get("qestnrId"));
								qustnrRespondInfoVO.setQestnrQesitmId(sKey);
								qustnrRespondInfoVO.setQustnrIemId(arrVal[g]);

								qustnrRespondInfoVO.setRespondAnswerCn("");

								qustnrRespondInfoVO.setRespondNm((String) commandMap.get("respondNm"));
								qustnrRespondInfoVO.setEtcAnswerCn((String) commandMap.get("ETC_" + arrVal[g]));

								qustnrRespondInfoVO.setFrstRegisterId(loginVO.getUniqId());
								qustnrRespondInfoVO.setLastUpdusrId(loginVO.getUniqId());

								egovQustnrRespondInfoService.insertQustnrRespondInfo(qustnrRespondInfoVO);
							}
						}

						// 주관식 답안 처리
					} else if (commandMap.get("TY_" + key).equals("2")) {
						QustnrRespondInfoVO qustnrRespondInfoVO = new QustnrRespondInfoVO();

						qustnrRespondInfoVO.setQestnrTmplatId((String) commandMap.get("qestnrTmplatId"));
						qustnrRespondInfoVO.setQestnrId((String) commandMap.get("qestnrId"));
						qustnrRespondInfoVO.setQestnrQesitmId(sKey);
						qustnrRespondInfoVO.setQustnrIemId(null);

						qustnrRespondInfoVO.setRespondAnswerCn((String) commandMap.get(sKey));

						qustnrRespondInfoVO.setRespondNm((String) commandMap.get("respondNm"));
						qustnrRespondInfoVO.setEtcAnswerCn(null);

						qustnrRespondInfoVO.setFrstRegisterId(loginVO.getUniqId());
						qustnrRespondInfoVO.setLastUpdusrId(loginVO.getUniqId());

						egovQustnrRespondInfoService.insertQustnrRespondInfo(qustnrRespondInfoVO);
					}

				}
			}

			// 설문응답자 처리
			QustnrRespondManageVO qustnrRespondManageVO = new QustnrRespondManageVO();

			qustnrRespondManageVO.setQestnrId((String) commandMap.get("qestnrId"));
			qustnrRespondManageVO.setQestnrTmplatId((String) commandMap.get("qestnrTmplatId"));

			qustnrRespondManageVO.setSexdstnCode((String) commandMap.get("sexdstnCode"));
			qustnrRespondManageVO.setOccpTyCode((String) commandMap.get("occpTyCode"));
			qustnrRespondManageVO.setBrth((String) commandMap.get("brth"));
			qustnrRespondManageVO.setRespondNm((String) commandMap.get("respondNm"));

			qustnrRespondManageVO.setFrstRegisterId(loginVO.getUniqId());
			qustnrRespondManageVO.setLastUpdusrId(loginVO.getUniqId());
			egovQustnrRespondManageService.insertQustnrRespondManage(qustnrRespondManageVO);

			String ReusltScript = "";

			ReusltScript += "<script type='text/javaScript' language='javascript'>";
			ReusltScript += "alert(' 설문참여에 응해주셔서 감사합니다!  ');";
			ReusltScript += "</script>";

			model.addAttribute("reusltScript", ReusltScript);
			sLocationUrl = "forward:/eplatform/gscc/context/qustr.do";
		} else {

			if (loginVO.getUniqId() != null) {
				commandMap.put("uniqId", loginVO.getUniqId());
				// 사용자정보
				model.addAttribute("Emplyrinfo", egovQustnrRespondInfoService.selectQustnrRespondInfoManageEmplyrinfo(commandMap));
			}

			// 설문템플릿정보
			model.addAttribute("QustnrTmplatManage", egovQustnrRespondInfoService.selectQustnrTmplatManage(commandMap));

			// 설문정보
			model.addAttribute("Comtnqestnrinfo", egovQustnrRespondInfoService.selectQustnrRespondInfoManageComtnqestnrinfo(commandMap));
			// 문항정보
			model.addAttribute("Comtnqustnrqesitm", egovQustnrRespondInfoService.selectQustnrRespondInfoManageComtnqustnrqesitm(commandMap));
			// 항목정보
			model.addAttribute("Comtnqustnriem", egovQustnrRespondInfoService.selectQustnrRespondInfoManageComtnqustnriem(commandMap));
			// 설문템플릿ID 설정
			model.addAttribute("qestnrTmplatId", commandMap.get("qestnrTmplatId") == null ? "" : (String) commandMap.get("qestnrTmplatId"));
			// 설문지정보ID 설정
			model.addAttribute("qestnrId", commandMap.get("qestnrId") == null ? "" : (String) commandMap.get("qestnrId"));

		}

		return sLocationUrl;
	}
}
