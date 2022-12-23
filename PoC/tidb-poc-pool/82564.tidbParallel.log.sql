select  
  subq_1.c0 as c0, 
  case when subq_1.c0 is not NULL then atan2
-- 245382704
(
      subq_1.c1,
      subq_1.c1) else atan2
-- 245382704
(
      subq_1.c1,
      subq_1.c1) end
     as c1, 
  subq_0.c3 as c2, 
  nullif(subq_1.c2,
    subq_1.c2) as c3, 
  (select ttt from students3)
     as c4, 
  subq_1.c0 as c5
from 
  (select  
          nullif((select ttt from students3)
              ,
            null) as c0, 
          ref_1.student_id as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          (select student_id from students)
             as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id3 as c6, 
          (select student_id from students)
             as c7, 
          ref_1.student_id2 as c8, 
          ref_1.student_id2 as c9, 
          ref_0.student_id2 as c10
        from 
          students as ref_0
            inner join students as ref_1
            on (null OR
-- 1232056856
 ref_1.student_id)
        where null *
-- 378409503
 null) as subq_0
    right join (select  
          ref_2.xxxxxxxx as c0, 
          ref_2.ttt as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_2.student_id4 as c3
        from 
          students3 as ref_2
        where EXISTS (
          select  
              ref_3.student_id4 as c0
            from 
              students3 as ref_3
                inner join students3 as ref_4
                on (ref_3.xxxxxxxx = ref_4.xxxxxxxx )
            where (1<>1))) as subq_1
    on (subq_0.c9 is NULL)
where (subq_1.c3 is not NULL) 
  or ((VALUES
-- 540380270
(
        subq_1.c1) <>
-- 1704365084
 subq_0.c0) 
    or (case when subq_1.c0 >=
-- 1983690368
 subq_1.c1 then subq_1.c3 else subq_1.c3 end
         ||
-- 1909850543
 subq_1.c1))