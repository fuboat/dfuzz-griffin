select  
  subq_0.c7 as c0, 
  subq_0.c5 as c1, 
  subq_0.c2 as c2, 
  subq_0.c9 as c3, 
  subq_0.c4 as c4, 
  subq_0.c8 as c5, 
  subq_0.c7 as c6, 
  subq_0.c7 as c7, 
  subq_0.c6 as c8, 
  subq_0.c2 as c9, 
  subq_0.c4 as c10
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_2.student_id as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_2.student_id as c4, 
        ref_2.student_id3 as c5, 
        ref_1.student_id4 as c6, 
        ref_0.student_id as c7, 
        24 as c8, 
        ref_1.student_id4 as c9
      from 
        students as ref_0
            inner join students3 as ref_1
            on (ref_0.student_id = ref_1.student_id4 )
          left join students as ref_2
          on (EXISTS (
              select  
                  ref_3.ttt as c0, 
                  ref_0.student_id as c1, 
                  ref_1.ttt as c2
                from 
                  students3 as ref_3
                where ref_3.xxxxxxxx OR
-- 37487770
 ref_3.student_id4))
      where ref_1.ttt >=
-- 1137949908
 case when (ref_1.xxxxxxxx ||
-- 406011017
 ref_2.student_id3) 
            and (ref_2.student_id3 is NULL) then ref_1.xxxxxxxx else ref_1.xxxxxxxx end
          ) as subq_0
where VALUES
-- 472493080
(
    subq_0.c8) *
-- 2142757034
 case when case when (null >
-- 846942590
 subq_0.c9) 
          or ((select ttt from students3)
               MOD
-- 1175526309
 null) then (select ttt from students3)
           else (select ttt from students3)
           end
         &&
-- 959997301
 subq_0.c9 then case when (((subq_0.c8 *
-- 2147469841
 subq_0.c2) 
            or (subq_0.c2 AND
-- 816504794
 (select ttt from students3)
                )) 
          and ((1=1))) 
        and (subq_0.c5 is NULL) then ADDTIME
-- 1242561041
(
        subq_0.c3,
        (select ttt from students3)
          ) else ADDTIME
-- 1242561041
(
        subq_0.c3,
        (select ttt from students3)
          ) end
       else case when (((subq_0.c8 *
-- 2147469841
 subq_0.c2) 
            or (subq_0.c2 AND
-- 816504794
 (select ttt from students3)
                )) 
          and ((1=1))) 
        and (subq_0.c5 is NULL) then ADDTIME
-- 1242561041
(
        subq_0.c3,
        (select ttt from students3)
          ) else ADDTIME
-- 1242561041
(
        subq_0.c3,
        (select ttt from students3)
          ) end
       end
    