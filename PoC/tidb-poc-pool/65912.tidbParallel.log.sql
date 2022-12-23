select  
  case when subq_0.c5 is NULL then subq_0.c5 else subq_0.c5 end
     as c0, 
  92 as c1, 
  case when subq_0.c10 AND
-- 1028808812
 subq_0.c4 then subq_0.c5 else subq_0.c5 end
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c4 as c4, 
  subq_0.c7 as c5, 
  13 as c6
from 
  (select distinct 
        ref_3.ttt as c0, 
        (select student_id3 from students)
           as c1, 
        nullif(ref_7.student_id3,
          coalesce(ref_5.student_id2,
            (select student_id from students)
              )) as c2, 
        ref_0.student_id4 as c3, 
        case when ref_7.student_id2 is not NULL then ref_4.ttt else ref_4.ttt end
           as c4, 
        77 as c5, 
        ref_3.student_id4 as c6, 
        ref_2.student_id3 as c7, 
        VALUES
-- 351830780
(
          ref_1.ttt) as c8, 
        ref_0.xxxxxxxx as c9, 
        ref_3.xxxxxxxx as c10
      from 
        students3 as ref_0
            inner join students3 as ref_1
                left join students as ref_2
                on (ref_2.student_id &&
-- 299234490
 ref_1.xxxxxxxx)
              left join students3 as ref_3
              on (ref_3.ttt <=
-- 1503590040
 ref_1.ttt)
            on ((select xxxxxxxx from students3)
                   is not NULL)
          inner join students3 as ref_4
              inner join students as ref_5
              on ((null *
-- 1486346804
 ref_5.student_id) 
                  or (ref_4.ttt &
-- 271689722
 ref_4.xxxxxxxx))
            right join students as ref_6
              inner join students as ref_7
              on (ref_6.student_id2 = ref_7.student_id )
            on (ref_4.xxxxxxxx |
-- 1063325117
 ref_4.xxxxxxxx)
          on (null ||
-- 485698638
 ref_1.xxxxxxxx)
      where null =
-- 980800636
 ref_6.student_id2) as subq_0
where subq_0.c8 !=
-- 984217142
 coalesce((select student_id4 from students3)
      ,
    subq_0.c2)