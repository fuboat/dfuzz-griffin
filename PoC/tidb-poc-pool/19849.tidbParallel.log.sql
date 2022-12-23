select  
  82 as c0, 
  ref_6.student_id as c1, 
  ref_6.student_id3 as c2, 
  (select ttt from students3)
     as c3, 
  (select xxxxxxxx from students3)
     as c4, 
  case when ref_6.student_id &&
-- 1653005979
 (select ttt from students3)
         then ref_7.student_id2 else ref_7.student_id2 end
     as c5, 
  coalesce(ref_4.ttt,
    ref_4.ttt) as c6, 
  ref_3.student_id as c7, 
  ref_7.student_id as c8, 
  ref_5.ttt as c9, 
  case when (subq_0.c3 MOD
-- 2126925575
 ref_4.ttt) 
      or (subq_0.c1 |
-- 1660641217
 subq_0.c3) then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
     as c10
from 
  (select  
          ref_0.ttt as c0, 
          ref_0.xxxxxxxx as c1, 
          ref_0.student_id4 as c2, 
          ref_0.ttt as c3, 
          ref_0.student_id4 as c4, 
          ref_0.ttt as c5, 
          ref_0.ttt as c6, 
          ref_0.student_id4 as c7, 
          ref_0.ttt as c8
        from 
          students3 as ref_0
        where EXISTS (
          select  
              ref_1.student_id4 as c0
            from 
              students3 as ref_1
                inner join students3 as ref_2
                on (ref_2.xxxxxxxx <
-- 1016536753
 ref_2.student_id4)
            where (ref_2.xxxxxxxx /
-- 1445913373
 ref_1.student_id4) 
              or ((1<>1)))) as subq_0
    inner join students as ref_3
        inner join students3 as ref_4
            left join students3 as ref_5
            on (((ref_4.xxxxxxxx ||
-- 1683955381
 ref_5.student_id4) 
                  or (ref_4.student_id4 !=
-- 151476660
 ref_4.ttt)) 
                or (ref_4.xxxxxxxx is NULL))
          left join students as ref_6
          on (ref_4.ttt %
-- 498900178
 ref_6.student_id3)
        on (ref_4.xxxxxxxx LIKE
-- 1067604223
 ref_6.student_id2)
      left join students as ref_7
      on (ref_4.xxxxxxxx LIKE
-- 1067604223
 ref_3.student_id3)
    on ((ref_4.xxxxxxxx LIKE
-- 2012422292
 subq_0.c1) 
        or (case when (1<>1) then subq_0.c5 else subq_0.c5 end
             >=
-- 789797141
 ref_7.student_id2))
where ((case when (1<>1) then ref_6.student_id2 else ref_6.student_id2 end
         is NULL) 
    or ((1<>1))) 
  or (VALUES
-- 1993393988
(
      ref_6.student_id3) is NULL)