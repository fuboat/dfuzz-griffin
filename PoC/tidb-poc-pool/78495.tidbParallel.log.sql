select  
  (select student_id2 from students)
     as c0, 
  subq_0.c0 as c1, 
  subq_0.c1 as c2, 
  RIGHT
-- 857746939
(
    ref_6.xxxxxxxx,
    subq_0.c0) as c3
from 
  (select  
            ref_1.xxxxxxxx as c0, 
            37 as c1, 
            ref_0.student_id2 as c2, 
            ref_1.student_id4 as c3
          from 
            students as ref_0
              inner join students3 as ref_1
              on (((1<>1)) 
                  or (ref_0.student_id is NULL))
          where ref_1.xxxxxxxx OR
-- 1376035217
 ref_1.xxxxxxxx) as subq_0
      left join (select  
            ref_2.student_id4 as c0
          from 
            students3 as ref_2
          where (ref_2.xxxxxxxx is NULL) 
            and (ref_2.student_id4 &&
-- 2114738097
 ref_2.student_id4)) as subq_1
      on ((1<>1))
    inner join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id2 as c1, 
              53 as c2
            from 
              students as ref_3
            where ((1<>1)) 
              and (EXISTS (
                select  
                    (select ttt from students3)
                       as c0, 
                    ref_4.ttt as c1, 
                    ref_3.student_id as c2, 
                    ref_4.ttt as c3
                  from 
                    students3 as ref_4
                  where ref_3.student_id3 =
-- 780821396
 ref_4.xxxxxxxx))) as subq_2
        inner join students3 as ref_5
        on (subq_2.c1 = ref_5.student_id4 )
      inner join students3 as ref_6
      on (ref_5.xxxxxxxx AND
-- 1387036159
 ref_5.xxxxxxxx)
    on (subq_0.c0 AND
-- 1473144500
 subq_2.c1)
where MAKE_SET
-- 831220360
(
    subq_2.c0,
    subq_0.c0) OR
-- 1281830857
 VALUES
-- 782630773
(
    ref_5.student_id4)