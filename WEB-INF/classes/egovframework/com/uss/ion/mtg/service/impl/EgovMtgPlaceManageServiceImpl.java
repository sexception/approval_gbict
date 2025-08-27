/**
 * 개요
 * - 회의실관리에 대한 ServiceImpl 클래스를 정의한다.
 *
 * 상세내용
 * - 회의실관리에 대한 등록, 수정, 삭제, 조회, 반영확인 기능을 제공한다.
 * - 회의실관리의 조회기능은 목록조회, 상세조회로 구분된다.
 * @author 이용
 * @version 1.0
 * @created 06-15-2010 오후 2:08:56
 */

package egovframework.com.uss.ion.mtg.service.impl;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.mail.MailSender;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.stereotype.Service;

import egovframework.com.sppartners.adb.dao.AdbUserDAO;
import egovframework.com.sppartners.adb.vo.AdbUserVO;
import egovframework.com.uss.ion.mtg.service.EgovMtgPlaceManageService;
import egovframework.com.uss.ion.mtg.service.MtgPlaceAtdrnVO;
import egovframework.com.uss.ion.mtg.service.MtgPlaceFxtrs;
import egovframework.com.uss.ion.mtg.service.MtgPlaceFxtrsVO;
import egovframework.com.uss.ion.mtg.service.MtgPlaceManage;
import egovframework.com.uss.ion.mtg.service.MtgPlaceManageVO;
import egovframework.com.uss.ion.mtg.service.MtgPlaceResve;
import egovframework.com.utl.fcc.service.EgovStringUtil;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;


@Service("egovMtgPlaceManageService")
public class EgovMtgPlaceManageServiceImpl extends EgovAbstractServiceImpl implements EgovMtgPlaceManageService {

	@Resource(name="mtgPlaceManageDAO")
    private MtgPlaceManageDAO mtgPlaceManageDAO;

    /** ID Generation */
	@Resource(name="egovMtgPlaceManageIdGnrService")
	private EgovIdGnrService idgenService;
	
	/** ID Generation */
	@Resource(name="egovMtgPlaceExtrlAtdrnIdGnrService")
	private EgovIdGnrService idgenExtrlAtdrnService;
	
	/** ID Generation */
	@Resource(name="egovMtgPlaceInnerAtdrnIdGnrService")
	private EgovIdGnrService idgenInnerAtdrnService;
	
    /** ID Generation */
	@Resource(name="egovMtgPlaceResveIdGnrService")
	private EgovIdGnrService idgenResveService;
	
	@Resource(name = "adbUserDAO")
	private AdbUserDAO adbUserDAO;
	
	@Resource(name="EMSMailSender")
	private MailSender emsMailSender;

	/**
	 * 회의실관리정보를 관리하기 위해 등록된 회의실관리 목록을 조회한다.
	 * @param mtgPlaceManageVO - 회의실관리 VO
	 * @return List - 회의실관리 목록
	 */
	@Override
	public List<MtgPlaceManageVO> selectMtgPlaceManageList(MtgPlaceManageVO mtgPlaceManageVO) throws Exception{
		return mtgPlaceManageDAO.selectMtgPlaceManageList(mtgPlaceManageVO);
	}

	/**
	 * 회의실관리목록 총 갯수를 조회한다.
	 * @param mtgPlaceManageVO - 회의실관리 VO
	 * @return int - 회의실관리 카운트 수
	 */
	@Override
	public int selectMtgPlaceManageListTotCnt(MtgPlaceManageVO mtgPlaceManageVO) throws Exception {
		return mtgPlaceManageDAO.selectMtgPlaceManageListTotCnt(mtgPlaceManageVO);
	}

	/**
	 * 등록된 회의실관리의 상세정보를 조회한다.
	 * @param mtgPlaceManageVO - 회의실관리 VO
	 * @return MtgPlaceManageVO - 회의실관리 VO
	 */
	@Override
	public MtgPlaceManage selectMtgPlaceManage(MtgPlaceManageVO mtgPlaceManageVO) throws Exception {
		return mtgPlaceManageDAO.selectMtgPlaceManage(mtgPlaceManageVO);
	}

	/**
	 * 회의실관리정보를 신규로 등록한다.
	 * @param mtgPlaceManage   - 회의실관리 model
	 * @param String           - 회의실비품정보
	 * @param MtgPlaceManageVO - 회의실관리VOl
	 */
	@Override
	@SuppressWarnings("unused")
	public void insertMtgPlaceManage(MtgPlaceManage mtgPlaceManage, String checkedMtgPlacesForInsert,
			                         MtgPlaceManageVO mtgPlaceManageVO) throws Exception {
		String	mtgPlaceId = idgenService.getNextStringId();
		mtgPlaceManage.setMtgPlaceId(mtgPlaceId);

		mtgPlaceManageDAO.insertMtgPlaceManage(mtgPlaceManage);
		MtgPlaceFxtrs mtgPlaceFxtrs;
		int insertCnt    = 0;
		String [] mtgPlacesValues = checkedMtgPlacesForInsert.split("[$]");
		String [] sTempMtgPlaces;
		String    sTemp=null;

		if(checkedMtgPlacesForInsert != null && !checkedMtgPlacesForInsert.equals("")){
			for (int i=0; i<mtgPlacesValues.length ; i++){
				mtgPlaceFxtrs = new MtgPlaceFxtrs();
				sTemp = mtgPlacesValues[i];
				sTempMtgPlaces = sTemp.split(",");
				mtgPlaceFxtrs.setMtgPlaceId(mtgPlaceId);
				mtgPlaceFxtrs.setFxtrsCd(sTempMtgPlaces[0]);
				mtgPlaceFxtrs.setQuantity(Integer.parseInt(sTempMtgPlaces[1]));
				mtgPlaceManageDAO.insertMtgPlaceFxtrs(mtgPlaceFxtrs);
			}
		}
	}

	/**
	 * 기 등록된 회의실관리정보를 수정한다.
	 * @param mtgPlaceManage - 회의실관리 model
	 */
	@Override
	public void updtMtgPlaceManage(MtgPlaceManage mtgPlaceManage, String checkedMtgPlacesForInsert,
            					   MtgPlaceManageVO mtgPlaceManageVO) throws Exception {

		mtgPlaceManageDAO.updtMtgPlaceManage(mtgPlaceManage);
		String sMtgPlaceId = mtgPlaceManage.getMtgPlaceId();

		MtgPlaceFxtrs mtgPlaceFxtrsDel = new MtgPlaceFxtrs();
		mtgPlaceFxtrsDel.setMtgPlaceId(sMtgPlaceId);
		mtgPlaceManageDAO.deleteMtgPlaceFxtrs(mtgPlaceFxtrsDel);

		MtgPlaceFxtrs mtgPlaceFxtrs;
		String [] mtgPlacesValues = checkedMtgPlacesForInsert.split("[$]");
		String [] sTempMtgPlaces;
		String    sTemp=null;
		if(checkedMtgPlacesForInsert != null && !checkedMtgPlacesForInsert.equals("")){
			for (int i=0; i<mtgPlacesValues.length ; i++){
				mtgPlaceFxtrs = new MtgPlaceFxtrs();
				sTemp = mtgPlacesValues[i];
				sTempMtgPlaces = sTemp.split(",");
				mtgPlaceFxtrs.setMtgPlaceId(sMtgPlaceId);
				mtgPlaceFxtrs.setFxtrsCd(sTempMtgPlaces[0]);
				mtgPlaceFxtrs.setQuantity(Integer.parseInt(sTempMtgPlaces[1]));
				mtgPlaceManageDAO.insertMtgPlaceFxtrs(mtgPlaceFxtrs);
			}
		}
	}

	/**
	 * 기 등록된 회의실관리정보를 삭제한다.
	 * @param mtgPlaceManage - 회의실관리 model
	 */
	@Override
	public void deleteMtgPlaceManage(MtgPlaceManage mtgPlaceManage) throws Exception {
//		String sMtgPlaceId = mtgPlaceManage.getMtgPlaceId();
//		MtgPlaceFxtrs mtgPlaceFxtrsDel = new MtgPlaceFxtrs();
//		mtgPlaceFxtrsDel.setMtgPlaceId(sMtgPlaceId);
//		mtgPlaceManageDAO.deleteMtgPlaceFxtrs(mtgPlaceFxtrsDel);
		mtgPlaceManageDAO.deleteMtgPlaceManage(mtgPlaceManage);
	}

	/******** 회의실 예약 관리 *************/

	/**
	 * 회의실 예약정보를 관리하기 위해 등록된 회의실 예약 목록을 조회한다.
	 * @param mtgPlaceManageVO - 회의실관리 VO
	 * @return List - 회의실관리 목록
	 */
	@Override
	public List<MtgPlaceManageVO> selectMtgPlaceResveManageList(MtgPlaceManageVO mtgPlaceManageVO) throws Exception{

		List<MtgPlaceManageVO> result = mtgPlaceManageDAO.selectMtgPlaceIDList(mtgPlaceManageVO);
		List<MtgPlaceManageVO> list = new ArrayList<MtgPlaceManageVO>();
		String tempResveDe = EgovStringUtil.removeMinusChar(mtgPlaceManageVO.getResveDe());
		int num = result.size();

	    for (int i = 0 ; i < num ; i ++ ){
	    	MtgPlaceManageVO mtgPlaceManageVO1 = result.get(i);
	    	mtgPlaceManageVO1.setResveDe(tempResveDe);
	        list.add(mtgPlaceManageDAO.selectMtgPlaceResveManageList(mtgPlaceManageVO1));
	    }

		return list;
	}

	/**
	 * 회의실예약 신청화면을 조회한다.
	 * @param mtgPlaceManageVO - 회의실관리 VO
	 * @return MtgPlaceManageVO - 회의실관리 VO
	 */
	@Override
	public MtgPlaceManageVO selectMtgPlaceResve(MtgPlaceManageVO mtgPlaceManageVO) throws Exception {
		return mtgPlaceManageDAO.selectMtgPlaceResve(mtgPlaceManageVO);
	}

	/**
	 * 등록된 회의실 예약 상세정보를 조회한다.
	 * @param mtgPlaceManageVO - 회의실관리 VO
	 * @return MtgPlaceManageVO - 회의실관리 VO
	 */
	@Override
	public MtgPlaceManageVO selectMtgPlaceResveDetail(MtgPlaceManageVO mtgPlaceManageVO) throws Exception {
		return mtgPlaceManageDAO.selectMtgPlaceResveDetail(mtgPlaceManageVO);
	}

	/**
	 * 회의실 예약정보를 신규로 등록한다.
	 * @param mtgPlaceManage - 회의실예약 model
	 */
	@Override
	public void insertMtgPlaceResve(MtgPlaceResve mtgPlaceResve) throws Exception {
		mtgPlaceResve.setResveDe(EgovStringUtil.removeMinusChar(mtgPlaceResve.getResveDe()));
		String	sResveId = idgenResveService.getNextStringId();
		mtgPlaceResve.setResveId(sResveId);
		mtgPlaceManageDAO.insertMtgPlaceResve(mtgPlaceResve);
		String  selectMtgPlaceResveId = mtgPlaceManageDAO.selectMtgPlaceResveId();
		
		MtgPlaceAtdrnVO mtgPlaceInnerAtdrnVO = mtgPlaceResve.getMtgPlaceAtdrnVO();
		
		// 메일 보내는 사용자 정보
		AdbUserVO fromUser = adbUserDAO.selectAdbUser(mtgPlaceResve.getFrstRegisterId());
		String from = fromUser.getSystemMail();
		String subject = mtgPlaceResve.getMtgSj();
		StringBuffer emailCn = new StringBuffer();
		
		// 회의실 정보
		MtgPlaceManageVO mtgPlaceManageVO = new MtgPlaceManageVO();
		mtgPlaceManageVO.setMtgPlaceId(mtgPlaceResve.getMtgPlaceId());
		MtgPlaceManage mtgPlaceManage = (MtgPlaceManageVO) mtgPlaceManageDAO.selectMtgPlaceManage(mtgPlaceManageVO);
		
		emailCn.append("예약 장소: ").append(mtgPlaceManage.getMtgPlaceNm()).append("<br>");
		emailCn.append("예약 시간: ").append(strToDate(mtgPlaceResve.getResveDe(), mtgPlaceResve.getResveBeginTm()));
		emailCn.append(" ~ ").append(strToDate(mtgPlaceResve.getResveDe(), mtgPlaceResve.getResveEndTm())).append("<br>");
		emailCn.append("예약자 : ").append(fromUser.getUserNm());
		
		SimpleMailMessage msg = new SimpleMailMessage();
		msg.setFrom(from);
		msg.setSubject(subject);
		msg.setText(emailCn.toString());

//		//내부회의참석자 등록
		if(mtgPlaceInnerAtdrnVO.getInnerAtdrnUserId() != null){
			String innerAtdrnUserIds = mtgPlaceInnerAtdrnVO.getInnerAtdrnUserId();
			String[] innerAtdrnUserIdsArr = innerAtdrnUserIds.split(",");
			for(int i=0; i < innerAtdrnUserIdsArr.length; i++){
				String sInnerAtdrnId = idgenInnerAtdrnService.getNextStringId();
				mtgPlaceInnerAtdrnVO.setInnerAtdrnId(sInnerAtdrnId);
				mtgPlaceInnerAtdrnVO.setResveId(selectMtgPlaceResveId);
				mtgPlaceInnerAtdrnVO.setInnerAtdrnUserId(innerAtdrnUserIdsArr[i]);
				mtgPlaceManageDAO.insertMtgPlaceInnerAtdrn(mtgPlaceInnerAtdrnVO);
				
				// 웹메일 보내기
				AdbUserVO toUser = adbUserDAO.selectAdbUser(mtgPlaceInnerAtdrnVO.getInnerAtdrnUserId());
				msg.setTo(toUser.getSystemMail());
//				emsMailSender.send(msg);
			}
		}
		MtgPlaceAtdrnVO mtgPlaceExtrlAtdrnVO = mtgPlaceResve.getMtgPlaceAtdrnVO();
		//외부회의참석자 등록
		if(mtgPlaceExtrlAtdrnVO.getAtdrnEmail() != null){
			String emails = mtgPlaceExtrlAtdrnVO.getAtdrnEmail();
			String[] emailArr = emails.split(",");
			for(int i=0; i < emailArr.length; i++){
				String sExtrlAtdrnId = idgenExtrlAtdrnService.getNextStringId();
				mtgPlaceExtrlAtdrnVO.setExtrlAtdrnId(sExtrlAtdrnId);
				mtgPlaceExtrlAtdrnVO.setResveId(selectMtgPlaceResveId);
				mtgPlaceExtrlAtdrnVO.setAtdrnEmail(emailArr[i]);
				mtgPlaceManageDAO.insertMtgPlaceExtrlAtdrn(mtgPlaceExtrlAtdrnVO);
				if(mtgPlaceExtrlAtdrnVO.getAtdrnEmail() != "" || !mtgPlaceExtrlAtdrnVO.getAtdrnEmail().equals("")){
					// 웹메일 보내기
					msg.setTo(mtgPlaceExtrlAtdrnVO.getAtdrnEmail());
//					emsMailSender.send(msg);
				}
			}
		}
	}

	/**
	 * 기 등록된 회의실 예약정보를 수정한다.
	 * @param mtgPlaceManage - 회의실예약 model
	 */
	@Override
	public void updtMtgPlaceResve(MtgPlaceResve mtgPlaceResve) throws Exception {
		mtgPlaceResve.setResveDe(EgovStringUtil.removeMinusChar(mtgPlaceResve.getResveDe()));
		mtgPlaceManageDAO.updtMtgPlaceResve(mtgPlaceResve);
	}

	/**
	 * 기 등록된 회의실 예약정보를 삭제한다.
	 * @param mtgPlaceManage - 회의실예약 model
	 */
	@Override
	public void deleteMtgPlaceResve(MtgPlaceResve mtgPlaceResve) throws Exception {
		//참석자 삭제
		mtgPlaceManageDAO.deleteMtgPlaceResveExtrlAtdrn(mtgPlaceResve);
		mtgPlaceManageDAO.deleteMtgPlaceResveInnerAtdrn(mtgPlaceResve);
		
		mtgPlaceResve.setResveDe(EgovStringUtil.removeMinusChar(mtgPlaceResve.getResveDe()));
		mtgPlaceManageDAO.deleteMtgPlaceResve(mtgPlaceResve);
	}


	/**
	 * 회의실 중복여부 체크.
	 * @param mtgPlaceManageVO - 회의실관리 VO
	 * @return int - 중복건수
	 */
	@Override
	public int mtgPlaceResveDplactCeck(MtgPlaceManageVO mtgPlaceManageVO) throws Exception {
		mtgPlaceManageVO.setResveDe(EgovStringUtil.removeMinusChar(mtgPlaceManageVO.getResveDe()));
		return mtgPlaceManageDAO.mtgPlaceResveDplactCeck(mtgPlaceManageVO);
	}



	/******** 회의실 비품 관리 *************/
	/**
	 * 비품정보 목록을 조회한다
	 * @param fxtrsManageVO - 비품관리 VO
	 * @return List - 비품관리 목록
	 */
	@Override
	public List<MtgPlaceFxtrsVO> selectFxtrsManageList(MtgPlaceFxtrsVO mtgPlaceFxtrsVO) throws Exception{
		return mtgPlaceManageDAO.selectFxtrsManageList(mtgPlaceFxtrsVO);
	}

	
	/******** 회의실 외부 참석자 관리 *************/
	/**
	 * 회의실 외부참석자 조회
	 * @param MtgPlaceManageVO - 회의실관리 VO
	 * @return List - 외부회의 참석자 목록
	 */
	@Override
	public List<MtgPlaceAtdrnVO> mtgPlaceResveExtrlAtdrnList(MtgPlaceManageVO mtgPlaceManageVO) throws Exception {
		return mtgPlaceManageDAO.mtgPlaceResveExtrlAtdrnList(mtgPlaceManageVO);
	}

	
	/**
	 * 회의실 외부참석자 수정.
	 * @param MtgPlaceResve - 회의실 예약 관리VO
	 */
	public void updateMtgPlaceResveExtrlAtdrn(MtgPlaceResve mtgPlaceResve) throws Exception {
		//외부회의참석자삭제
		mtgPlaceManageDAO.deleteMtgPlaceResveExtrlAtdrn(mtgPlaceResve);

		//외부회의참석자 등록
		MtgPlaceAtdrnVO mtgPlaceAtdrnVO = mtgPlaceResve.getMtgPlaceAtdrnVO();
    	String emails = mtgPlaceAtdrnVO.getAtdrnEmail();
    	if (emails != null) {
    		String[] emailArr = emails.split(",");
        	for(int i=0; i < emailArr.length; i++){
        		String sExtrlAtdrnId = idgenExtrlAtdrnService.getNextStringId();
        		mtgPlaceAtdrnVO.setExtrlAtdrnId(sExtrlAtdrnId);
        		mtgPlaceAtdrnVO.setResveId(mtgPlaceResve.getResveId());
        		mtgPlaceAtdrnVO.setAtdrnEmail(emailArr[i]);
        		mtgPlaceManageDAO.insertMtgPlaceExtrlAtdrn(mtgPlaceAtdrnVO);
        	}
    	}
	}

	/**
	 * 회의실 내부참석자 조회
	 * @param MtgPlaceManageVO - 회의실관리 VO
	 * @return List - 외부회의 참석자 목록
	 */
	@Override
	public List<MtgPlaceAtdrnVO> mtgPlaceResveInnerAtdrnList(MtgPlaceManageVO mtgPlaceManageVO) throws Exception {
		return mtgPlaceManageDAO.mtgPlaceResveInnerAtdrnList(mtgPlaceManageVO);
	}
	/**
	 * 회의실 외부참석자 수정.
	 * @param MtgPlaceResve - 회의실 예약 관리VO
	 */
	@Override
	public void updateMtgPlaceResveInnerAtdrn(MtgPlaceResve mtgPlaceResve) throws Exception{
		//내부회의참석자 삭제
		mtgPlaceManageDAO.deleteMtgPlaceResveInnerAtdrn(mtgPlaceResve);
		
//		//내부회의참석자 등록
		MtgPlaceAtdrnVO mtgPlaceInnerAtdrnVO = mtgPlaceResve.getMtgPlaceAtdrnVO();
		if(mtgPlaceInnerAtdrnVO.getInnerAtdrnUserId() != null){
			String innerAtdrnUserIds = mtgPlaceInnerAtdrnVO.getInnerAtdrnUserId();
			String[] innerAtdrnUserIdsArr = innerAtdrnUserIds.split(",");
			for(int i=0; i < innerAtdrnUserIdsArr.length; i++){
				String sInnerAtdrnId = idgenInnerAtdrnService.getNextStringId();
				mtgPlaceInnerAtdrnVO.setInnerAtdrnId(sInnerAtdrnId);
				mtgPlaceInnerAtdrnVO.setResveId(mtgPlaceResve.getResveId());
				mtgPlaceInnerAtdrnVO.setInnerAtdrnUserId(innerAtdrnUserIdsArr[i]);
				mtgPlaceManageDAO.insertMtgPlaceInnerAtdrn(mtgPlaceInnerAtdrnVO);
			}			
		}
		
	}
	
	/**
	 * 예약일자 
	 * @param day
	 * @param hour
	 * @return
	 */
	private String strToDate(String day, String hour) {
		if (hour.length() < 4) {
			hour = "0" + hour;
		}
		
		String from = day + hour;
		SimpleDateFormat transFormat = new SimpleDateFormat("yyyyMMddHHmm");
		Date to;
		try {
			to = transFormat.parse(from);
		} catch (ParseException e) {
			return "";
		}
		SimpleDateFormat transFormatDate = new SimpleDateFormat("yyyy-MM-dd HH:mm");
		return transFormatDate.format(to);
	}

	/**
	 * 회의실 데이터에 홈페이지 Key 값을 업데이트
	 * @param MtgPlaceManageVO - 회의실 관리
	 */
	@Override
	public boolean updateAddWid(MtgPlaceResve mtgPlaceResve) throws Exception {
		return mtgPlaceManageDAO.updateAddWid(mtgPlaceResve);
	}
}
