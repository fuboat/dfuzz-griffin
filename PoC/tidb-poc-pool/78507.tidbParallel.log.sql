select  
  subq_0.c3 as c0
from 
  (select  
        ref_5.ttt as c0, 
        ref_2.student_id3 as c1, 
        ref_1.xxxxxxxx as c2, 
        ref_1.xxxxxxxx as c3
      from 
        students3 as ref_0
            left join students3 as ref_1
              left join students as ref_2
                inner join students3 as ref_3
                on (ref_2.student_id3 is not NULL)
              on (EXISTS (
                  select  
                      ref_4.student_id2 as c0
                    from 
                      students as ref_4
                    where ((1<>1)) 
                      or ((1=1))))
            on (ref_1.ttt *
-- 1597833693
 ref_3.xxxxxxxx)
          right join students3 as ref_5
          on ((ref_3.ttt >
-- 1181958007
 ref_5.ttt) 
              or (ref_0.xxxxxxxx &
-- 493282174
 ref_5.xxxxxxxx))
      where (ref_1.ttt %
-- 335743980
 ref_0.xxxxxxxx) 
        or (((ref_0.ttt /
-- 172192384
 (select student_id from students)
                ) 
            and (ref_1.ttt =
-- 1193023162
 ref_2.student_id3)) 
          and ((1=1)))) as subq_0
where (subq_0.c0 /
-- 273683402
 VALUES
-- 1995206745
(
      subq_0.c0)) 
  and ((pow
-- 894185033
(
        subq_0.c0,
        subq_0.c1) <
-- 702320482
 subq_0.c0) 
    or ((1=1)))