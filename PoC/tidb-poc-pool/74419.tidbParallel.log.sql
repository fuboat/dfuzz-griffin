select  
  ref_0.student_id3 as c0, 
  ref_3.student_id2 as c1, 
  coalesce(subq_0.c1,
    ref_3.student_id) as c2
from 
  students as ref_0
            right join students3 as ref_1
            on (ref_0.student_id2 = ref_1.student_id4 )
          inner join students as ref_2
          on (ref_0.student_id = ref_2.student_id )
        left join students as ref_3
          inner join students3 as ref_4
          on ((79 is NULL) 
              or ((EXISTS (
                  select  
                      ref_4.student_id4 as c0, 
                      ref_4.xxxxxxxx as c1, 
                      ref_3.student_id3 as c2, 
                      77 as c3, 
                      (select ttt from students3)
                         as c4, 
                      ref_4.xxxxxxxx as c5
                    from 
                      students as ref_5
                    where (1=1))) 
                and (ref_3.student_id3 is NULL)))
        on ((ref_4.ttt <>
-- 1631421061
 ref_4.ttt) 
            and ((ref_3.student_id /
-- 1645643328
 ref_1.ttt) 
              or (ref_1.xxxxxxxx >=
-- 1763020902
 ref_4.ttt)))
      inner join (select  
            ref_6.student_id3 as c0, 
            4 as c1, 
            ref_6.student_id2 as c2
          from 
            students as ref_6
              inner join students as ref_7
              on (ref_7.student_id2 |
-- 124954181
 (select ttt from students3)
                    )
          where (EXISTS (
              select  
                  62 as c0, 
                  ref_8.student_id4 as c1, 
                  ref_8.xxxxxxxx as c2, 
                  ref_6.student_id2 as c3, 
                  ref_8.ttt as c4, 
                  ref_6.student_id3 as c5, 
                  ref_8.ttt as c6, 
                  ref_7.student_id as c7
                from 
                  students3 as ref_8
                where ref_8.xxxxxxxx &
-- 1306390708
 ref_8.xxxxxxxx)) 
            or (ref_6.student_id2 =
-- 1062161526
 (select xxxxxxxx from students3)
                )) as subq_0
      on (ref_4.student_id4 = subq_0.c0 )
    right join students3 as ref_9
    on ((1=1))
where subq_0.c2 /
-- 240323345
 VALUES
-- 1460950058
(
    ref_4.xxxxxxxx)