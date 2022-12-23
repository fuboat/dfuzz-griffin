select  
  (select student_id3 from students)
     as c0, 
  ref_0.student_id4 as c1, 
  ref_1.ttt as c2, 
  ref_6.student_id3 as c3, 
  ref_1.ttt as c4, 
  subq_0.c0 as c5, 
  subq_0.c1 as c6, 
  ref_0.student_id4 as c7, 
  70 as c8
from 
  students3 as ref_0
    inner join students3 as ref_1
        left join students as ref_2
        on ((1<>1))
      inner join (select  
              ref_3.student_id3 as c0, 
              ref_3.student_id3 as c1
            from 
              students as ref_3
            where EXISTS (
              select  
                  ref_4.student_id2 as c0, 
                  ref_4.student_id3 as c1, 
                  ref_3.student_id2 as c2
                from 
                  students as ref_4
                where EXISTS (
                  select  
                      ref_4.student_id2 as c0, 
                      ref_4.student_id2 as c1, 
                      ref_4.student_id3 as c2
                    from 
                      students as ref_5
                    where (select xxxxxxxx from students3)
                         ^
-- 1473577823
 (select xxxxxxxx from students3)
                        ))) as subq_0
        right join students as ref_6
        on (subq_0.c1 &
-- 73043227
 (select xxxxxxxx from students3)
              )
      on ((1<>1))
    on ((ref_0.xxxxxxxx MOD
-- 1025609941
 ref_0.ttt) 
        and (ref_0.ttt &
-- 241428255
 nullif(ref_6.student_id,
            9)))
where coalesce(ref_1.ttt,
    VALUES
-- 342455148
(
      ref_6.student_id3)) OR
-- 231320970
 (select xxxxxxxx from students3)
    