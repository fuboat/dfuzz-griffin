select  
  ref_4.student_id2 as c0, 
  subq_1.c0 as c1, 
  ref_9.student_id2 as c2
from 
  students as ref_0
            right join students3 as ref_1
                inner join students as ref_2
                on (((((1<>1)) 
                        or (ref_1.xxxxxxxx >
-- 822262754
 ref_1.xxxxxxxx)) 
                      and (ref_1.ttt &
-- 84353895
 ref_1.ttt)) 
                    and (((select student_id from students)
                           is not NULL) 
                      or ((ref_2.student_id >=
-- 1280321648
 ref_1.xxxxxxxx) 
                        or ((ref_2.student_id is NULL) 
                          or (ref_1.xxxxxxxx LIKE
-- 733053144
 ref_2.student_id2)))))
              left join students3 as ref_3
                left join students as ref_4
                on (ref_4.student_id3 LIKE
-- 1472576335
 ref_3.student_id4)
              on (ref_1.xxxxxxxx >
-- 964445884
 ref_3.ttt)
            on (ref_4.student_id is not NULL)
          inner join students as ref_5
          on (ref_0.student_id >=
-- 777210498
 ref_3.ttt)
        inner join (select  
              ref_6.ttt as c0, 
              ref_6.xxxxxxxx as c1, 
              ref_6.student_id4 as c2
            from 
              students3 as ref_6
            where ref_6.xxxxxxxx ||
-- 406011017
 null) as subq_0
        on (ref_3.xxxxxxxx *
-- 1869470124
 ref_4.student_id2)
      left join (select  
            ref_7.ttt as c0, 
            ref_7.ttt as c1
          from 
            students3 as ref_7
          where ref_7.student_id4 MOD
-- 1061730690
 ref_7.student_id4) as subq_1
      on (ref_3.ttt = subq_1.c0 )
    inner join (select  
            ref_8.xxxxxxxx as c0, 
            50 as c1
          from 
            students3 as ref_8
          where ref_8.xxxxxxxx is NULL) as subq_2
      inner join students as ref_9
          inner join students as ref_10
          on (null LIKE
-- 12895151
 null)
        inner join (select  
              ref_11.student_id3 as c0, 
              ref_12.student_id2 as c1, 
              ref_12.student_id as c2, 
              ref_12.student_id3 as c3
            from 
              students as ref_11
                inner join students as ref_12
                on (EXISTS (
                    select  
                        ref_13.ttt as c0, 
                        ref_12.student_id3 as c1, 
                        ref_13.ttt as c2
                      from 
                        students3 as ref_13
                      where ref_13.ttt is NULL))
            where ref_12.student_id is NULL) as subq_3
        on (((select student_id4 from students3)
                 is not NULL) 
            and (null <>
-- 1057418418
 (select ttt from students3)
                ))
      on (subq_2.c1 = ref_9.student_id )
    on (ref_0.student_id = subq_3.c0 )
where VALUES
-- 326127303
(
    ref_9.student_id) LIKE
-- 733053144
 subq_3.c3