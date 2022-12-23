select  
  ref_9.student_id3 as c0, 
  ref_7.student_id4 as c1, 
  case when null LIKE
-- 320029027
 ref_7.xxxxxxxx then ref_7.student_id4 else ref_7.student_id4 end
     as c2, 
  ref_9.student_id3 as c3, 
  FROM_DAYS
-- 62740989
(
    subq_0.c2) as c4
from 
  (select  
          ref_4.student_id as c0, 
          (select student_id4 from students3)
             as c1, 
          ref_0.ttt as c2, 
          ref_3.ttt as c3, 
          ref_3.student_id4 as c4
        from 
          students3 as ref_0
                  left join students3 as ref_1
                  on (null <
-- 687584422
 ref_1.ttt)
                inner join students as ref_2
                on ((ref_1.ttt &&
-- 94787241
 ref_2.student_id3) 
                    and ((select student_id from students)
                         >=
-- 1451599830
 ref_1.ttt))
              inner join students3 as ref_3
              on (null AND
-- 655833160
 ref_0.student_id4)
            inner join students as ref_4
            on (ref_0.student_id4 = ref_4.student_id )
        where (EXISTS (
            select  
                ref_3.student_id4 as c0, 
                ref_3.student_id4 as c1, 
                ref_2.student_id as c2, 
                ref_3.ttt as c3
              from 
                students as ref_5
              where (ref_3.xxxxxxxx &&
-- 237514252
 ref_4.student_id3) 
                and ((1<>1)))) 
          and (((select ttt from students3)
                 MOD
-- 1112480474
 ref_4.student_id) 
            and ((1<>1)))) as subq_0
    inner join students as ref_6
          inner join students3 as ref_7
          on (ref_7.xxxxxxxx |
-- 1660341662
 ref_7.xxxxxxxx)
        left join students as ref_8
          left join students as ref_9
            inner join students as ref_10
            on (ref_9.student_id = ref_10.student_id )
          on (((select ttt from students3)
                   |
-- 899427429
 (select ttt from students3)
                  ) 
              and (ref_8.student_id is not NULL))
        on (ref_7.ttt >=
-- 1032180567
 ref_7.student_id4)
      right join (select  
            ref_11.ttt as c0, 
            ref_11.student_id4 as c1, 
            ref_11.ttt as c2, 
            ref_11.ttt as c3
          from 
            students3 as ref_11
          where (ref_11.ttt is not NULL) 
            or (ref_11.xxxxxxxx /
-- 163328390
 ref_11.xxxxxxxx)) as subq_1
      on ((ref_9.student_id3 >=
-- 1582246977
 ref_7.xxxxxxxx) 
          and ((ref_7.xxxxxxxx &
-- 127465302
 subq_1.c0) 
            and (ref_9.student_id2 ||
-- 976664436
 ref_7.xxxxxxxx)))
    on (ref_7.xxxxxxxx &&
-- 237514252
 subq_0.c0)
where VALUES
-- 511047640
(
    subq_0.c4) |
-- 1787454745
 nullif(nullif(ref_7.ttt,
      subq_0.c3),
    subq_1.c2)