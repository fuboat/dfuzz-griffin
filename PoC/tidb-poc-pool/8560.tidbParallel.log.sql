select  
  subq_0.c5 as c0, 
  case when ref_1.student_id3 is not NULL then ref_1.student_id3 else ref_1.student_id3 end
     as c1, 
  ref_0.ttt as c2, 
  subq_0.c1 as c3, 
  ref_1.student_id as c4, 
  ref_2.student_id as c5, 
  case when (1<>1) then ref_2.student_id2 else ref_2.student_id2 end
     as c6, 
  coalesce(subq_0.c1,
    subq_0.c1) as c7, 
  ref_1.student_id3 as c8, 
  subq_0.c4 as c9, 
  ref_0.xxxxxxxx as c10, 
  ref_1.student_id2 as c11
from 
  students3 as ref_0
      inner join students as ref_1
        inner join students as ref_2
        on (ref_1.student_id2 = ref_2.student_id )
      on ((1<>1))
    right join (select  
          ref_3.xxxxxxxx as c0, 
          ref_3.xxxxxxxx as c1, 
          ref_3.student_id4 as c2, 
          ref_3.student_id4 as c3, 
          ref_3.ttt as c4, 
          ref_3.student_id4 as c5
        from 
          students3 as ref_3
        where (EXISTS (
            select  
                ref_4.xxxxxxxx as c0, 
                ref_3.xxxxxxxx as c1
              from 
                students3 as ref_4
                  inner join students3 as ref_5
                  on ((select ttt from students3)
                         /
-- 8936987
 ref_3.ttt)
              where ref_5.student_id4 |
-- 738393740
 ref_4.ttt)) 
          or (ref_3.student_id4 |
-- 1655035325
 ref_3.student_id4)) as subq_0
    on ((subq_0.c2 /
-- 1884661237
 subq_0.c1) 
        and ((1=1)))
where (ref_2.student_id =
-- 476667372
 VALUES
-- 1028676782
(
      ref_0.ttt)) 
  or (ref_0.xxxxxxxx <
-- 1285228804
 subq_0.c0)