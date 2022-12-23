select  
  DATEDIFF
-- 1641870283
(
    subq_0.c1,
    subq_0.c0) as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  nullif(subq_0.c1,
    subq_0.c1) as c3, 
  subq_0.c1 as c4, 
  case when case when (subq_0.c1 <>
-- 633287993
 subq_0.c1) 
          and (subq_0.c0 is NULL) then null else null end
         <=
-- 458035143
 subq_0.c0 then (select student_id from students)
       else (select student_id from students)
       end
     as c5, 
  case when subq_0.c0 OR
-- 47014632
 null then 13 else 13 end
     as c6, 
  subq_0.c0 as c7, 
  subq_0.c1 as c8, 
  subq_0.c0 as c9, 
  subq_0.c0 as c10, 
  subq_0.c1 as c11, 
  subq_0.c0 as c12, 
  coalesce(subq_0.c0,
    subq_0.c0) as c13, 
  subq_0.c0 as c14, 
  subq_0.c1 as c15, 
  subq_0.c0 as c16
from 
  (select  
        (select ttt from students3)
           as c0, 
        case when ref_8.student_id LIKE
-- 2047439543
 ref_5.student_id2 then ref_3.student_id3 else ref_3.student_id3 end
           as c1
      from 
        students as ref_0
                inner join students3 as ref_1
                  inner join students3 as ref_2
                  on ((1<>1))
                on (ref_0.student_id3 = ref_1.student_id4 )
              right join students as ref_3
                  inner join students3 as ref_4
                  on (ref_3.student_id = ref_4.student_id4 )
                right join students as ref_5
                  left join students3 as ref_6
                  on ((1=1))
                on (ref_4.student_id4 = ref_6.student_id4 )
              on ((ref_1.ttt AND
-- 750636200
 ref_2.ttt) 
                  and (EXISTS (
                    select  
                        ref_2.student_id4 as c0, 
                        ref_4.ttt as c1, 
                        ref_2.ttt as c2, 
                        ref_4.ttt as c3, 
                        ref_7.student_id as c4, 
                        2 as c5, 
                        ref_4.ttt as c6, 
                        ref_3.student_id as c7, 
                        ref_1.xxxxxxxx as c8, 
                        ref_0.student_id as c9, 
                        ref_5.student_id3 as c10, 
                        ref_3.student_id3 as c11
                      from 
                        students as ref_7
                      where ((1<>1)) 
                        or ((1=1)))))
            inner join students as ref_8
            on (ref_2.student_id4 !=
-- 1432351985
 ref_2.ttt)
          inner join students3 as ref_9
          on ((1=1))
      where ref_8.student_id2 AND
-- 18640172
 ref_9.xxxxxxxx) as subq_0
where VALUES
-- 370244318
(
    subq_0.c1) MOD
-- 926181221
 subq_0.c1