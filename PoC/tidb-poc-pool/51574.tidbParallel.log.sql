select  
  subq_1.c0 as c0, 
  subq_1.c2 as c1, 
  case when ((select ttt from students3)
           =
-- 1927473819
 subq_1.c0) 
      and (subq_1.c2 XOR
-- 1722900352
 subq_1.c1) then subq_1.c0 else subq_1.c0 end
     as c2
from 
  (select distinct 
        subq_0.c0 as c0, 
        subq_0.c6 as c1, 
        subq_0.c1 as c2, 
        subq_0.c1 as c3
      from 
        (select  
              ref_0.student_id3 as c0, 
              ref_0.student_id as c1, 
              ref_0.student_id2 as c2, 
              ref_0.student_id2 as c3, 
              ref_0.student_id2 as c4, 
              ref_0.student_id3 as c5, 
              ref_0.student_id2 as c6
            from 
              students as ref_0
            where (ref_0.student_id2 <>
-- 1443911745
 ref_0.student_id) 
              or (null &
-- 56054364
 (select student_id from students)
                  )) as subq_0
      where (EXISTS (
          select  
              ref_2.student_id2 as c0, 
              ref_2.student_id2 as c1, 
              ref_1.ttt as c2, 
              subq_0.c5 as c3, 
              ref_1.xxxxxxxx as c4, 
              ref_1.xxxxxxxx as c5, 
              ref_2.student_id as c6, 
              subq_0.c1 as c7, 
              ref_2.student_id3 as c8, 
              subq_0.c5 as c9, 
              ref_2.student_id as c10, 
              ref_2.student_id3 as c11, 
              ref_2.student_id3 as c12
            from 
              students3 as ref_1
                left join students as ref_2
                on (ref_1.student_id4 is not NULL)
            where (1=1))) 
        and (case when (1<>1) then null else null end
             >=
-- 1654017501
 null)) as subq_1
where EXISTS (
  select  
      subq_1.c0 as c0
    from 
      students3 as ref_3
        right join students as ref_4
        on ((1=1))
    where ref_3.ttt OR
-- 1921633998
 VALUES
-- 26373053
(
        ref_3.ttt))