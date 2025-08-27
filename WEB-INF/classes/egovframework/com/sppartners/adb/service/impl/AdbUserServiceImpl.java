package egovframework.com.sppartners.adb.service.impl;

import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.pohangTp.service.TbMainviewVO;
import egovframework.com.pohangTp.service.impl.TbMainviewDAO;
import egovframework.com.sppartners.adb.dao.AdbDeptDAO;
import egovframework.com.sppartners.adb.dao.AdbTreeDAO;
import egovframework.com.sppartners.adb.dao.AdbUserDAO;
import egovframework.com.sppartners.adb.dao.MsgDAO;
import egovframework.com.sppartners.adb.service.AdbTreeService;
import egovframework.com.sppartners.adb.service.AdbUserService;
import egovframework.com.sppartners.adb.vo.AdbCmmnCode;
import egovframework.com.sppartners.adb.vo.AdbCts;
import egovframework.com.sppartners.adb.vo.AdbDeptMvmn;
import egovframework.com.sppartners.adb.vo.AdbPassword;
import egovframework.com.sppartners.adb.vo.AdbTree;
import egovframework.com.sppartners.adb.vo.AdbUser;
import egovframework.com.sppartners.adb.vo.AdbUserVO;
import egovframework.com.sppartners.adb.vo.AdbVcatnUse;
import egovframework.com.sppartners.vcatn.dao.VcatnCreatDAO;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.utl.fcc.service.EgovDateFormat;
import egovframework.com.utl.sim.service.EgovFileScrty;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("adbUserService")
public class AdbUserServiceImpl implements AdbUserService {

	@Resource(name = "adbUserDAO")
	private AdbUserDAO adbUserDAO;

	@Resource(name = "adbTreeDAO")
	private AdbTreeDAO adbTreeDAO;

	@Resource(name = "adbDeptDAO")
	private AdbDeptDAO adbDeptDAO;

//	@Resource(name = "msgDAO")
//	private MsgDAO msgDAO;

	@Resource(name = "tbMainviewDAO")
	private TbMainviewDAO tbMainviewDAO;

	@Resource(name = "vcatnCreatDAO")
	private VcatnCreatDAO vcatnCreatDAO;

	@Resource(name = "adbTreeService")
	private AdbTreeService adbTreeService;

	@Resource(name = "egovUsrCnfrmIdGnrService")
	private EgovIdGnrService adbUserIdGnrService;

	/**
	 * 사용자 등록
	 */
	@Override
	public void insertAdbUser(AdbUser adbUser) throws Exception {
		String nodeId = adbUserIdGnrService.getNextStringId();
		adbUser.setNodeId(nodeId);
		adbUser.setEsntlId(nodeId);

		String password = adbUser.getPassword();
		String pass = EgovFileScrty.encryptPassword(password,
				adbUser.getEmplyrId());
		adbUser.setPassword(pass);

		adbUser.setPasswordCnsr(password);
		adbUserDAO.insertAdbUser(adbUser);
		adbTreeDAO.insertAdbTree(adbUser);

		// 메인화면 셋팅을 위한 초기 설정 DB값 start
		TbMainviewVO tbMainviewVO = new TbMainviewVO();
		tbMainviewVO.setEsntlId(nodeId);
		
		if(adbUser.getAuthor() != null && !adbUser.getAuthor().isEmpty() && adbUser.getAuthor().equals("H")){
			tbMainviewVO.setViewIndex("0,0|0,2|0,6|1,3|1,1|1,7|2,4|2,5|2,8");
			tbMainviewVO.setViewHidden("0-1-0-0-0-1-1-1-1");
			tbMainviewVO.setLeftHidden("1-1-0-1-1-0-1-1-1");	
			tbMainviewVO.setRightHidden("1-1-1");
		}else{			
			tbMainviewVO.setViewIndex("0,0|0,3|0,6|1,1|1,4|1,7|2,2|2,5|2,8");
			tbMainviewVO.setViewHidden("0-0-0-0-0-0-0-0-0");
			tbMainviewVO.setLeftHidden("0-0-0-0-0-0-0-0-0");
			tbMainviewVO.setRightHidden("0-0-0");			
		}		
		
		tbMainviewDAO.insertTbMainview(tbMainviewVO);
		//메인화면 셋팅을 위한 초기 설정 DB값 end

		AdbTree adbTree = adbTreeDAO.selectAdbTree(adbUser.getParentId());
		if (adbTree != null) {
			adbTree.setHasChild("Y");
			adbTreeDAO.updateAdbTree(adbTree);
		}

		// 웹메일 사용자 추가.
//		RestTemplate rt = new RestTemplate();
//		StringBuffer url = new StringBuffer();
//		url.append(EgovProperties.getProperty("webmail.add"));
//		url.append("?user_account=").append(adbUser.getEmplyrId());
//		url.append("&email=").append(adbUser.getEmplyrId()).append("@").append(EgovProperties.getProperty("webmail.domain"));
//		url.append("&pass=").append(password);
//		url.append("&name=").append(adbUser.getUserNm());
//		url.append("&dept_code=").append(adbUser.getOrgnztId());
//		url.append("&role_code=").append(adbUser.getRspofcId());
//		rt.getForObject(url.toString(), String.class);

		// 메신저
//		AdbUserVO adbUserVO = adbUserDAO.selectAdbUser(nodeId);
//		adbUserVO.setPassword(password);
//		
//		msgDAO.insertMsg(adbUserVO);
	}

	/**
	 * 사용자 수정
	 */
	@Override
	public void updateAdbUser(AdbUser adbUser) throws Exception {
		String esntlId = adbUser.getEsntlId();
		AdbUser user = adbUserDAO.selectAdbUser(esntlId);
		String beforeOrgnztId = user.getOrgnztId();
		String nowOrgnztId = adbUser.getOrgnztId();

		// 부서 이동 내역 등록
		adbUser.setParentId(adbUser.getOrgnztId());
		boolean flag = false; // 부서이동 여부.
		if (!beforeOrgnztId.equals(nowOrgnztId)) {
			AdbDeptMvmn adbDeptMvmn = new AdbDeptMvmn();
			adbDeptMvmn.setBeforeOrgnztId(beforeOrgnztId);
			adbDeptMvmn.setNowOrgnztId(nowOrgnztId);
			adbDeptMvmn.setEsntlId(esntlId);
			LoginVO loginUser = (LoginVO) EgovUserDetailsHelper
					.getAuthenticatedUser();
			adbDeptMvmn.setFrstRegisterId(loginUser.getUniqId());
			adbDeptDAO.insertAdbDeptMvmn(adbDeptMvmn);

			// 트리 이동에서 필요한 설정.
			adbUser.setSeq(-1);
			adbUser.setNodeType("user"); // 겸직은 수정할 수 없음.

			flag = true;
		}
		adbUserDAO.updateAdbUser(adbUser);

		AdbCts adbCts = new AdbCts();
		adbCts.setEsntlId(esntlId);
		List<AdbCts> adbCtsList = adbUserDAO.selectAdbCtsList(adbCts);
		if (!adbCtsList.isEmpty()) {
			String userNm = adbUser.getUserNm();
			String systemMail = adbUser.getSystemMail();
			String emailAdres = adbUser.getEmailAdres();
			String offmTelno = adbUser.getOffmTelno();
			String mbtlnum = adbUser.getMbtlnum();
			String houseAdres = adbUser.getHouseAdres();
			String fileId = adbUser.getFileId();
			String offcsId = adbUser.getOffcsId();
			String univNm = adbUser.getUnivNm();
			String se = adbUser.getSe();
			String grdtnDe = adbUser.getGrdtnDe();
			String major = adbUser.getMajor();
			String minor = adbUser.getMinor();
			String brthdy = adbUser.getBrthdy();
			String encpn = adbUser.getEncpn();
			String fxnum = adbUser.getFxnum();
			for (AdbCts cts : adbCtsList) {
				AdbUser u = new AdbUser();
				u.setUserNm(userNm);
				u.setSystemMail(systemMail);
				u.setEmailAdres(emailAdres);
				u.setOffmTelno(offmTelno);
				u.setMbtlnum(mbtlnum);
				u.setHouseAdres(houseAdres);
				u.setEsntlId(cts.getCtsEsntlId());
				u.setFileId(fileId);
				u.setOffcsId(offcsId);
				u.setUnivNm(univNm);
				u.setSe(se);
				u.setGrdtnDe(grdtnDe);
				u.setMajor(major);
				u.setMinor(minor);
				u.setBrthdy(brthdy);
				u.setEncpn(encpn);
				u.setFxnum(fxnum);
				adbUserDAO.updateAdbUser(u);
			}
		}
		
		// 메신저
		AdbUserVO adbUserVO = adbUserDAO.selectAdbUser(esntlId);
//		msgDAO.updateMsg(adbUserVO);
		
		if (flag) {
			adbTreeService.moveAdbTree(adbUser);
		} else {
			AdbTree adbTree = adbTreeDAO.selectAdbTree(adbUser.getEsntlId());
			adbTree.setNodeName(adbUser.getUserNm());
			adbTreeDAO.updateAdbTree(adbTree);
			
			
			// 세션
			LoginVO loginUser = (LoginVO) RequestContextHolder.getRequestAttributes().getAttribute("loginVO", RequestAttributes.SCOPE_SESSION);
			if (loginUser.getUniqId().equals(adbUserVO.getEsntlId())) {
				loginUser.setEmail(adbUserVO.getEmailAdres());
				loginUser.setOfcpsId(adbUserVO.getOfcpsId());
				loginUser.setOfcpsNm(adbUserVO.getOfcpsNm());
				loginUser.setRspofcId(adbUserVO.getRspofcId());
				loginUser.setRspofcNm(adbUserVO.getRspofcNm());
				loginUser.setOrgnztId(adbUserVO.getOrgnztId());
				loginUser.setOrgnztNm(adbUserVO.getOrgnztNm());
				loginUser.setFileId(adbUserVO.getFileId());
				loginUser.setOffcsId(adbUserVO.getOffcsId());
				loginUser.setFxnum(adbUserVO.getFxnum());
				RequestContextHolder.getRequestAttributes().setAttribute("loginVO", loginUser, RequestAttributes.SCOPE_SESSION);
			}
		}
	}

	/**
	 * 사용자 전체 목록 조회
	 */
	@Override
	public List<AdbUserVO> selectAdbUserListAll() throws Exception {
		return adbUserDAO.selectAdbUserListAll();
	}

	/**
	 * 사용자 정보 팝업
	 */
	@Override
	public AdbUserVO selectProfile(AdbUser adbUser) throws Exception {
		return adbUserDAO.selectAdbUser(adbUser.getEsntlId());
	}

	/**
	 * 공통코드 조회
	 */
	@Override
	public List<AdbCmmnCode> selectAdbCmmnCodeList(String codeId)
			throws Exception {
		return adbUserDAO.selectAdbCmmnCodeList(codeId);
	}

	/**
	 * 겸직 목록 조회
	 */
	@Override
	public List<AdbCts> selectAdbCtsList(AdbCts adbCts) throws Exception {
		return adbUserDAO.selectAdbCtsList(adbCts);
	}

	/**
	 * 겸직 등록
	 */
	@Override
	public void insertAdbCts(AdbCts adbCts) throws Exception {
		AdbUser adbUser = adbUserDAO.selectAdbUser(adbCts.getEsntlId());
		String nodeId = adbUserIdGnrService.getNextStringId();
		adbUser.setTreeId("INTERNAL");
		adbUser.setNodeType("user_");

		adbUser.setNodeName(adbUser.getUserNm());

		// 겸직은 로그인 아이디를 날짜로 넣는다.
		String date = EgovDateFormat.formatDateTime(new Date());
		date = date.replaceAll(" ", "");
		adbUser.setEmplyrId(date);

		adbUser.setRspofcId(adbCts.getRspofcId());

		AdbCts cts = adbUserDAO.duplicateCts(adbCts);
		if (cts != null) {
			// 기존에 등록되어 있는 겸직 정보를 되살린다.
			adbUserDAO.updateAdbCtsDeleteAt(cts);
			adbUser.setEsntlId(cts.getCtsEsntlId());
			adbUser.setNodeId(cts.getCtsEsntlId());

			adbUserDAO.updateAdbUserDeleteAt(adbUser);
			adbTreeDAO.deleteAdbTree(adbUser);
		} else {
			adbUser.setNodeId(nodeId);
			adbUser.setEsntlId(nodeId);
			adbUser.setOrgnztId(adbCts.getOrgnztId());

			adbCts.setCtsEsntlId(nodeId);

			adbUserDAO.insertAdbCts(adbCts);
			adbUserDAO.insertAdbUser(adbUser);
		}
		adbUser.setParentId("root");
		adbTreeDAO.insertAdbTree(adbUser);
		adbUser.setSeq(-1);
		adbUser.setParentId(adbCts.getOrgnztId());
		adbTreeService.moveAdbTree(adbUser);
	}

	/**
	 * 겸직 삭제
	 */
	@Override
	public void deleteAdbCts(AdbCts adbCts) throws Exception {
		adbTreeService.deleteAdbTree(adbTreeDAO.selectAdbTree(adbCts
				.getCtsEsntlId()));
		adbUserDAO.deleteAdbCts(adbCts);
	}

	/**
	 * 사용자 패스워드 변경
	 */
	@Override
	public void updatePassword(AdbPassword adbPassword) throws Exception {
		String password = adbPassword.getPassword();
		String pass = EgovFileScrty.encryptPassword(password,
				adbPassword.getEmplyrId());
		adbPassword.setPassword(pass);
		adbPassword.setPasswordCnsr(password);
		adbUserDAO.updatePassword(adbPassword);
		
		// 웹메일 패스워드 변경.
//		RestTemplate rt = new RestTemplate();
//		StringBuffer url = new StringBuffer();
//		url.append(EgovProperties.getProperty("webmail.pass"));
//		url.append("?user_account=").append(adbPassword.getEmplyrId());
//		url.append("&new_pass=").append(password);
//		rt.getForObject(url.toString(), String.class);

		// 메신저
//		AdbUserVO adbUserVO = adbUserDAO.selectAdbUser(adbPassword.getEsntlId());
//		adbUserVO.setPassword(password);
//		msgDAO.updateMsgPassword(adbUserVO);
	}

	/**
	 * 휴가 사용 조회
	 */
	@Override
	public Map<String, Object> selectVcatnUse(AdbVcatnUse adbVcatnUse)
			throws Exception {
		Map<String, Object> map = new HashMap<String, Object>();
		List<AdbVcatnUse> resultList = adbUserDAO.selectVcatnUse(adbVcatnUse);
		float useTotal = 0;
		for (AdbVcatnUse a : resultList) {
			useTotal += Float.parseFloat(a.getUseDaycnt());
		}
		VcatnCreat vcatnCreat = new VcatnCreat();
		vcatnCreat.setEsntlId(adbVcatnUse.getEsntlId());
		Calendar cal = Calendar.getInstance();
		vcatnCreat.setUseYear(String.valueOf(cal.get(java.util.Calendar.YEAR)));
		
		String vcatnCancelDayCnt = vcatnCreatDAO.selectVcatnCancelDaycnt(vcatnCreat);
		
		float cancelDay = 0;
		if( vcatnCancelDayCnt != null ) {
			cancelDay = Float.parseFloat(vcatnCancelDayCnt);
		}
		
		float vcatnCreatDayCnt = vcatnCreatDAO.selectVcatnCreatDayCnt(vcatnCreat);
		map.put("creatTotal", vcatnCreatDayCnt);
		map.put("useTotal", useTotal);
		map.put("cancelTotal", cancelDay);
		map.put("resultList", resultList);
		return map;
	}

}
