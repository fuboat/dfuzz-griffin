select  
  subq_0.c1 as c0, 
  subq_1.c0 as c1
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          (select student_id2 from students)
             as c1, 
          ref_0.student_id4 as c2
        from 
          students3 as ref_0
        where EXISTS (
          select  
              ref_0.xxxxxxxx as c0, 
              ref_2.xxxxxxxx as c1, 
              ref_2.ttt as c2
            from 
              students3 as ref_1
                inner join students3 as ref_2
                on (ref_1.ttt = ref_2.ttt )
            where ref_0.ttt ||
-- 74552805
 ref_2.ttt)) as subq_0
    right join (select  
          ref_5.student_id2 as c0, 
          9 as c1, 
          ref_4.student_id2 as c2
        from 
          students as ref_3
            right join students as ref_4
                inner join students as ref_5
                on ((1<>1))
              inner join students3 as ref_6
              on (ref_6.xxxxxxxx &&
-- 1255179497
 ref_6.ttt)
            on (56 |
-- 272020127
 ref_3.student_id)
        where ((1<>1)) 
          or ((1=1))) as subq_1
    on (subq_0.c2 = subq_1.c0 )
where VALUES
-- 335635625
(
    subq_0.c0) LIKE
-- 12260289
 subq_0.c0