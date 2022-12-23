select  
  subq_0.c2 as c0, 
  subq_0.c4 as c1, 
  subq_0.c0 as c2, 
  subq_0.c5 as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_6.ttt as c0, 
        ref_1.student_id4 as c1, 
        ref_6.student_id4 as c2, 
        ref_1.xxxxxxxx as c3, 
        ref_6.ttt as c4, 
        ref_2.student_id2 as c5, 
        ref_2.student_id2 as c6
      from 
        students as ref_0
              right join students3 as ref_1
                  right join students as ref_2
                  on (((1=1)) 
                      or (ref_1.student_id4 <
-- 245305162
 ref_1.ttt))
                left join students as ref_3
                on (ref_2.student_id2 = ref_3.student_id )
              on (ref_1.xxxxxxxx <>
-- 750417124
 ref_1.ttt)
            inner join students as ref_4
            on (ref_3.student_id2 = ref_4.student_id )
          right join students as ref_5
            inner join students3 as ref_6
            on ((1=1))
          on ((((1=1)) 
                or (EXISTS (
                  select  
                      ref_1.xxxxxxxx as c0
                    from 
                      students as ref_7
                    where (1=1)))) 
              or (ref_6.ttt LIKE
-- 2146207858
 ref_6.xxxxxxxx))
      where ref_1.ttt <=
-- 2025934133
 VALUES
-- 1603104769
(
          ref_2.student_id)) as subq_0
where EXISTS (
  select  
      FROM_DAYS
-- 2114067989
(
        subq_0.c3) as c0, 
      ref_8.student_id4 as c1, 
      ref_8.xxxxxxxx as c2
    from 
      students3 as ref_8
    where ((subq_0.c0 is not NULL) 
        or (ref_8.ttt is not NULL)) 
      or ((select ttt from students3)
           %
-- 1823825828
 ref_8.xxxxxxxx))