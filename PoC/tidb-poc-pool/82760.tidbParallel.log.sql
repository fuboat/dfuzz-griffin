select  
  subq_0.c8 as c0, 
  ref_0.student_id as c1, 
  ref_0.student_id2 as c2, 
  subq_0.c11 as c3, 
  ref_0.student_id2 as c4, 
  ref_0.student_id3 as c5, 
  ref_0.student_id as c6, 
  coalesce(ref_0.student_id2,
    subq_1.c0) as c7, 
  subq_0.c4 as c8, 
  COERCIBILITY
-- 283052099
(
    IFNULL
-- 1829692924
(
      (select xxxxxxxx from students3)
        ,
      coalesce(subq_0.c10,
        subq_0.c11))) as c9, 
  ref_0.student_id as c10, 
  subq_1.c0 as c11
from 
  students as ref_0
      right join (select  
            ref_2.ttt as c0, 
            ref_3.student_id2 as c1, 
            ref_3.student_id as c2, 
            ref_3.student_id3 as c3, 
            ref_1.student_id2 as c4, 
            ref_1.student_id as c5, 
            ref_3.student_id as c6, 
            ref_2.ttt as c7, 
            ref_2.student_id4 as c8, 
            ref_1.student_id2 as c9, 
            ref_2.student_id4 as c10, 
            6 as c11, 
            ref_1.student_id2 as c12
          from 
            students as ref_1
              left join students3 as ref_2
                inner join students as ref_3
                on (ref_3.student_id2 is NULL)
              on ((1=1))
          where ref_2.ttt >=
-- 1117248527
 ref_2.ttt) as subq_0
      on (case when subq_0.c0 %
-- 1023421465
 subq_0.c12 then subq_0.c0 else subq_0.c0 end
             XOR
-- 114921437
 subq_0.c0)
    right join (select  
          ref_6.student_id3 as c0
        from 
          students as ref_4
            right join students as ref_5
              right join students as ref_6
              on ((1<>1))
            on (ref_4.student_id2 *
-- 1560170322
 (select ttt from students3)
                  )
        where ref_4.student_id2 is NULL) as subq_1
    on (VALUES
-- 177590282
(
          ref_0.student_id3) <
-- 511850119
 UPPER
-- 1690475393
(
          ref_0.student_id))
where (subq_0.c5 OR
-- 2015300301
 case when subq_1.c0 is NULL then coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) else coalesce((select xxxxxxxx from students3)
          ,
        (select xxxxxxxx from students3)
          ) end
      ) 
  or (subq_0.c3 is not NULL)