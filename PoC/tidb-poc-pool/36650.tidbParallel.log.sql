select  
  case when (1=1) then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
     as c0, 
  subq_0.c0 as c1, 
  ref_3.student_id as c2, 
  ref_3.student_id2 as c3, 
  coalesce(ref_3.student_id3,
    ref_3.student_id2) as c4, 
  ref_4.xxxxxxxx as c5, 
  ref_4.student_id4 as c6
from 
  (select  
            ref_0.student_id2 as c0
          from 
            students as ref_0
          where EXISTS (
            select  
                ref_1.student_id as c0
              from 
                students as ref_1
              where (ref_0.student_id *
-- 2042173528
 (select xxxxxxxx from students3)
                    ) 
                or (EXISTS (
                  select  
                      (select xxxxxxxx from students3)
                         as c0
                    from 
                      students as ref_2
                    where null !=
-- 2093428923
 (select ttt from students3)
                        )))) as subq_0
      right join students as ref_3
      on (((1=1)) 
          and ((1<>1)))
    right join students3 as ref_4
    on (ref_3.student_id *
-- 2042173528
 ref_4.xxxxxxxx)
where (((1=1)) 
    and (ref_4.ttt <=
-- 423873964
 ref_3.student_id)) 
  or (VALUES
-- 1232549909
(
      ref_4.student_id4) LIKE
-- 1626136052
 ref_4.ttt)