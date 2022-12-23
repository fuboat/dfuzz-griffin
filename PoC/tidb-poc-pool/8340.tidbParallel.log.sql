select  
  (select xxxxxxxx from students3)
     as c0, 
  subq_0.c5 as c1, 
  sign
-- 1533064135
(
    subq_0.c2) as c2
from 
  (select  
        ref_5.xxxxxxxx as c0, 
        ref_6.student_id as c1, 
        ref_5.ttt as c2, 
        nullif((select student_id2 from students)
            ,
          ref_2.student_id4) as c3, 
        85 as c4, 
        ref_1.student_id as c5
      from 
        students as ref_0
            inner join students as ref_1
              left join students3 as ref_2
                inner join students3 as ref_3
                  left join students as ref_4
                  on (ref_3.ttt !=
-- 235104522
 ref_3.ttt)
                on ((ref_2.ttt >
-- 1177787814
 ref_4.student_id3) 
                    and (ref_4.student_id3 |
-- 799009241
 ref_4.student_id))
              on (ref_1.student_id <
-- 1362407396
 ref_3.xxxxxxxx)
            on (ref_0.student_id = ref_3.student_id4 )
          left join students3 as ref_5
            inner join students as ref_6
            on ((1<>1))
          on (((1=1)) 
              and (((1=1)) 
                and (77 is not NULL)))
      where ref_4.student_id2 |
-- 344323580
 ref_2.ttt) as subq_0
where VALUES
-- 543105141
(
    subq_0.c4) ||
-- 1098809452
 power
-- 1476350251
(
    subq_0.c2,
    subq_0.c2)