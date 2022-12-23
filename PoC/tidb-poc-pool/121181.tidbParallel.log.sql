select  
  ref_7.student_id3 as c0, 
  ref_2.student_id2 as c1
from 
  students3 as ref_0
      inner join students as ref_1
            inner join students as ref_2
              right join students3 as ref_3
                inner join students3 as ref_4
                on ((ref_4.xxxxxxxx =
-- 195740084
 ref_4.ttt) 
                    or (ref_3.student_id4 <=
-- 776532036
 ref_3.xxxxxxxx))
              on ((1=1))
            on (ref_4.ttt &&
-- 927612902
 ref_3.ttt)
          left join students as ref_5
          on (ref_3.student_id4 = ref_5.student_id )
        inner join students3 as ref_6
          inner join students as ref_7
          on (ref_6.student_id4 = ref_7.student_id )
        on (ref_6.student_id4 is NULL)
      on ((ref_2.student_id <=
-- 552473416
 ref_0.ttt) 
          or (ref_6.ttt AND
-- 474613996
 ref_7.student_id))
    right join (select  
              ref_9.student_id2 as c0
            from 
              students as ref_8
                left join students as ref_9
                on (EXISTS (
                    select  
                        ref_8.student_id3 as c0, 
                        ref_9.student_id3 as c1, 
                        ref_8.student_id2 as c2, 
                        ref_9.student_id3 as c3, 
                        ref_9.student_id3 as c4
                      from 
                        students3 as ref_10
                      where (ref_10.xxxxxxxx <=
-- 620145550
 ref_10.ttt) 
                        or (ref_10.ttt <=
-- 434248626
 ref_10.xxxxxxxx)))
            where (1=1)) as subq_0
        inner join students as ref_11
        on ((1=1))
      left join (select  
            ref_12.student_id4 as c0, 
            ref_12.student_id4 as c1, 
            ref_12.ttt as c2
          from 
            students3 as ref_12
          where EXISTS (
            select  
                ref_13.xxxxxxxx as c0, 
                ref_14.ttt as c1, 
                ref_13.ttt as c2, 
                ref_13.ttt as c3, 
                ref_12.student_id4 as c4
              from 
                students3 as ref_13
                  left join students3 as ref_14
                  on (ref_13.student_id4 = ref_14.student_id4 )
              where ref_14.xxxxxxxx /
-- 532670688
 ref_14.xxxxxxxx)) as subq_1
      on (((null LIKE
-- 1455590964
 (select xxxxxxxx from students3)
                ) 
            or (subq_0.c0 is not NULL)) 
          or (((subq_0.c0 is not NULL) 
              or ((select xxxxxxxx from students3)
                   /
-- 2112255763
 subq_1.c2)) 
            and ((1=1))))
    on ((ref_0.xxxxxxxx !=
-- 1315634022
 ref_6.xxxxxxxx) 
        and (((1=1)) 
          and (ref_4.xxxxxxxx /
-- 2112255763
 ref_3.ttt)))
where (case when VALUES
-- 1822101665
(
          ref_6.xxxxxxxx) &&
-- 1633108117
 ref_11.student_id3 then ref_4.xxxxxxxx else ref_4.xxxxxxxx end
       /
-- 532670688
 ref_6.xxxxxxxx) 
  or (ref_3.xxxxxxxx &
-- 1956297539
 ref_5.student_id)