package egovframework.com.sppartners.workout.service;

import java.util.List;

import egovframework.com.sppartners.workout.vo.Workout;
import egovframework.com.sppartners.workout.vo.WorkoutVO;

public interface WorkoutService {
	/**
	 * 외근 등록
	 * @param Workout
	 * @throws Exception
	 */
	void insertWorkoutManage(Workout workout) throws Exception;

	/**
	 * 외근 목록 조회
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public List<WorkoutVO> selectWorkoutManageList(WorkoutVO workoutVO) throws Exception;

	/**
	 * 외근 승인 목록 조회
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public List<WorkoutVO> selectWorkoutConfmList(WorkoutVO workoutVO) throws Exception;

	/**
	 * 외근 상세 조회
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	List<Workout> selectWorkoutManage(Workout workout) throws Exception;

	/**
	 * 외근 삭제
	 * @param Workout
	 * @throws Exception
	 */
	void deleteWorkoutManage(Workout workout) throws Exception;

	/**
	 * 외근 승인
	 * @param Workout
	 * @throws Exception
	 */
	void updateWorkoutConfm(Workout workout) throws Exception;

	/**
	 * 외근 반려
	 * @param Workout
	 * @throws Exception
	 */
	void updateWorkoutReturn(Workout workout) throws Exception;

	/**
	 * 외근 통계 목록 조회
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	List<WorkoutVO> selectWorkoutStatsList(WorkoutVO workoutVO) throws Exception;

	/**
	 * 외근 수정
	 * @param Workout
	 * @throws Exception
	 */
	void updateWorkoutManage(Workout workout) throws Exception;

	/**
	 * 외근 목록 총 갯수
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	int selectWorkoutManageTotCnt(WorkoutVO workoutVO) throws Exception;

	/**
	 * 대상자  총 갯수
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	int selectWorkoutTotCnt(Workout workout) throws Exception;

	/**
	 * 외근 승인 목록 총 갯수
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	int selectWorkoutConfmTotCnt(WorkoutVO workoutVO) throws Exception;

	/**
	 * 외근 통계 목록 총 갯수
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	int selectWorkoutStatsTotCnt(WorkoutVO workoutVO) throws Exception;

	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param VcatnCreatVO
	 * @return
	 */
	List<Workout> selectCheckList(Workout workout) throws Exception;
	
	/**
	 * 외근 목록 총 갯수 (메인)
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	int selectWorkoutConfmTotCntMain(WorkoutVO workoutVO) throws Exception;
	
	//--------------------------------------------------------------
	
	
	/**
	 * 외근 승인 목록 조회
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public List<WorkoutVO> selectWorkoutMyConfmList(WorkoutVO workoutVO) throws Exception;
	/**
	 * 외근 승인 목록 총 갯수
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	int selectWorkoutMyConfmTotCnt(WorkoutVO workoutVO) throws Exception;
}
